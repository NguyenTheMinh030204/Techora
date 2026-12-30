using Techora.Catalog.Entities;
using Techora.Identity.Entities;
using Techora.Ordering.Entities;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Options;
using Techora.Portal.Data;
using Techora.Portal.Entities;
using Techora.Portal.DTOs;
using Techora.Shared.Caching;
using Techora.Shared.Contracts;
using Techora.Shared.Exceptions;
using Techora.Shared.Options;

namespace Techora.Portal.Services;

public interface IBannerService
{
    Task<List<BannerItemDto>> GetActiveBannersAsync(CancellationToken ct);
    Task<List<AdminBannerResponseDto>> GetAdminBannersAsync(CancellationToken ct);
    Task<AdminBannerResponseDto> CreateBannerAsync(long actorUserId, BannerUpsertRequest request, CancellationToken ct);
    Task<AdminBannerResponseDto> UpdateBannerAsync(long actorUserId, long id, BannerUpsertRequest request, CancellationToken ct);
    Task DeleteBannerAsync(long actorUserId, long id, CancellationToken ct);
}

public sealed class BannerService : IBannerService
{
    private const string PublicBannerCacheKey = "techora:portal:banners:public";
    private readonly IPortalDbContext _db;
    private readonly ICacheStore _cache;
    private readonly MinioOptions _minio;

    public BannerService(IPortalDbContext db, ICacheStore cache, IOptions<MinioOptions> minio)
    {
        _db = db;
        _cache = cache;
        _minio = minio.Value;
    }

    public async Task<List<BannerItemDto>> GetActiveBannersAsync(CancellationToken ct)
    {
        var cached = await _cache.GetAsync<List<BannerItemDto>>(PublicBannerCacheKey, ct);
        if (cached is not null)
        {
            return cached;
        }

        var rows = await _db.Banners.AsNoTracking()
            .Where(b => b.IsVisible)
            .OrderBy(b => b.SortOrder)
            .ThenBy(b => b.BannerId)
            .ToListAsync(ct);

        var result = rows.Count > 0
            ? rows.Select(b => new BannerItemDto(b.BannerId, b.Title, b.Subtitle, b.ImageUrl, b.TargetUrl, b.CtaText, b.Type)).ToList()
            : BuildDefaultBanners(_minio);

        await _cache.SetAsync(PublicBannerCacheKey, result, TimeSpan.FromMinutes(5), ct);
        return result;
    }

    public async Task<List<AdminBannerResponseDto>> GetAdminBannersAsync(CancellationToken ct) =>
        (await _db.Banners.AsNoTracking()
            .OrderBy(b => b.SortOrder)
            .ThenByDescending(b => b.BannerId)
            .ToListAsync(ct))
        .Select(MapBanner)
        .ToList();

    public async Task<AdminBannerResponseDto> CreateBannerAsync(
        long actorUserId, BannerUpsertRequest request, CancellationToken ct)
    {
        var now = DateTime.UtcNow;
        var entity = new BannerEntity
        {
            Title = request.Title!.Trim(),
            Subtitle = request.Subtitle?.Trim() ?? string.Empty,
            ImageUrl = request.ImageUrl!.Trim(),
            TargetUrl = request.TargetUrl!.Trim(),
            CtaText = string.IsNullOrWhiteSpace(request.CtaText) ? "Khám phá ngay" : request.CtaText.Trim(),
            Type = string.IsNullOrWhiteSpace(request.Type) ? "PROMOTION" : request.Type.Trim().ToUpperInvariant(),
            SortOrder = request.SortOrder,
            IsVisible = request.IsVisible,
            CreatedAt = now,
            UpdatedAt = now
        };
        _db.Banners.Add(entity);
        await _db.SaveChangesAsync(ct);

        _db.AuditLogs.Add(new AuditLogEntity
        {
            UserId = actorUserId,
            Action = "CREATE_BANNER",
            EntityName = "BANNER",
            EntityId = entity.BannerId.ToString(),
            NewValue = $"{entity.Title} ({entity.Type})",
            CreatedAt = now
        });
        await _db.SaveChangesAsync(ct);
        await _cache.RemoveAsync(PublicBannerCacheKey, ct);
        return MapBanner(entity);
    }

    public async Task<AdminBannerResponseDto> UpdateBannerAsync(
        long actorUserId, long id, BannerUpsertRequest request, CancellationToken ct)
    {
        var entity = await _db.Banners.FirstOrDefaultAsync(b => b.BannerId == id, ct)
            ?? throw AppException.NotFound($"Không tìm thấy banner ID {id}.", "ERR_BANNER_NOT_FOUND");

        var now = DateTime.UtcNow;
        var oldVal = $"{entity.Title} (visible={entity.IsVisible})";
        entity.Title = request.Title!.Trim();
        entity.Subtitle = request.Subtitle?.Trim() ?? string.Empty;
        entity.ImageUrl = request.ImageUrl!.Trim();
        entity.TargetUrl = request.TargetUrl!.Trim();
        entity.CtaText = string.IsNullOrWhiteSpace(request.CtaText) ? "Khám phá ngay" : request.CtaText.Trim();
        entity.Type = string.IsNullOrWhiteSpace(request.Type) ? "PROMOTION" : request.Type.Trim().ToUpperInvariant();
        entity.SortOrder = request.SortOrder;
        entity.IsVisible = request.IsVisible;
        entity.UpdatedAt = now;

        _db.AuditLogs.Add(new AuditLogEntity
        {
            UserId = actorUserId,
            Action = "UPDATE_BANNER",
            EntityName = "BANNER",
            EntityId = entity.BannerId.ToString(),
            OldValue = oldVal,
            NewValue = $"{entity.Title} (visible={entity.IsVisible})",
            CreatedAt = now
        });
        await _db.SaveChangesAsync(ct);
        await _cache.RemoveAsync(PublicBannerCacheKey, ct);
        return MapBanner(entity);
    }

    public async Task DeleteBannerAsync(long actorUserId, long id, CancellationToken ct)
    {
        var entity = await _db.Banners.FirstOrDefaultAsync(b => b.BannerId == id, ct)
            ?? throw AppException.NotFound($"Không tìm thấy banner ID {id}.", "ERR_BANNER_NOT_FOUND");

        var oldVal = entity.Title;
        _db.Banners.Remove(entity);
        _db.AuditLogs.Add(new AuditLogEntity
        {
            UserId = actorUserId,
            Action = "DELETE_BANNER",
            EntityName = "BANNER",
            EntityId = id.ToString(),
            OldValue = oldVal,
            CreatedAt = DateTime.UtcNow
        });
        await _db.SaveChangesAsync(ct);
        await _cache.RemoveAsync(PublicBannerCacheKey, ct);
    }

    public static List<BannerItemDto> BuildDefaultBanners(MinioOptions minio)
    {
        var baseUrl = (minio.PublicEndpoint ?? minio.Endpoint).TrimEnd('/');
        var bucket = minio.BannersBucket;
        return
        [
            new(1, "GIỜ VÀNG FLASH SALE", "Săn deal cực hot – Đón công nghệ đỉnh cao",
                $"{baseUrl}/{bucket}/banner1.png", "/products?sale=true", "Săn Deal Flash Sale", "FLASH_SALE"),
            new(2, "LAPTOP & PC CAO CẤP", "Hiệu năng vượt trội • Kết nối tương lai",
                $"{baseUrl}/{bucket}/banner2.png", "/products?category=laptop", "Khám Phá Laptop & PC", "LAPTOP_PC"),
            new(3, "ĐIỆN THOẠI & PHỤ KIỆN TECHORA", "Chính hãng 100% • Giao nhanh toàn quốc",
                $"{baseUrl}/{bucket}/banner3.png", "/products?category=phone", "Xem Điện Thoại", "PHONE_ACCESSORY")
        ];
    }

    private static AdminBannerResponseDto MapBanner(BannerEntity b) => new(
        b.BannerId, b.Title, b.Subtitle, b.ImageUrl, b.TargetUrl, b.CtaText, b.Type, b.SortOrder, b.IsVisible, b.CreatedAt, b.UpdatedAt);
}

public interface IFaqService
{
    Task<List<FaqGroupResponseDto>> GetPublicFaqGroupsAsync(string? category, CancellationToken ct);
    Task<List<FaqResponseDto>> GetAdminFaqsAsync(CancellationToken ct);
    Task<FaqResponseDto> CreateFaqAsync(FaqRequest request, CancellationToken ct, long? actorUserId = null);
    Task<FaqResponseDto> UpdateFaqAsync(long id, FaqRequest request, CancellationToken ct, long? actorUserId = null);
    Task DeleteFaqAsync(long id, CancellationToken ct, long? actorUserId = null);
}

public sealed class FaqService : IFaqService
{
    private const string PublicFaqCacheKey = "techora:portal:faqs:public";
    private readonly IPortalDbContext _db;
    private readonly ICacheStore _cache;

    public FaqService(IPortalDbContext db, ICacheStore cache)
    {
        _db = db;
        _cache = cache;
    }

    public async Task<List<FaqGroupResponseDto>> GetPublicFaqGroupsAsync(string? category, CancellationToken ct)
    {
        var allGroups = await _cache.GetAsync<List<FaqGroupResponseDto>>(PublicFaqCacheKey, ct);
        if (allGroups is null)
        {
            var rows = await _db.Faqs.AsNoTracking()
                .Where(f => f.IsVisible)
                .OrderBy(f => f.Category)
                .ThenBy(f => f.SortOrder)
                .ThenBy(f => f.FaqId)
                .ToListAsync(ct);

            allGroups = rows
                .GroupBy(f => f.Category)
                .Select(g => new FaqGroupResponseDto(g.Key, g.Select(MapFaq).ToList()))
                .ToList();

            await _cache.SetAsync(PublicFaqCacheKey, allGroups, TimeSpan.FromMinutes(5), ct);
        }

        if (string.IsNullOrWhiteSpace(category))
        {
            return allGroups;
        }

        var cat = category.Trim();
        return allGroups
            .Where(g => string.Equals(g.Category, cat, StringComparison.OrdinalIgnoreCase))
            .ToList();
    }

    public async Task<List<FaqResponseDto>> GetAdminFaqsAsync(CancellationToken ct) =>
        (await _db.Faqs.AsNoTracking()
            .OrderBy(f => f.Category)
            .ThenBy(f => f.SortOrder)
            .ThenByDescending(f => f.FaqId)
            .ToListAsync(ct))
        .Select(MapFaq)
        .ToList();

    public async Task<FaqResponseDto> CreateFaqAsync(FaqRequest request, CancellationToken ct, long? actorUserId = null)
    {
        var now = DateTime.UtcNow;
        var entity = new FaqEntity
        {
            Category = request.Category!.Trim(),
            Question = request.Question!.Trim(),
            Answer = request.Answer!.Trim(),
            SortOrder = request.SortOrder,
            IsVisible = request.IsVisible,
            CreatedAt = now,
            UpdatedAt = now
        };
        _db.Faqs.Add(entity);
        await _db.SaveChangesAsync(ct);

        _db.AuditLogs.Add(new AuditLogEntity
        {
            UserId = actorUserId,
            Action = "CREATE_FAQ",
            EntityName = "FAQ",
            EntityId = entity.FaqId.ToString(),
            NewValue = $"[{entity.Category}] {entity.Question[..Math.Min(120, entity.Question.Length)]}",
            CreatedAt = now
        });
        await _db.SaveChangesAsync(ct);
        await _cache.RemoveAsync(PublicFaqCacheKey, ct);
        return MapFaq(entity);
    }

    public async Task<FaqResponseDto> UpdateFaqAsync(long id, FaqRequest request, CancellationToken ct, long? actorUserId = null)
    {
        var entity = await _db.Faqs.FirstOrDefaultAsync(f => f.FaqId == id, ct)
            ?? throw AppException.NotFound($"Không tìm thấy FAQ ID {id}.", "ERR_FAQ_NOT_FOUND");

        var now = DateTime.UtcNow;
        var oldVal = $"[{entity.Category}] {entity.Question[..Math.Min(100, entity.Question.Length)]}";
        entity.Category = request.Category!.Trim();
        entity.Question = request.Question!.Trim();
        entity.Answer = request.Answer!.Trim();
        entity.SortOrder = request.SortOrder;
        entity.IsVisible = request.IsVisible;
        entity.UpdatedAt = now;

        _db.AuditLogs.Add(new AuditLogEntity
        {
            UserId = actorUserId,
            Action = "UPDATE_FAQ",
            EntityName = "FAQ",
            EntityId = entity.FaqId.ToString(),
            OldValue = oldVal,
            NewValue = $"[{entity.Category}] {entity.Question[..Math.Min(100, entity.Question.Length)]}",
            CreatedAt = now
        });
        await _db.SaveChangesAsync(ct);
        await _cache.RemoveAsync(PublicFaqCacheKey, ct);
        return MapFaq(entity);
    }

    public async Task DeleteFaqAsync(long id, CancellationToken ct, long? actorUserId = null)
    {
        var entity = await _db.Faqs.FirstOrDefaultAsync(f => f.FaqId == id, ct)
            ?? throw AppException.NotFound($"Không tìm thấy FAQ ID {id}.", "ERR_FAQ_NOT_FOUND");

        var oldVal = $"[{entity.Category}] {entity.Question[..Math.Min(120, entity.Question.Length)]}";
        _db.Faqs.Remove(entity);
        _db.AuditLogs.Add(new AuditLogEntity
        {
            UserId = actorUserId,
            Action = "DELETE_FAQ",
            EntityName = "FAQ",
            EntityId = id.ToString(),
            OldValue = oldVal,
            CreatedAt = DateTime.UtcNow
        });
        await _db.SaveChangesAsync(ct);
        await _cache.RemoveAsync(PublicFaqCacheKey, ct);
    }

    private static FaqResponseDto MapFaq(FaqEntity f) => new(
        f.FaqId, f.Category, f.Question, f.Answer, f.SortOrder, f.IsVisible, f.CreatedAt, f.UpdatedAt);
}

public interface INotificationService
{
    Task<long> GetUnreadCountAsync(long userId, CancellationToken ct);
    Task<NotificationListResponseDto> GetMyNotificationsAsync(long userId, int page, int size, CancellationToken ct);
    Task<NotificationReadResponseDto> MarkReadAsync(long userId, long notificationId, CancellationToken ct);
    Task<NotificationReadResponseDto> MarkAllReadAsync(long userId, CancellationToken ct);
    Task DeleteAsync(long userId, long notificationId, CancellationToken ct);
}

public sealed class NotificationService : INotificationService
{
    private readonly IPortalDbContext _db;

    public NotificationService(IPortalDbContext db) => _db = db;

    public Task<long> GetUnreadCountAsync(long userId, CancellationToken ct) =>
        _db.Notifications.AsNoTracking().LongCountAsync(n => n.UserId == userId && !n.IsRead, ct);

    public async Task<NotificationListResponseDto> GetMyNotificationsAsync(
        long userId, int page, int size, CancellationToken ct)
    {
        var safePage = Math.Max(page, 1);
        var safeSize = Math.Clamp(size, 1, 100);

        var query = _db.Notifications.AsNoTracking().Where(n => n.UserId == userId);
        var total = await query.LongCountAsync(ct);
        var unreadCount = await query.LongCountAsync(n => !n.IsRead, ct);

        var rows = await query
            .OrderByDescending(n => n.CreatedAt)
            .ThenByDescending(n => n.NotificationId)
            .Skip((safePage - 1) * safeSize)
            .Take(safeSize)
            .Select(n => new NotificationResponseDto(
                n.NotificationId,
                n.OrderId,
                n.Title,
                n.Content,
                n.IsRead,
                n.CreatedAt,
                n.Order != null ? n.Order.OrderCode : null))
            .ToListAsync(ct);

        var pageInfo = PageResponse<NotificationResponseDto>.Of(rows, safePage, safeSize, total);
        return new NotificationListResponseDto(rows, unreadCount, pageInfo);
    }

    public async Task<NotificationReadResponseDto> MarkReadAsync(long userId, long notificationId, CancellationToken ct)
    {
        var entity = await _db.Notifications
            .FirstOrDefaultAsync(n => n.NotificationId == notificationId && n.UserId == userId, ct)
            ?? throw AppException.NotFound("Không tìm thấy thông báo.", "ERR_NOTIFICATION_NOT_FOUND");

        var updated = 0;
        if (!entity.IsRead)
        {
            entity.IsRead = true;
            await _db.SaveChangesAsync(ct);
            updated = 1;
        }

        var remaining = await GetUnreadCountAsync(userId, ct);
        return new NotificationReadResponseDto(notificationId, updated, remaining);
    }

    public async Task<NotificationReadResponseDto> MarkAllReadAsync(long userId, CancellationToken ct)
    {
        if (_db.Database.IsRelational())
        {
            var count = await _db.Notifications
                .Where(n => n.UserId == userId && !n.IsRead)
                .ExecuteUpdateAsync(s => s.SetProperty(n => n.IsRead, true), ct);
            return new NotificationReadResponseDto(null, count, 0);
        }

        var unread = await _db.Notifications
            .Where(n => n.UserId == userId && !n.IsRead)
            .ToListAsync(ct);

        foreach (var n in unread)
        {
            n.IsRead = true;
        }
        await _db.SaveChangesAsync(ct);

        return new NotificationReadResponseDto(null, unread.Count, 0);
    }

    public async Task DeleteAsync(long userId, long notificationId, CancellationToken ct)
    {
        var entity = await _db.Notifications
            .FirstOrDefaultAsync(n => n.NotificationId == notificationId && n.UserId == userId, ct)
            ?? throw AppException.NotFound("Không tìm thấy thông báo.", "ERR_NOTIFICATION_NOT_FOUND");

        _db.Notifications.Remove(entity);
        await _db.SaveChangesAsync(ct);
    }
}

public interface ISupportTicketService
{
    Task<List<SupportTicketResponseDto>> GetMyTicketsAsync(long userId, CancellationToken ct);
    Task<SupportTicketResponseDto> CreateTicketAsync(long userId, SupportTicketCreateRequest request, CancellationToken ct);
    Task<AdminSupportTicketListResponseDto> GetAdminTicketsAsync(
        int page, int size, string? status, string? priority, string? search, CancellationToken ct);
    Task<SupportTicketResponseDto> UpdateTicketAsync(
        long staffUserId, long ticketId, SupportTicketResolveRequest request, CancellationToken ct);
    Task<List<SupportTicketMessageResponseDto>> GetMessagesAsync(
        long requesterUserId, string requesterRole, long ticketId, CancellationToken ct);
    Task<SupportTicketMessageResponseDto> AddMessageAsync(
        long senderUserId, string senderRole, long ticketId, SupportTicketMessageCreateRequest request, CancellationToken ct);
}

public sealed class SupportTicketService : ISupportTicketService
{
    private static readonly HashSet<string> AllowedPriorities = new(StringComparer.OrdinalIgnoreCase)
    {
        "LOW", "MEDIUM", "HIGH", "URGENT"
    };

    private static readonly HashSet<string> AllowedStatuses = new(StringComparer.OrdinalIgnoreCase)
    {
        "OPEN", "IN_PROGRESS", "RESOLVED", "CLOSED", "REJECTED"
    };

    private readonly IPortalDbContext _db;

    public SupportTicketService(IPortalDbContext db) => _db = db;

    private static string NormalizeAndValidatePriority(string? rawPriority, string defaultValue = "MEDIUM")
    {
        var value = string.IsNullOrWhiteSpace(rawPriority)
            ? defaultValue
            : rawPriority.Trim().ToUpperInvariant();
        if (!AllowedPriorities.Contains(value))
        {
            throw AppException.BadRequest(
                "Mức độ ưu tiên không hợp lệ. Chỉ chấp nhận: LOW, MEDIUM, HIGH, URGENT.",
                "ERR_INVALID_TICKET_PRIORITY");
        }
        return value;
    }

    private static string NormalizeAndValidateStatus(string? rawStatus)
    {
        var value = (rawStatus ?? string.Empty).Trim().ToUpperInvariant();
        if (!AllowedStatuses.Contains(value))
        {
            throw AppException.BadRequest(
                "Trạng thái phiếu hỗ trợ không hợp lệ. Chỉ chấp nhận: OPEN, IN_PROGRESS, RESOLVED, CLOSED, REJECTED.",
                "ERR_INVALID_TICKET_STATUS");
        }
        return value;
    }

    private static bool IsStaffOrAdmin(string? role) =>
        string.Equals(role, "STAFF", StringComparison.OrdinalIgnoreCase)
        || string.Equals(role, "ADMIN", StringComparison.OrdinalIgnoreCase);

    public async Task<List<SupportTicketResponseDto>> GetMyTicketsAsync(long userId, CancellationToken ct)
    {
        var rows = await _db.SupportTickets
            .AsNoTracking()
            .Include(t => t.User)
            .Include(t => t.HandledBy)
            .Include(t => t.Messages.OrderBy(m => m.CreatedAt).ThenBy(m => m.MessageId))
                .ThenInclude(m => m.Sender)
            .Where(t => t.UserId == userId)
            .OrderByDescending(t => t.CreatedAt)
            .ToListAsync(ct);

        return rows.Select(MapTicket).ToList();
    }

    public async Task<SupportTicketResponseDto> CreateTicketAsync(
        long userId, SupportTicketCreateRequest request, CancellationToken ct)
    {
        var now = DateTime.UtcNow;
        var priority = NormalizeAndValidatePriority(request.Priority);

        var entity = new SupportTicketEntity
        {
            UserId = userId,
            Subject = request.Subject!.Trim(),
            Description = request.Description!.Trim(),
            Priority = priority,
            Status = "OPEN",
            CreatedAt = now,
            UpdatedAt = now
        };
        _db.SupportTickets.Add(entity);
        await _db.SaveChangesAsync(ct);

        var loaded = await _db.SupportTickets
            .AsNoTracking()
            .Include(t => t.User)
            .Include(t => t.HandledBy)
            .Include(t => t.Messages)
                .ThenInclude(m => m.Sender)
            .FirstAsync(t => t.TicketId == entity.TicketId, ct);

        return MapTicket(loaded);
    }

    public async Task<AdminSupportTicketListResponseDto> GetAdminTicketsAsync(
        int page, int size, string? status, string? priority, string? search, CancellationToken ct)
    {
        var safePage = Math.Max(page, 1);
        var safeSize = Math.Clamp(size, 1, 100);

        var query = _db.SupportTickets
            .AsNoTracking()
            .Include(t => t.User)
            .Include(t => t.HandledBy)
            .Include(t => t.Messages.OrderBy(m => m.CreatedAt).ThenBy(m => m.MessageId))
                .ThenInclude(m => m.Sender)
            .AsQueryable();

        if (!string.IsNullOrWhiteSpace(status) && !status.Equals("ALL", StringComparison.OrdinalIgnoreCase))
        {
            var st = status.Trim().ToUpperInvariant();
            query = st == "WAITING"
                ? query.Where(t => t.Status == "OPEN" || t.Status == "IN_PROGRESS")
                : query.Where(t => t.Status == st);
        }

        if (!string.IsNullOrWhiteSpace(priority) && !priority.Equals("ALL", StringComparison.OrdinalIgnoreCase))
        {
            var pr = priority.Trim().ToUpperInvariant();
            query = query.Where(t => t.Priority == pr);
        }

        if (!string.IsNullOrWhiteSpace(search))
        {
            var kw = search.Trim().ToLowerInvariant();
            query = query.Where(t =>
                t.Subject.ToLower().Contains(kw)
                || t.Description.ToLower().Contains(kw)
                || t.User.FullName.ToLower().Contains(kw)
                || t.User.Email.ToLower().Contains(kw));
        }

        var total = await query.LongCountAsync(ct);
        var rows = await query
            .OrderByDescending(t => t.CreatedAt)
            .ThenByDescending(t => t.TicketId)
            .Skip((safePage - 1) * safeSize)
            .Take(safeSize)
            .ToListAsync(ct);

        var statusCounts = await _db.SupportTickets
            .AsNoTracking()
            .GroupBy(t => t.Status)
            .Select(g => new { Status = g.Key, Count = g.LongCount() })
            .ToDictionaryAsync(x => x.Status, x => x.Count, ct);

        var totalPages = (int)Math.Ceiling(total / (double)safeSize);
        return new AdminSupportTicketListResponseDto
        {
            Content = rows.Select(MapTicket).ToList(),
            Page = safePage,
            Size = safeSize,
            TotalElements = total,
            TotalPages = totalPages,
            HasNext = safePage < totalPages,
            StatusCounts = statusCounts
        };
    }

    public async Task<SupportTicketResponseDto> UpdateTicketAsync(
        long staffUserId, long ticketId, SupportTicketResolveRequest request, CancellationToken ct)
    {
        var entity = await _db.SupportTickets
            .Include(t => t.User)
            .Include(t => t.HandledBy)
            .Include(t => t.Messages)
            .FirstOrDefaultAsync(t => t.TicketId == ticketId, ct)
            ?? throw AppException.NotFound($"Không tìm thấy phiếu hỗ trợ ID {ticketId}.", "ERR_TICKET_NOT_FOUND");

        var now = DateTime.UtcNow;
        var oldStatus = entity.Status;
        var nextStatus = NormalizeAndValidateStatus(request.Status);
        entity.Status = nextStatus;
        if (!string.IsNullOrWhiteSpace(request.Priority))
        {
            entity.Priority = NormalizeAndValidatePriority(request.Priority, entity.Priority);
        }

        var trimmedNote = request.ResolutionNote?.Trim();
        if (request.ResolutionNote is not null)
        {
            entity.ResolutionNote = trimmedNote;
        }
        entity.HandledByUserId = staffUserId;
        if (entity.Status is "RESOLVED" or "CLOSED" or "REJECTED")
        {
            entity.ResolvedAt ??= now;
        }
        entity.UpdatedAt = now;

        // Đồng bộ ghi chú xử lý vào luồng trao đổi để khách và nhân viên theo dõi liền mạch.
        if (!string.IsNullOrWhiteSpace(trimmedNote))
        {
            var lastStaffMsg = entity.Messages
                .OrderByDescending(m => m.CreatedAt)
                .ThenByDescending(m => m.MessageId)
                .FirstOrDefault(m => m.SenderRole != "CUSTOMER");
            if (lastStaffMsg is null || !string.Equals(lastStaffMsg.Content, trimmedNote, StringComparison.Ordinal))
            {
                var staffRole = await _db.Users.AsNoTracking()
                    .Where(u => u.UserId == staffUserId)
                    .Select(u => u.Role.ToString())
                    .FirstOrDefaultAsync(ct) ?? "STAFF";

                _db.SupportTicketMessages.Add(new SupportTicketMessageEntity
                {
                    TicketId = entity.TicketId,
                    SenderId = staffUserId,
                    SenderRole = staffRole,
                    Content = trimmedNote,
                    CreatedAt = now
                });
            }
        }

        _db.Notifications.Add(new NotificationEntity
        {
            UserId = entity.UserId,
            Title = $"Cập nhật phiếu hỗ trợ #{entity.TicketId}",
            Content = $"Phiếu '{entity.Subject}' đã chuyển trạng thái {entity.Status}.",
            IsRead = false,
            CreatedAt = now
        });

        _db.AuditLogs.Add(new AuditLogEntity
        {
            UserId = staffUserId,
            Action = "UPDATE_SUPPORT_TICKET",
            EntityName = "SUPPORT_TICKET",
            EntityId = entity.TicketId.ToString(),
            OldValue = oldStatus,
            NewValue = $"{entity.Status}{(string.IsNullOrWhiteSpace(trimmedNote) ? "" : $" | {trimmedNote[..Math.Min(120, trimmedNote.Length)]}")}",
            CreatedAt = now
        });

        await _db.SaveChangesAsync(ct);

        var refreshed = await _db.SupportTickets
            .AsNoTracking()
            .Include(t => t.User)
            .Include(t => t.HandledBy)
            .Include(t => t.Messages.OrderBy(m => m.CreatedAt).ThenBy(m => m.MessageId))
                .ThenInclude(m => m.Sender)
            .FirstAsync(t => t.TicketId == ticketId, ct);
        return MapTicket(refreshed);
    }

    public async Task<List<SupportTicketMessageResponseDto>> GetMessagesAsync(
        long requesterUserId, string requesterRole, long ticketId, CancellationToken ct)
    {
        var ticket = await _db.SupportTickets
            .AsNoTracking()
            .FirstOrDefaultAsync(t => t.TicketId == ticketId, ct)
            ?? throw AppException.NotFound($"Không tìm thấy phiếu hỗ trợ ID {ticketId}.", "ERR_TICKET_NOT_FOUND");

        if (!IsStaffOrAdmin(requesterRole) && ticket.UserId != requesterUserId)
        {
            throw AppException.Forbidden("Bạn không có quyền xem phiếu hỗ trợ này.", "ERR_TICKET_FORBIDDEN");
        }

        var rows = await _db.SupportTicketMessages
            .AsNoTracking()
            .Include(m => m.Sender)
            .Where(m => m.TicketId == ticketId)
            .OrderBy(m => m.CreatedAt)
            .ThenBy(m => m.MessageId)
            .ToListAsync(ct);

        return rows.Select(MapMessage).ToList();
    }

    public async Task<SupportTicketMessageResponseDto> AddMessageAsync(
        long senderUserId, string senderRole, long ticketId, SupportTicketMessageCreateRequest request, CancellationToken ct)
    {
        var content = request.Content?.Trim();
        if (string.IsNullOrWhiteSpace(content))
        {
            throw AppException.BadRequest("Nội dung phản hồi không được để trống.", "ERR_TICKET_MESSAGE_EMPTY");
        }

        var ticket = await _db.SupportTickets
            .FirstOrDefaultAsync(t => t.TicketId == ticketId, ct)
            ?? throw AppException.NotFound($"Không tìm thấy phiếu hỗ trợ ID {ticketId}.", "ERR_TICKET_NOT_FOUND");

        var isStaff = IsStaffOrAdmin(senderRole);
        if (!isStaff && ticket.UserId != senderUserId)
        {
            throw AppException.Forbidden("Bạn không có quyền phản hồi phiếu hỗ trợ này.", "ERR_TICKET_FORBIDDEN");
        }

        if (!isStaff && ticket.Status is "CLOSED" or "REJECTED")
        {
            throw AppException.BadRequest(
                "Phiếu hỗ trợ đã đóng hoặc bị từ chối, không thể gửi thêm phản hồi.",
                "ERR_TICKET_CLOSED");
        }

        var now = DateTime.UtcNow;
        var normalizedRole = isStaff
            ? (string.Equals(senderRole, "ADMIN", StringComparison.OrdinalIgnoreCase) ? "ADMIN" : "STAFF")
            : "CUSTOMER";

        var message = new SupportTicketMessageEntity
        {
            TicketId = ticket.TicketId,
            SenderId = senderUserId,
            SenderRole = normalizedRole,
            Content = content,
            CreatedAt = now
        };
        _db.SupportTicketMessages.Add(message);

        if (isStaff)
        {
            ticket.HandledByUserId = senderUserId;
            if (ticket.Status == "OPEN")
            {
                ticket.Status = "IN_PROGRESS";
            }
            _db.Notifications.Add(new NotificationEntity
            {
                UserId = ticket.UserId,
                Title = $"Phản hồi mới cho phiếu hỗ trợ #{ticket.TicketId}",
                Content = content.Length > 140 ? $"{content[..140]}..." : content,
                IsRead = false,
                CreatedAt = now
            });
        }
        else if (ticket.Status == "RESOLVED")
        {
            // Khách phản hồi thêm sau khi phiếu đã giải quyết -> mở lại để CSKH tiếp tục xử lý.
            ticket.Status = "OPEN";
            ticket.ResolvedAt = null;
        }

        ticket.UpdatedAt = now;
        await _db.SaveChangesAsync(ct);

        var loaded = await _db.SupportTicketMessages
            .AsNoTracking()
            .Include(m => m.Sender)
            .FirstAsync(m => m.MessageId == message.MessageId, ct);

        return MapMessage(loaded);
    }

    private static SupportTicketMessageResponseDto MapMessage(SupportTicketMessageEntity m) => new(
        m.MessageId,
        m.TicketId,
        m.SenderId,
        m.Sender is not null
            ? m.Sender.FullName
            : (m.SenderRole == "CUSTOMER" ? "Khách hàng" : "CSKH TECHORA"),
        m.SenderRole,
        m.Content,
        m.CreatedAt);

    private static SupportTicketResponseDto MapTicket(SupportTicketEntity t) => new(
        t.TicketId,
        t.UserId,
        t.User?.FullName ?? "Khách hàng",
        t.User?.Email,
        t.Subject,
        t.Description,
        t.Priority,
        t.Status,
        t.ResolutionNote,
        t.HandledBy is not null ? $"{t.HandledBy.FullName} ({t.HandledBy.Role})" : null,
        t.ResolvedAt,
        t.CreatedAt,
        t.UpdatedAt,
        t.Messages
            .OrderBy(m => m.CreatedAt)
            .ThenBy(m => m.MessageId)
            .Select(MapMessage)
            .ToList());
}

public interface IAdminAuditLogService
{
    Task<AuditLogListResponseDto> GetLogsAsync(
        int page, int size, long? userId, string? action, string? entityName, DateOnly? fromDate, DateOnly? toDate, string? search, CancellationToken ct);
}

public sealed class AdminAuditLogService : IAdminAuditLogService
{
    private readonly IPortalDbContext _db;

    public AdminAuditLogService(IPortalDbContext db) => _db = db;

    public async Task<AuditLogListResponseDto> GetLogsAsync(
        int page, int size, long? userId, string? action, string? entityName, DateOnly? fromDate, DateOnly? toDate, string? search, CancellationToken ct)
    {
        var safePage = Math.Max(page, 1);
        var safeSize = Math.Clamp(size, 1, 100);

        var query = _db.AuditLogs.AsNoTracking().AsQueryable();

        if (userId.HasValue)
        {
            query = query.Where(l => l.UserId == userId.Value);
        }
        if (!string.IsNullOrWhiteSpace(action))
        {
            var act = action.Trim().ToLowerInvariant();
            query = query.Where(l => l.Action.ToLower().Contains(act));
        }
        if (!string.IsNullOrWhiteSpace(entityName))
        {
            var ent = entityName.Trim().ToLowerInvariant();
            query = query.Where(l => l.EntityName.ToLower().Contains(ent));
        }
        if (fromDate.HasValue)
        {
            var start = fromDate.Value.ToDateTime(TimeOnly.MinValue, DateTimeKind.Utc);
            query = query.Where(l => l.CreatedAt >= start);
        }
        if (toDate.HasValue)
        {
            var end = toDate.Value.ToDateTime(TimeOnly.MaxValue, DateTimeKind.Utc);
            query = query.Where(l => l.CreatedAt <= end);
        }
        if (!string.IsNullOrWhiteSpace(search))
        {
            var kw = search.Trim().ToLowerInvariant();
            query = query.Where(l =>
                l.Action.ToLower().Contains(kw)
                || l.EntityName.ToLower().Contains(kw)
                || (l.NewValue != null && l.NewValue.ToLower().Contains(kw))
                || (l.OldValue != null && l.OldValue.ToLower().Contains(kw)));
        }

        var total = await query.LongCountAsync(ct);
        var rows = await query
            .OrderByDescending(l => l.CreatedAt)
            .ThenByDescending(l => l.LogId)
            .Skip((safePage - 1) * safeSize)
            .Take(safeSize)
            .ToListAsync(ct);

        var userIds = rows.Where(r => r.UserId.HasValue).Select(r => r.UserId!.Value).Distinct().ToList();
        var userMap = userIds.Count == 0
            ? new Dictionary<long, string>()
            : await _db.Users.AsNoTracking()
                .Where(u => userIds.Contains(u.UserId))
                .ToDictionaryAsync(u => u.UserId, u => $"{u.FullName} ({u.Role})", ct);

        var items = rows.Select(l => new AuditLogItemResponseDto(
            l.LogId,
            l.UserId,
            l.UserId.HasValue && userMap.TryGetValue(l.UserId.Value, out var name) ? name : "Hệ thống",
            l.Action,
            l.EntityName,
            l.EntityId,
            l.OldValue,
            l.NewValue,
            DateTime.SpecifyKind(l.CreatedAt, DateTimeKind.Utc).ToString("O"))).ToList();

        var totalPages = (int)Math.Ceiling(total / (double)safeSize);
        return new AuditLogListResponseDto
        {
            Content = items,
            Page = safePage,
            Size = safeSize,
            TotalElements = total,
            TotalPages = totalPages,
            HasNext = safePage < totalPages
        };
    }
}
