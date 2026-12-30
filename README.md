# Techora (.NET 10 Modular Monolith)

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
- [Tài khoản mặc định (Development)](#tài-khoản-mặc-định-development)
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
├── global.json                      # Khóa phiên bản .NET 10 SDK (rollForward: latestFeature)
├── .env.example                     # Biến môi trường mẫu cho Docker Compose & Development
├── Techora.slnx                     # Solution .NET 10
├── Techora.Api/                     # Host API, Program.cs, Middlewares, Filters, DbContext & Seeder
│   ├── Data/
│   │   ├── TechoraDbContext.cs      # DbContext hợp nhất 5 module
│   │   ├── DatabaseInitializer.cs   # Khởi tạo schema bổ sung & seed tài khoản dev
│   │   └── DemoDataSeeder.cs        # Nạp 50 sản phẩm, specs, ảnh MinIO & bucket policy (--seed-demo)
│   ├── Infrastructure/              # MinioStorageService, OtpSenderService, OrderEmailOutboxEventDispatcher
│   └── Modules/                     # 41 Controllers chia theo Client/ và Admin/
├── Techora.Identity/                # Đăng ký, đăng nhập, OTP, Google OAuth, JWT, địa chỉ, phân quyền
├── Techora.Catalog/                 # Danh mục, thương hiệu, CategoryBrand, sản phẩm, specs, đánh giá
├── Techora.Commerce/                # Giỏ hàng, wishlist, tồn kho, giữ chỗ kho, IMEI/Luhn, voucher, flash sale
├── Techora.Ordering/                # Đơn hàng, Idempotency-Key, thanh toán COD/QR, vận đơn, đổi trả, outbox
├── Techora.Portal/                  # Thống kê doanh thu, Live Chat hub, ticket, FAQ, thông báo, audit logs
├── Techora.Shared/                  # Contracts (ApiResponse), AppException, SecurityConstants, Options
├── tests/Techora.Tests/             # Integration tests (Phase 1 -> Phase 9, QR flow) & Unit tests
├── scripts/                         # seed-dev.ps1 / seed-dev.sh tải & nạp dữ liệu mẫu từ GitHub Releases
├── docker-compose.yml               # MySQL, Redis, MinIO, Kafka, DBX (+ profile full cho API)
├── docker-compose.dotnet.yml        # Compose chạy Production API cùng hạ tầng
└── Dockerfile                       # Multi-stage build .NET 10 SDK -> ASP.NET 10 Runtime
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
- **Toàn vẹn tồn kho, Khuyến mãi & Đặt hàng**:
  - Hỗ trợ `Idempotency-Key` (kèm unique index `(user_id, idempotency_key)` trên bảng `orders`) chống tạo trùng đơn khi retry.
  - Cơ chế `StockReservation` và `InventoryResilience` (Circuit Breaker + Concurrency limiter) bảo vệ trừ/giữ tồn kho.
  - Quản lý vòng đời IMEI/Serial (kiểm tra chuẩn Luhn) và nhật ký `imei_histories` gắn với đơn hàng & bảo hành.
  - Voucher hỗ trợ giới hạn lượt/khách hàng (`PerUserLimit`), phạm vi danh mục/sản phẩm và tự động hoàn lượt khi hủy đơn, hủy thanh toán QR hoặc quá hạn thanh toán; Flash Sale hỗ trợ giới hạn suất (`StockLimit`, `MaxPerUser`).
  - Support Ticket hỗ trợ trao đổi 2 chiều (`support_ticket_messages`) kèm kiểm soát whitelist `Priority`/`Status`, và quản trị Banner động từ DB (`banners`).
  - Outbox worker (`OrderEmailOutboxEventDispatcher`) gửi email xác nhận đơn hàng/thanh toán/hủy qua MailKit khi cấu hình SMTP; Audit Log ghi nhận đầy đủ các thao tác quản trị (User, Kho, Khuyến mãi, Đổi trả, FAQ, Banner, Ticket).

---

## Nhóm API & Realtime Hubs

Mọi controller đều mở đồng thời route `/api/v1/...` và alias tương thích `/nextgen/api/v1/...`, trả về định dạng chuẩn `ApiResponse<T>`.

| Phân hệ | Client Endpoints (`/api/v1/...`) | Admin / Staff Endpoints (`/api/v1/admin/...`) |
| :--- | :--- | :--- |
| **Identity** | `auth/*`, `users/*` | `admin/users/*` |
| **Catalog** | `categories/*`, `brands/*`, `products/*`, `reviews/*` | `admin/categories/*`, `admin/brands/*`, `admin/products/*`, `admin/reviews/*`, `admin/storage/*` |
| **Commerce** | `cart/*`, `wishlists/*`, `promotions/*`, `vouchers/*`, `imeis/*` | `admin/inventories/*`, `admin/imeis/*`, `admin/promotions/*`, `admin/vouchers/*` |
| **Ordering** | `orders/*`, `payments/*`, `shipments/*`, `returns/*` | `admin/orders/*`, `admin/payments/*`, `admin/shipments/*`, `admin/returns/*` |
| **Portal** | `banners/*`, `faqs/*`, `notifications/*`, `support-tickets/*`, `chat/*` | `admin/reports/*`, `admin/realtime/*`, `admin/banners/*`, `admin/chat/*`, `admin/support-tickets/*`, `admin/faqs/*`, `admin/audit-logs/*` |

- **Health Check**: `GET /health`
- **OpenAPI UI (Development)**: `GET /scalar/v1`
- **SignalR Hubs**: `/hubs/chat` (Live Chat), `/hubs/storefront` (cập nhật storefront realtime)

---

## Hướng dẫn Cài đặt & Khởi chạy

### Yêu cầu
- [.NET 10 SDK](https://dotnet.microsoft.com/download) (được kiểm tra qua `global.json`)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)

### Bước 1: Tạo file `.env` (tùy chọn) & Khởi chạy hạ tầng

```powershell
# Tùy chọn: copy .env.example nếu muốn tùy chỉnh mật khẩu / cấu hình Docker
Copy-Item .env.example .env

docker compose up -d techora-mysql techora-redis techora-minio techora-minio-init
```

*(Nếu không tạo `.env`, cả `docker-compose.yml` và `appsettings.Development.json` đều dùng chung bộ thông số dev mặc định `techora123` / `techoraadmin123` nên kết nối khớp nhau ngay lập tức. Thêm `techora-kafka` hoặc dùng `--profile full` nếu muốn chạy cả API trong container).*

Các cổng dịch vụ mặc định:
- **MySQL 8.0**: `127.0.0.1:3308` (Database: `Techora`)
- **Redis 7**: `127.0.0.1:6381`
- **MinIO API / Console**: `http://127.0.0.1:9010` / `http://127.0.0.1:9011`

### Bước 2: Seed dữ liệu mẫu & ảnh MinIO (tùy chọn cho máy mới)

Dữ liệu mẫu (11 file SQL + 115 ảnh `seed-media`) được tách riêng trên [GitHub Releases (`seed-data-v1`)](https://github.com/NguyenTheMinh030204/Techora/releases/tag/seed-data-v1) để giữ repository mã nguồn gọn nhẹ.

Khi cần nạp đủ 50 sản phẩm, thông số, FAQ, voucher, flash sale và ảnh MinIO (kèm tự động cấp quyền `public-read` cho các bucket), chỉ cần chạy 1 lệnh:

```powershell
# Windows (PowerShell)
./scripts/seed-dev.ps1

# Hoặc chạy trực tiếp trên mọi hệ điều hành (Windows / macOS / Linux)
dotnet run --project Techora.Api --launch-profile http -- --seed-demo
```

Script sẽ tự động tải `seed-data.zip` từ GitHub Releases về thư mục `seed-data/` (đã nằm trong `.gitignore`), import vào MySQL và upload ảnh lên MinIO. *(Thêm `--force` nếu muốn tải lại và ghi đè dữ liệu mẫu; hoặc đặt biến `SEED_BUNDLE_URL` nếu dùng mirror riêng).*

### Bước 3: Chạy Backend API

```powershell
dotnet run --project Techora.Api --launch-profile http
```

- Khi chạy `Development`, `Program.cs` tự nạp các biến từ `.env` (`DB_PASSWORD`, `REDIS_PASSWORD`, `MINIO_ACCESS_KEY`, `MINIO_SECRET_KEY`, `JWT_SECRET_KEY`, `MAIL_*`, `AUTH_GOOGLE_CLIENT_ID`).
- API chạy tại: `http://localhost:5080`
- Tài liệu API tương tác (Scalar): `http://localhost:5080/scalar/v1`

---

## Tài khoản mặc định (Development)

Được khởi tạo tự động bởi `DatabaseInitializer.cs` khi chạy môi trường `Development` trên database trống:

| Vai trò | Email | Số điện thoại | Mật khẩu |
| :--- | :--- | :--- | :--- |
| `ADMIN` | `admin@techora.vn` | `0900000001` | `Techora@123` |
| `STAFF` | `staff@techora.vn` | `0900000002` | `Techora@123` |
| `CUSTOMER` | `customer@techora.vn` | `0900000003` | `Techora@123` |

> Mặc định `Auth:LoginOtpRequired` là `false` trong `appsettings.json` để đăng nhập trực tiếp trong môi trường phát triển.

---

## Kiểm thử & CI

Dự án sử dụng GitHub Actions (`.github/workflows/dotnet-ci.yml`) để build và chạy toàn bộ bộ test xUnit ở cấu hình `Release`:

```powershell
dotnet restore Techora.slnx
dotnet build Techora.slnx --no-restore --configuration Release
dotnet test Techora.slnx --no-build --configuration Release
```
