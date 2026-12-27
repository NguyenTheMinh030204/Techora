# TECHORA Backend (.NET 10 Modular Monolith)

Backend API cho nền tảng thương mại điện tử bán lẻ thiết bị công nghệ chính hãng **TECHORA** (Điện thoại, Laptop, Máy tính bảng, Đồng hồ thông minh, Màn hình/PC và Phụ kiện). Dự án được xây dựng theo kiến trúc **Modular Monolith** trên **.NET 10 / ASP.NET Core**, tối ưu tính nhất quán dữ liệu, bảo mật JWT/RBAC, xử lý tồn kho đồng thời và thông báo thời gian thực.

> Frontend đồng hành: [TECHORA-Frontend](https://github.com/NguyenTheMinh030204/TECHORA-Frontend)

---

## Mục lục

- [Kiến trúc hệ thống](#kiến-trúc-hệ-thống)
- [Công nghệ & Thư viện chính](#công-nghệ--thư-viện-chính)
- [Cấu trúc các Module & Thư mục](#cấu-trúc-các-module--thư-mục)
- [Cơ chế Bảo mật & Độ tin cậy](#cơ-chế-bảo-mật--độ-tin-cậy)
- [Nhóm API & Realtime Hubs](#nhóm-api--realtime-hubs)
- [Hướng dẫn Cài đặt & Khởi chạy](#hướng-dẫn-cài-đặt--khởi-chạy)
- [Seed dữ liệu mẫu & Tài khoản mặc định](#seed-dữ-liệu-mẫu--tài-khoản-mặc-định)
- [Kiểm thử & CI](#kiểm-thử--ci)

---

## Kiến trúc hệ thống

```mermaid
flowchart TB
    Client["Storefront & Admin Portal\n(React + Vite :3000)"]
    Api["Techora.Api\nASP.NET Core .NET 10 (:5080)\nAuth • RateLimit • SignalR • OpenAPI"]

    subgraph Modules["Modular Monolith"]
        Identity["Techora.Identity\nAuth, JWT, OTP, User, Address"]
        Catalog["Techora.Catalog\nCategory, Brand, Product, Review"]
        Commerce["Techora.Commerce\nCart, Wishlist, Inventory, IMEI, Voucher, Promo"]
        Ordering["Techora.Ordering\nOrder, Payment, QR Pay, Shipment, Return"]
        Portal["Techora.Portal\nReport, SSE, LiveChat, Ticket, FAQ, Audit"]
        Shared["Techora.Shared\nApiResponse, Exceptions, Options, Cache"]
    end

    MySQL[("MySQL 8.0\n:3308")]
    Redis[("Redis 7\n:6381")]
    MinIO[("MinIO S3\n:9010 / :9011")]
    Kafka[("Apache Kafka 3.9\n:9095 (profile: full)")]

    Client -->|REST /api/v1 & SignalR| Api
    Api --> Modules
    Modules --> MySQL
    Modules --> Redis
    Api --> MinIO
    Modules -.-> Kafka
```

---

## Công nghệ & Thư viện chính

| Thành phần | Công nghệ / Phiên bản |
| :--- | :--- |
| **Runtime & Framework** | .NET 10 (`net10.0`), ASP.NET Core Web API |
| **Database & ORM** | MySQL 8.0, Entity Framework Core 10 (`MySql.EntityFrameworkCore`) |
| **Cache & Session** | Redis 7 (`StackExchange.Redis`, fallback cục bộ khi `abortConnect=false`) |
| **Object Storage** | MinIO (`Minio` 7.0.0 — lưu ảnh sản phẩm, thương hiệu, banner, đánh giá, avatar) |
| **Realtime** | ASP.NET Core SignalR (`/hubs/chat`, `/hubs/storefront`) & Server-Sent Events (SSE) |
| **Validation & Security** | `FluentValidation` 12.2, `BCrypt.Net-Next` 4.2, `JwtBearer`, `Google.Apis.Auth` |
| **Email & Resilience** | `MailKit` 4.11, `Microsoft.Extensions.Http.Resilience` (Polly retry/circuit breaker/timeout) |
| **API Docs** | `Microsoft.AspNetCore.OpenApi` + `Scalar.AspNetCore` (`/scalar/v1` ở Development) |
| **Testing** | xUnit (`tests/Techora.Tests` — Unit & Integration tests) |

---

## Cấu trúc các Module & Thư mục

```text
TECHORA/
├── Techora.slnx                     # Solution .NET 10
├── Techora.Api/                     # Host API, Program.cs, Middlewares, Filters, DbContext & Seeder
│   ├── Data/
│   │   ├── TechoraDbContext.cs      # DbContext hợp nhất 5 module
│   │   └── DatabaseInitializer.cs   # Khởi tạo schema bổ sung & seed tài khoản dev
│   ├── Infrastructure/              # MinioStorageService, OtpSenderService
│   └── Modules/                     # 40 Controllers chia theo Client/ và Admin/
├── Techora.Identity/                # Đăng ký, đăng nhập, OTP, Google OAuth, JWT, địa chỉ, phân quyền
├── Techora.Catalog/                 # Danh mục, thương hiệu, CategoryBrand, sản phẩm, specs, đánh giá
├── Techora.Commerce/                # Giỏ hàng, wishlist, tồn kho, giữ chỗ kho, IMEI/Luhn, voucher, flash sale
├── Techora.Ordering/                # Đơn hàng, Idempotency-Key, thanh toán COD/QR, vận đơn, đổi trả, outbox
├── Techora.Portal/                  # Thống kê doanh thu, Live Chat hub, ticket, FAQ, thông báo, audit logs
├── Techora.Shared/                  # Contracts (ApiResponse), AppException, SecurityConstants, Options
├── tests/Techora.Tests/             # Integration tests (Phase 1 -> Phase 9, QR flow) & Unit tests
├── docker-compose.yml               # MySQL, Redis, MinIO, Kafka, DBX (+ profile full cho API)
├── docker-compose.dotnet.yml        # Compose chạy Production API cùng hạ tầng
├── Dockerfile                       # Multi-stage build .NET 10 SDK -> ASP.NET 10 Runtime
└── seed_*.sql                       # Bộ SQL seed danh mục, thương hiệu, 50 sản phẩm, specs, ảnh, FAQ, voucher
```

---

## Cơ chế Bảo mật & Độ tin cậy

- **JWT Access + HttpOnly Refresh Token Rotation**:
  - Access Token kiểm tra chặt `token_type`, `jti` blacklist trên Redis, trạng thái tài khoản (`ACTIVE` / `LOCKED`) và `TokenVersion` trong DB để thu hồi phiên tức thì.
  - Refresh Token lưu qua HttpOnly cookie (hoặc body fallback) hỗ trợ rotation và thu hồi khi đăng xuất.
- **RBAC & Resource Ownership**:
  - Tách biệt endpoint `/api/v1/...` (Storefront/Khách hàng) và `/api/v1/admin/...` (`ADMIN` / `STAFF`), kiểm tra quyền sở hữu tài nguyên (`userId`) cho đơn hàng, thanh toán, đổi trả, địa chỉ, ticket.
- **Rate Limiting**:
  - Policy `auth-strict` cho các endpoint xác thực nhạy cảm.
  - Policy `order-checkout` giới hạn tần suất tạo đơn theo user/IP.
  - Global rate limiter cho các route công khai (bỏ qua `/health`, `/scalar`, `/openapi`).
- **Toàn vẹn tồn kho & Đặt hàng**:
  - Hỗ trợ `Idempotency-Key` (kèm unique index `(user_id, idempotency_key)` trên bảng `orders`) chống tạo trùng đơn khi retry.
  - Cơ chế `StockReservation` và `InventoryResilience` (Circuit Breaker + Concurrency limiter) bảo vệ trừ/giữ tồn kho.
  - Quản lý vòng đời IMEI/Serial (kiểm tra chuẩn Luhn) và nhật ký `imei_histories` gắn với đơn hàng & bảo hành.

---

## Nhóm API & Realtime Hubs

Mọi controller đều mở đồng thời route `/api/v1/...` và alias tương thích `/nextgen/api/v1/...`, trả về định dạng chuẩn `ApiResponse<T>`.

| Phân hệ | Client Endpoints (`/api/v1/...`) | Admin / Staff Endpoints (`/api/v1/admin/...`) |
| :--- | :--- | :--- |
| **Identity** | `auth/*`, `users/*` | `admin/users/*` |
| **Catalog** | `categories/*`, `brands/*`, `products/*`, `reviews/*` | `admin/categories/*`, `admin/brands/*`, `admin/products/*`, `admin/reviews/*`, `admin/storage/*` |
| **Commerce** | `cart/*`, `wishlists/*`, `promotions/*`, `vouchers/*`, `imeis/*` | `admin/inventories/*`, `admin/imeis/*`, `admin/promotions/*`, `admin/vouchers/*` |
| **Ordering** | `orders/*`, `payments/*`, `shipments/*`, `returns/*` | `admin/orders/*`, `admin/payments/*`, `admin/shipments/*`, `admin/returns/*` |
| **Portal** | `banners/*`, `faqs/*`, `notifications/*`, `support-tickets/*`, `chat/*` | `admin/reports/*`, `admin/realtime/*`, `admin/chat/*`, `admin/support-tickets/*`, `admin/faqs/*`, `admin/audit-logs/*` |

- **Health Check**: `GET /health`
- **OpenAPI UI (Development)**: `GET /scalar/v1`
- **SignalR Hubs**: `/hubs/chat` (Live Chat), `/hubs/storefront` (cập nhật storefront realtime)

---

## Hướng dẫn Cài đặt & Khởi chạy

### Yêu cầu
- [.NET 10 SDK](https://dotnet.microsoft.com/download)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)

### Bước 1: Khởi chạy hạ tầng bằng Docker Compose

```powershell
docker compose up -d techora-mysql techora-redis techora-minio techora-minio-init
```

*(Tùy chọn: thêm `techora-kafka` hoặc chạy cả API qua container bằng `docker compose --profile full up -d`).*

Các cổng dịch vụ mặc định:
- **MySQL 8.0**: `127.0.0.1:3308` (Database: `Techora`)
- **Redis 7**: `127.0.0.1:6381`
- **MinIO API / Console**: `http://127.0.0.1:9010` / `http://127.0.0.1:9011`

### Bước 2: Cấu hình kết nối

Kiểm tra cấu hình tại `Techora.Api/appsettings.Development.json` (hoặc file `.env` ở thư mục gốc `TECHORA/` — `Program.cs` tự nạp `MINIO_ACCESS_KEY`, `MINIO_SECRET_KEY`, `MAIL_USERNAME`, `MAIL_PASSWORD` khi chạy `Development`):

- `ConnectionStrings:DefaultConnection` — Chuỗi kết nối MySQL (`Port=3308;Database=Techora`)
- `Redis:ConnectionString` — Chuỗi kết nối Redis (`127.0.0.1:6381`)
- `Jwt:SecretKey` — Khóa ký JWT tối thiểu 32 ký tự (bắt buộc thay đổi ở môi trường Production)
- `Minio:*` — Endpoint (`http://127.0.0.1:9010`) và thông tin xác thực MinIO
- `Auth:GoogleClientId`, `Mail:*`, `Sms:*` — Tùy chọn cho Google OAuth & gửi OTP

### Bước 3: Chạy Backend API

```powershell
dotnet run --project Techora.Api --launch-profile http
```

- API chạy tại: `http://localhost:5080`
- Tài liệu API tương tác (Scalar): `http://localhost:5080/scalar/v1`

---

## Seed dữ liệu mẫu & Tài khoản mặc định

1. **Tài khoản tự động (`DatabaseInitializer.cs`)**: Khi chạy ở `Development` và bảng `users` đang trống, hệ thống tự động tạo 3 tài khoản:

| Vai trò | Email | Số điện thoại | Mật khẩu |
| :--- | :--- | :--- | :--- |
| `ADMIN` | `admin@techora.vn` | `0900000001` | `Techora@123` |
| `STAFF` | `staff@techora.vn` | `0900000002` | `Techora@123` |
| `CUSTOMER` | `customer@techora.vn` | `0900000003` | `Techora@123` |

> Mặc định `Auth:LoginOtpRequired` là `false` trong `appsettings.json` để đăng nhập trực tiếp trong môi trường phát triển.

2. **Seed 50 sản phẩm & danh mục mẫu**: Import các file SQL trong thư mục gốc theo thứ tự:
   1. `seed_categories_brands.sql`
   2. `seed_brand_logos.sql`
   3. `seed_products_50.sql`
   4. `seed_product_specs_50.sql`
   5. `seed_product_images_phones.sql`, `seed_product_images_laptops.sql`, `seed_product_images_tablets.sql`, `seed_product_images_watches.sql`, `seed_product_images_monitors_pc.sql`, `seed_product_images_audio_accessories.sql`
   6. `seed_faq_voucher_flashsale.sql`

---

## Kiểm thử & CI

Dự án sử dụng GitHub Actions (`.github/workflows/dotnet-ci.yml`) để build và chạy toàn bộ bộ test xUnit ở cấu hình `Release`:

```powershell
dotnet restore Techora.slnx
dotnet build Techora.slnx --no-restore --configuration Release
dotnet test Techora.slnx --no-build --configuration Release
```
