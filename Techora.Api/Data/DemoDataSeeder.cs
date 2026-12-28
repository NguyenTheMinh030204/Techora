using System.IO.Compression;
using System.Text.Json;
using System.Text.RegularExpressions;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using Minio;
using Minio.DataModel.Args;
using MySql.Data.MySqlClient;
using Techora.Shared.Options;

namespace Techora.Api.Data;

/// <summary>
/// Nạp dữ liệu mẫu 50 sản phẩm, danh mục, thương hiệu, FAQ, voucher, flash sale và ảnh MinIO cho môi trường phát triển.
/// Nếu chưa có dữ liệu cục bộ trong thư mục seed-data/, tự động tải gói seed-data.zip từ GitHub Releases.
/// </summary>
public static partial class DemoDataSeeder
{
    private const string DefaultSeedBundleUrl =
        "https://github.com/NguyenTheMinh030204/Techora/releases/download/seed-data-v1/seed-data.zip";

    private static readonly string[] SeedSqlFiles =
    [
        "seed_categories_brands.sql",
        "seed_brand_logos.sql",
        "seed_products_50.sql",
        "seed_product_specs_50.sql",
        "seed_product_images_phones.sql",
        "seed_product_images_laptops.sql",
        "seed_product_images_tablets.sql",
        "seed_product_images_watches.sql",
        "seed_product_images_monitors_pc.sql",
        "seed_product_images_audio_accessories.sql",
        "seed_faq_voucher_flashsale.sql"
    ];

    [GeneratedRegex(@"'(products/2026/12/[^']+)'", RegexOptions.Compiled)]
    private static partial Regex ProductObjectKeyRegex();

    [GeneratedRegex(@"^[0-9a-f]{32}-", RegexOptions.Compiled)]
    private static partial Regex UploadUuidPrefixRegex();

    public static async Task EnsureMinioBucketsAsync(IServiceProvider services, CancellationToken ct = default)
    {
        using var scope = services.CreateScope();
        var logger = scope.ServiceProvider.GetRequiredService<ILoggerFactory>().CreateLogger("DemoDataSeeder");
        var minioOptions = scope.ServiceProvider.GetRequiredService<IOptions<MinioOptions>>().Value;

        if (string.IsNullOrWhiteSpace(minioOptions.Endpoint)
            || string.IsNullOrWhiteSpace(minioOptions.AccessKey)
            || string.IsNullOrWhiteSpace(minioOptions.SecretKey))
        {
            return;
        }

        try
        {
            var client = BuildMinioClient(minioOptions);
            var buckets = new[]
            {
                minioOptions.ProductsBucket,
                minioOptions.BrandsBucket,
                minioOptions.ReviewsBucket,
                minioOptions.BannersBucket,
                minioOptions.AvatarsBucket
            }.Distinct(StringComparer.OrdinalIgnoreCase);

            foreach (var bucket in buckets)
            {
                var exists = await client.BucketExistsAsync(new BucketExistsArgs().WithBucket(bucket), ct);
                if (!exists)
                {
                    await client.MakeBucketAsync(new MakeBucketArgs().WithBucket(bucket), ct);
                }

                if (minioOptions.PublicRead)
                {
                    var policy = BuildPublicReadPolicy(bucket);
                    await client.SetPolicyAsync(new SetPolicyArgs().WithBucket(bucket).WithPolicy(policy), ct);
                }
            }
        }
        catch (Exception ex)
        {
            logger.LogWarning(ex, "Không thể khởi tạo hoặc cấp quyền public-read cho các bucket MinIO.");
        }
    }

    public static async Task SeedAsync(
        IServiceProvider services,
        IHostEnvironment environment,
        bool force = false,
        CancellationToken ct = default)
    {
        if (environment.IsEnvironment("Testing"))
        {
            return;
        }

        using var scope = services.CreateScope();
        var logger = scope.ServiceProvider.GetRequiredService<ILoggerFactory>().CreateLogger("DemoDataSeeder");
        var db = scope.ServiceProvider.GetRequiredService<TechoraDbContext>();
        var minioOptions = scope.ServiceProvider.GetRequiredService<IOptions<MinioOptions>>().Value;

        var repoRoot = ResolveRepoRoot(environment.ContentRootPath);
        var seedDir = await EnsureSeedBundleAsync(repoRoot, force, logger, ct);

        await EnsureMinioBucketsAsync(services, ct);

        var hasProducts = await db.Products.AnyAsync(ct);
        if (hasProducts && !force)
        {
            logger.LogInformation("CSDL đã có dữ liệu sản phẩm; bỏ qua bước import SQL (dùng --force để ghi đè).");
        }
        else
        {
            var connString = db.Database.GetConnectionString()
                ?? throw new InvalidOperationException("Chưa cấu hình chuỗi kết nối MySQL.");

            await using var conn = new MySqlConnection(connString);
            await conn.OpenAsync(ct);

            var publicEndpoint = (string.IsNullOrWhiteSpace(minioOptions.PublicEndpoint)
                ? minioOptions.Endpoint
                : minioOptions.PublicEndpoint).TrimEnd('/');

            foreach (var fileName in SeedSqlFiles)
            {
                var sqlPath = Path.Combine(seedDir, fileName);
                if (!File.Exists(sqlPath))
                {
                    logger.LogWarning("Bỏ qua file seed không tồn tại: {SqlPath}", sqlPath);
                    continue;
                }

                var sql = await File.ReadAllTextAsync(sqlPath, ct);
                if (!string.Equals(publicEndpoint, "http://localhost:9010", StringComparison.OrdinalIgnoreCase))
                {
                    sql = sql.Replace("http://localhost:9010", publicEndpoint, StringComparison.OrdinalIgnoreCase);
                }

                var script = new MySqlScript(conn, sql);
                await script.ExecuteAsync(ct);
                logger.LogInformation("Đã chạy script SQL: {FileName}", fileName);
            }
        }

        await UploadSeedMediaAsync(minioOptions, repoRoot, seedDir, force, logger, ct);
    }

    private static async Task<string> EnsureSeedBundleAsync(
        string repoRoot,
        bool force,
        ILogger logger,
        CancellationToken ct)
    {
        var cacheDir = Path.Combine(repoRoot, "seed-data");
        var localCandidates = new[] { cacheDir, repoRoot };
        if (!force)
        {
            var existing = localCandidates.FirstOrDefault(dir =>
                File.Exists(Path.Combine(dir, "seed_categories_brands.sql"))
                && Directory.Exists(ResolveSeedMediaRoot(repoRoot, dir) ?? string.Empty));
            if (existing is not null)
            {
                return existing;
            }
        }

        var bundleUrl = Environment.GetEnvironmentVariable("SEED_BUNDLE_URL");
        if (string.IsNullOrWhiteSpace(bundleUrl))
        {
            bundleUrl = DefaultSeedBundleUrl;
        }

        Directory.CreateDirectory(cacheDir);
        var zipPath = Path.Combine(cacheDir, "seed-data.zip");

        logger.LogInformation("Đang tải gói dữ liệu mẫu từ {Url}...", bundleUrl);
        using var http = new HttpClient { Timeout = TimeSpan.FromMinutes(5) };
        await using (var responseStream = await http.GetStreamAsync(bundleUrl, ct))
        await using (var fileStream = File.Create(zipPath))
        {
            await responseStream.CopyToAsync(fileStream, ct);
        }

        ExtractZipSafely(zipPath, cacheDir);
        File.Delete(zipPath);
        logger.LogInformation("Đã giải nén gói dữ liệu mẫu vào {CacheDir}.", cacheDir);
        return cacheDir;
    }

    private static void ExtractZipSafely(string zipPath, string destinationDir)
    {
        var fullDest = Path.GetFullPath(destinationDir);
        if (!fullDest.EndsWith(Path.DirectorySeparatorChar))
        {
            fullDest += Path.DirectorySeparatorChar;
        }

        using var archive = ZipFile.OpenRead(zipPath);
        foreach (var entry in archive.Entries)
        {
            if (string.IsNullOrEmpty(entry.Name))
            {
                continue;
            }

            var targetPath = Path.GetFullPath(Path.Combine(fullDest, entry.FullName));
            if (!targetPath.StartsWith(fullDest, StringComparison.OrdinalIgnoreCase))
            {
                throw new InvalidOperationException($"Đường dẫn trong file nén không hợp lệ: {entry.FullName}");
            }

            var parentDir = Path.GetDirectoryName(targetPath);
            if (!string.IsNullOrEmpty(parentDir))
            {
                Directory.CreateDirectory(parentDir);
            }

            entry.ExtractToFile(targetPath, overwrite: true);
        }
    }

    private static async Task UploadSeedMediaAsync(
        MinioOptions minioOptions,
        string repoRoot,
        string seedDir,
        bool force,
        ILogger logger,
        CancellationToken ct)
    {
        var mediaRoot = ResolveSeedMediaRoot(repoRoot, seedDir);
        if (mediaRoot is null)
        {
            logger.LogWarning("Không tìm thấy thư mục seed-media; bỏ qua bước upload ảnh lên MinIO.");
            return;
        }

        var client = BuildMinioClient(minioOptions);

        // Upload 17 logo thương hiệu vào bucket brands.
        var brandsDir = Path.Combine(mediaRoot, "brands");
        var brandUploaded = 0;
        if (Directory.Exists(brandsDir))
        {
            foreach (var filePath in Directory.EnumerateFiles(brandsDir))
            {
                var objectKey = Path.GetFileName(filePath);
                if (await UploadFileIfNeededAsync(client, minioOptions.BrandsBucket, objectKey, filePath, force, ct))
                {
                    brandUploaded++;
                }
            }
        }

        // Ánh xạ các file trong seed-media/products về đúng object_key (có prefix UUID) khai báo trong SQL.
        var productsDir = Path.Combine(mediaRoot, "products");
        var productUploaded = 0;
        if (Directory.Exists(productsDir))
        {
            var localFilesByName = Directory.EnumerateFiles(productsDir, "*.*", SearchOption.AllDirectories)
                .GroupBy(Path.GetFileName, StringComparer.OrdinalIgnoreCase)
                .ToDictionary(g => g.Key!, g => g.First(), StringComparer.OrdinalIgnoreCase);

            var objectKeys = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
            foreach (var sqlFile in Directory.EnumerateFiles(seedDir, "seed_product_images_*.sql"))
            {
                var content = await File.ReadAllTextAsync(sqlFile, ct);
                foreach (Match match in ProductObjectKeyRegex().Matches(content))
                {
                    objectKeys.Add(match.Groups[1].Value);
                }
            }

            foreach (var objectKey in objectKeys)
            {
                var keyFileName = Path.GetFileName(objectKey);
                var originalName = UploadUuidPrefixRegex().Replace(keyFileName, string.Empty);
                if (!localFilesByName.TryGetValue(originalName, out var localPath))
                {
                    logger.LogWarning("Không tìm thấy ảnh gốc cho object key {ObjectKey} (tên gốc: {OriginalName}).", objectKey, originalName);
                    continue;
                }

                if (await UploadFileIfNeededAsync(client, minioOptions.ProductsBucket, objectKey, localPath, force, ct))
                {
                    productUploaded++;
                }
            }
        }

        logger.LogInformation("Hoàn tất đồng bộ MinIO: {BrandCount} logo mới, {ProductCount} ảnh sản phẩm mới.", brandUploaded, productUploaded);
    }

    private static async Task<bool> UploadFileIfNeededAsync(
        IMinioClient client,
        string bucket,
        string objectKey,
        string filePath,
        bool force,
        CancellationToken ct)
    {
        if (!force)
        {
            try
            {
                await client.StatObjectAsync(new StatObjectArgs().WithBucket(bucket).WithObject(objectKey), ct);
                return false;
            }
            catch
            {
                // Object chưa tồn tại -> tiến hành upload.
            }
        }

        var contentType = Path.GetExtension(filePath).ToLowerInvariant() switch
        {
            ".jpg" or ".jpeg" => "image/jpeg",
            ".webp" => "image/webp",
            ".gif" => "image/gif",
            _ => "image/png"
        };

        await using var stream = File.OpenRead(filePath);
        await client.PutObjectAsync(new PutObjectArgs()
            .WithBucket(bucket)
            .WithObject(objectKey)
            .WithStreamData(stream)
            .WithObjectSize(stream.Length)
            .WithContentType(contentType), ct);
        return true;
    }

    private static IMinioClient BuildMinioClient(MinioOptions options)
    {
        var uri = new Uri(options.Endpoint);
        return new MinioClient()
            .WithEndpoint(uri.Host, uri.Port)
            .WithCredentials(options.AccessKey, options.SecretKey)
            .WithSSL(uri.Scheme.Equals("https", StringComparison.OrdinalIgnoreCase))
            .Build();
    }

    private static string BuildPublicReadPolicy(string bucket) => JsonSerializer.Serialize(new
    {
        Version = "2012-10-17",
        Statement = new[]
        {
            new
            {
                Effect = "Allow",
                Principal = new { AWS = new[] { "*" } },
                Action = new[] { "s3:GetObject" },
                Resource = new[] { $"arn:aws:s3:::{bucket}/*" }
            }
        }
    });

    private static string ResolveRepoRoot(string contentRoot)
    {
        var candidates = new[]
        {
            contentRoot,
            Path.GetFullPath(Path.Combine(contentRoot, "..")),
            Directory.GetCurrentDirectory()
        };
        return candidates.FirstOrDefault(dir => File.Exists(Path.Combine(dir, "Techora.slnx")))
            ?? Directory.GetCurrentDirectory();
    }

    private static string? ResolveSeedMediaRoot(string repoRoot, string seedDir)
    {
        var candidates = new[]
        {
            Path.Combine(seedDir, "seed-media"),
            Path.Combine(repoRoot, "seed-media"),
            Path.GetFullPath(Path.Combine(repoRoot, "..", "seed-media"))
        };
        return candidates.FirstOrDefault(Directory.Exists);
    }
}
