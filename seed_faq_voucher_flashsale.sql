-- ============================================================================
-- TECHORA - Seed FAQ, Voucher & Flash Sale (Promotions) chuẩn bán lẻ công nghệ
-- Tương thích 100% với MySQL schema (faqs, vouchers, promotions, promotion_variants)
-- và bộ dữ liệu 50 sản phẩm / 105 biến thể trong seed_products_50.sql
-- Lưu ý: Chạy sau seed_categories_brands.sql và seed_products_50.sql
-- ============================================================================

SET NAMES utf8mb4;
START TRANSACTION;

-- ============================================================================
-- 1. BẢNG FAQS (14 câu hỏi chuẩn TMĐT công nghệ, phủ đủ 7 nhóm chủ đề)
-- Các mã category khớp FAQ_TOPIC_LABELS trên FaqSupportPage & PortalFaqManagerView
-- ============================================================================
INSERT INTO faqs (category, question, answer, sort_order, is_visible, created_at, updated_at) VALUES
(
    'WARRANTY',
    'Sản phẩm tại TECHORA được bảo hành chính hãng như thế nào?',
    'Toàn bộ điện thoại, laptop, tablet, đồng hồ và phụ kiện tại TECHORA đều là hàng chính hãng mới 100%, nguyên seal. Thời hạn bảo hành tiêu chuẩn từ 12 đến 36 tháng tùy hãng (Apple AASP, Samsung, Xiaomi, ASUS, Dell, Sony...) và được kích hoạt bảo hành điện tử theo số IMEI/Serial ngay khi xuất kho.',
    1,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'WARRANTY',
    'Tôi có thể tra cứu thời hạn bảo hành theo số IMEI/Serial ở đâu?',
    'Bạn có thể kiểm tra trực tiếp trong mục "Đơn hàng của tôi" trên TECHORA sau khi đơn chuyển trạng thái Hoàn thành, hoặc tra cứu trên cổng bảo hành chính hãng của nhà sản xuất bằng mã IMEI/Serial ghi trên hóa đơn điện tử.',
    2,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'RETURN_POLICY',
    'Chính sách 1 đổi 1 trong 30 ngày áp dụng cho những trường hợp nào?',
    'TECHORA hỗ trợ 1 đổi 1 sản phẩm tương đương trong vòng 30 ngày đầu kể từ ngày nhận hàng nếu phát sinh lỗi phần cứng từ nhà sản xuất (có biên bản xác nhận từ Trung tâm Bảo hành ủy quyền). Sản phẩm đổi trả cần đầy đủ hộp, phụ kiện đi kèm, không trầy xước cấn móp hoặc vào nước.',
    1,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'RETURN_POLICY',
    'Thời gian hoàn tiền sau khi hủy đơn hoặc trả hàng mất bao lâu?',
    'Đối với đơn thanh toán VNPay / thẻ ATM / thẻ quốc tế, tiền sẽ được hoàn về tài khoản gốc trong 3–7 ngày làm việc (tùy ngân hàng phát hành). Đối với đơn thanh toán chuyển khoản VietQR hoặc COD đã đối soát, TECHORA hoàn tiền trong vòng 24–48 giờ làm việc kể từ khi xác nhận yêu cầu.',
    2,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'ORDER',
    'Cơ chế giữ chỗ tồn kho 30 phút khi đặt hàng hoạt động ra sao?',
    'Ngay khi bạn nhấn Đặt hàng, hệ thống TECHORA sẽ tự động khóa giữ chỗ (Stock Reservation) số lượng sản phẩm khả dụng trong kho tối đa 30 phút để đảm bảo không bị người khác mua mất trong lúc bạn thanh toán. Nếu quá 30 phút chưa hoàn tất thanh toán online, hệ thống tự động hủy giữ chỗ và hoàn lại tồn kho.',
    1,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'ORDER',
    'Tôi có thể xuất hóa đơn VAT cho công ty khi mua hàng tại TECHORA không?',
    'Có. TECHORA hỗ trợ xuất hóa đơn GTGT điện tử (VAT) cho toàn bộ đơn hàng cá nhân và doanh nghiệp. Bạn chỉ cần ghi chú thông tin Tên công ty, Mã số thuế và Email nhận hóa đơn ở bước Thanh toán hoặc liên hệ CSKH qua hotline 1800.6018 trong ngày đặt hàng.',
    2,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'SHIPPING',
    'Thời gian giao hàng và phí vận chuyển được tính như thế nào?',
    'TECHORA miễn phí giao hàng tiêu chuẩn toàn quốc cho đơn hàng từ 500.000đ trở lên. Giao nhanh nội thành Hà Nội / TP.HCM nhận trong 2–4 giờ; các tỉnh thành khác giao trong 1–3 ngày làm việc qua đơn vị vận chuyển uy tín có bảo hiểm hàng hóa 100%.',
    1,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'SHIPPING',
    'Tôi có được đồng kiểm ngoại quan trước khi thanh toán COD không?',
    'Có. Khi nhận hàng COD, bạn được quyền kiểm tra tình trạng niêm phong hộp, đúng tên sản phẩm, màu sắc, dung lượng ghi trên phiếu giao hàng trước khi thanh toán cho shipper. Lưu ý chưa bóc seal kích hoạt máy trước khi hoàn tất thanh toán đối với sản phẩm Apple/Samsung nguyên seal.',
    2,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'PAYMENT',
    'TECHORA hỗ trợ những phương thức thanh toán nào?',
    'Hiện tại TECHORA hỗ trợ đa dạng phương thức thanh toán an toàn: Thanh toán khi nhận hàng (COD), Chuyển khoản nhanh VietQR tự động đối soát tức thì, và Thanh toán trực tuyến qua cổng VNPay (ATM nội địa, Visa/Mastercard/JCB, ví điện tử).',
    1,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'PAYMENT',
    'Chính sách trả góp 0% lãi suất có áp dụng cho sản phẩm Flash Sale không?',
    'Có. Chương trình trả góp 0% qua thẻ tín dụng áp dụng cho đơn hàng từ 3.000.000đ trở lên với kỳ hạn linh hoạt 3, 6, 9 hoặc 12 tháng, bao gồm cả các sản phẩm đang chạy giá ưu đãi Flash Sale (tùy điều kiện từng ngân hàng liên kết).',
    2,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'PROMOTION',
    'Tôi có thể dùng nhiều mã giảm giá (Voucher) trên cùng một đơn hàng không?',
    'Mỗi đơn hàng được áp dụng tối đa 01 mã giảm giá (Voucher) hợp lệ trên trang Thanh toán. Tuy nhiên, bạn vẫn được hưởng đồng thời giá ưu đãi trực tiếp của chương trình Flash Sale trên từng sản phẩm nếu đơn hàng đạt giá trị tối thiểu của Voucher.',
    1,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'PROMOTION',
    'Nếu tôi hủy đơn hàng đã dùng Voucher thì mã giảm giá có được hoàn lại không?',
    'Khi đơn hàng ở trạng thái Chờ xác nhận hoặc Chờ thanh toán bị hủy hợp lệ (hoặc hết hạn giữ chỗ 30 phút), hệ thống TECHORA sẽ tự động hoàn trả lại 01 lượt sử dụng cho mã Voucher đó nếu mã vẫn còn trong thời gian hiệu lực.',
    2,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'ACCOUNT',
    'Làm thế nào để theo dõi trạng thái đơn hàng và lịch sử tìm kiếm?',
    'Sau khi đăng nhập tài khoản TECHORA, bạn vào mục "Đơn hàng của tôi" để xem tiến trình xử lý theo thời gian thực (Chờ thanh toán -> Đã xác nhận -> Đang giao -> Hoàn thành), mã vận đơn và thông báo đẩy trực tiếp trên thanh thông báo.',
    1,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    'ACCOUNT',
    'Thông tin cá nhân và lịch sử giao dịch của tôi được bảo mật ra sao?',
    'TECHORA mã hóa toàn bộ mật khẩu và phiên đăng nhập theo chuẩn bảo mật hiện đại, không lưu thông tin thẻ thanh toán trên máy chủ cửa hàng và cam kết không chia sẻ dữ liệu khách hàng cho bên thứ ba ngoài mục đích giao vận và bảo hành chính hãng.',
    2,
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
);


-- ============================================================================
-- 2. BẢNG VOUCHERS (8 voucher chuẩn TMĐT: đang chạy, sắp chạy, hết lượt, hết hạn, tạm khóa)
-- Lưu ý: voucher_code tối đa 15 ký tự để khớp validation CreateVoucherRequest
-- Dùng ON DUPLICATE KEY UPDATE theo uk_vouchers_code để chạy lại an toàn
-- ============================================================================
INSERT INTO vouchers (
    voucher_code, voucher_name, discount_type, discount_value,
    min_order_value, max_discount_amount, usage_limit, used_count,
    start_date, end_date, is_active, created_at, updated_at
) VALUES
-- 1. Voucher chào bạn mới / mua phụ kiện đơn nhỏ (ACTIVE)
(
    'TECHORANEW',
    'Giảm 100K đơn từ 1 triệu cho thành viên TECHORA',
    'FIXED',
    100000.00,
    1000000.00,
    NULL,
    500,
    84,
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 7 DAY),
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 30 DAY),
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
-- 2. Voucher giảm % có trần tối đa cho phụ kiện & âm thanh (ACTIVE)
(
    'AUDIO10',
    'Giảm 10% tối đa 300K cho đơn từ 2 triệu',
    'PERCENT',
    10.00,
    2000000.00,
    300000.00,
    300,
    67,
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 5 DAY),
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 20 DAY),
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
-- 3. Voucher tầm trung cho Tablet / Smartwatch / Màn hình (ACTIVE)
(
    'TECH300K',
    'Giảm 300K cho đơn công nghệ từ 6 triệu',
    'FIXED',
    300000.00,
    6000000.00,
    NULL,
    250,
    49,
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 3 DAY),
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 15 DAY),
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
-- 4. Voucher giảm % cho Smartphone & Laptop phổ thông (ACTIVE)
(
    'SALETET8',
    'Giảm 8% tối đa 1 triệu cho đơn từ 12 triệu',
    'PERCENT',
    8.00,
    12000000.00,
    1000000.00,
    150,
    38,
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 2 DAY),
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 14 DAY),
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
-- 5. Voucher Flagship / MacBook giá trị cao (ACTIVE)
(
    'VIP1500K',
    'Ưu đãi Flagship giảm 1.5 triệu cho đơn từ 25 triệu',
    'FIXED',
    1500000.00,
    25000000.00,
    NULL,
    80,
    19,
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 1 DAY),
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 10 DAY),
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
-- 6. Voucher sắp diễn ra (UPCOMING)
(
    'PAYDAY12',
    'Săn lương về giảm 12% tối đa 1.2 triệu đơn từ 15 triệu',
    'PERCENT',
    12.00,
    15000000.00,
    1200000.00,
    100,
    0,
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 2 DAY),
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 9 DAY),
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
-- 7. Voucher đã hết lượt (EXHAUSTED)
(
    'FLASH500K',
    'Săn deal chớp nhoáng giảm 500K cho đơn từ 8 triệu',
    'FIXED',
    500000.00,
    8000000.00,
    NULL,
    100,
    100,
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 4 DAY),
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 5 DAY),
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
-- 8. Voucher đã hết hạn (EXPIRED)
(
    'WELCOME200',
    'Ưu đãi khai trương giảm 200K đơn từ 3 triệu',
    'FIXED',
    200000.00,
    3000000.00,
    NULL,
    200,
    164,
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 30 DAY),
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 2 DAY),
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
)
ON DUPLICATE KEY UPDATE
    voucher_name = VALUES(voucher_name),
    discount_type = VALUES(discount_type),
    discount_value = VALUES(discount_value),
    min_order_value = VALUES(min_order_value),
    max_discount_amount = VALUES(max_discount_amount),
    usage_limit = VALUES(usage_limit),
    used_count = VALUES(used_count),
    start_date = VALUES(start_date),
    end_date = VALUES(end_date),
    is_active = VALUES(is_active),
    updated_at = UTC_TIMESTAMP(6);


-- ============================================================================
-- 3. BẢNG PROMOTIONS & PROMOTION_VARIANTS (Flash Sale & Chiến dịch khuyến mãi)
-- Quy tắc nghiệp vụ:
-- - Không trùng product_id hoặc variant_id giữa 2 chiến dịch ACTIVE/UPCOMING giao nhau thời gian
-- - promotional_price phải nhỏ hơn sale_price hiện hành trong product_variants
-- ============================================================================
SET @admin_user_id = (
    SELECT user_id
    FROM users
    WHERE role = 'ADMIN'
    ORDER BY user_id ASC
    LIMIT 1
);

-- Chiến dịch 1 (ACTIVE - hiển thị đồng hồ đếm ngược Flash Sale chính trên Trang chủ)
INSERT INTO promotions (
    created_by_user_id, promotion_name, description, discount_type, discount_value,
    start_date, end_date, status, is_active, created_at, updated_at
) VALUES (
    @admin_user_id,
    'Flash Sale Giờ Vàng Công Nghệ',
    'Giảm sốc giới hạn trong ngày cho flagship iPhone, Samsung Galaxy, MacBook, iPad và phụ kiện chính hãng.',
    NULL,
    NULL,
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 2 HOUR),
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 18 HOUR),
    'ACTIVE',
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
);
SET @promo_flash_id = LAST_INSERT_ID();

INSERT INTO promotion_variants (promotion_id, variant_id, promotional_price, created_at) VALUES
(@promo_flash_id,  1, 30490000.00, UTC_TIMESTAMP(6)), -- iPhone 16 Pro Max 256GB Titan Sa Mạc (sale: 32.990.000)
(@promo_flash_id, 14, 27490000.00, UTC_TIMESTAMP(6)), -- Samsung Galaxy S25 Ultra 256GB Xanh Titan (sale: 29.990.000)
(@promo_flash_id, 28, 13490000.00, UTC_TIMESTAMP(6)), -- Xiaomi 14T Pro 5G 256GB Xám Titan (sale: 14.990.000)
(@promo_flash_id, 37, 23990000.00, UTC_TIMESTAMP(6)), -- MacBook Air 13 inch M4 16/256GB (sale: 25.490.000)
(@promo_flash_id, 43, 29990000.00, UTC_TIMESTAMP(6)), -- ASUS ROG Strix G16 RTX 4060 16/512GB (sale: 32.990.000)
(@promo_flash_id, 61, 13990000.00, UTC_TIMESTAMP(6)), -- iPad Air 6 M2 11 inch WiFi 128GB (sale: 15.290.000)
(@promo_flash_id, 80,  4690000.00, UTC_TIMESTAMP(6)), -- Tai nghe Apple AirPods Pro 2 USB-C (sale: 5.390.000)
(@promo_flash_id, 85,  2690000.00, UTC_TIMESTAMP(6)), -- Loa Bluetooth JBL Charge 5 Đen (sale: 3.190.000)
(@promo_flash_id, 90,  8990000.00, UTC_TIMESTAMP(6)), -- Apple Watch Series 10 GPS 42mm Đen Bóng (sale: 9.990.000)
(@promo_flash_id, 97,   540000.00, UTC_TIMESTAMP(6)); -- Củ sạc nhanh Anker Nano II 65W GaN II (sale: 690.000)

-- Chiến dịch 2 (ACTIVE - Tuần lễ Laptop, Màn hình & Gear, không trùng product_id với Chiến dịch 1)
INSERT INTO promotions (
    created_by_user_id, promotion_name, description, discount_type, discount_value,
    start_date, end_date, status, is_active, created_at, updated_at
) VALUES (
    @admin_user_id,
    'Tuần Lễ Laptop, Màn Hình & Gaming Gear',
    'Ưu đãi đặc biệt cho góc làm việc và học tập: Laptop sinh viên/văn phòng, màn hình 2K 180Hz và gear Logitech.',
    NULL,
    NULL,
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 1 DAY),
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 5 DAY),
    'ACTIVE',
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
);
SET @promo_workstation_id = LAST_INSERT_ID();

INSERT INTO promotion_variants (promotion_id, variant_id, promotional_price, created_at) VALUES
(@promo_workstation_id,  49, 17990000.00, UTC_TIMESTAMP(6)), -- Acer Nitro V 15 ANV15 16/512GB (sale: 19.490.000)
(@promo_workstation_id,  53, 13790000.00, UTC_TIMESTAMP(6)), -- Dell Inspiron 15 3530 i5/16/512GB (sale: 14.990.000)
(@promo_workstation_id,  57, 24990000.00, UTC_TIMESTAMP(6)), -- ASUS Zenbook 14 OLED UX3405 16/512GB (sale: 26.990.000)
(@promo_workstation_id,  74,  5790000.00, UTC_TIMESTAMP(6)), -- Màn hình LG UltraGear 27GS75Q 27" 2K 180Hz (sale: 6.490.000)
(@promo_workstation_id,  76,  9990000.00, UTC_TIMESTAMP(6)), -- Màn hình Dell UltraSharp U2724D 27" 2K 120Hz (sale: 10.890.000)
(@promo_workstation_id, 102,  1890000.00, UTC_TIMESTAMP(6)), -- Chuột không dây Logitech MX Master 3S (sale: 2.190.000)
(@promo_workstation_id, 104,  3390000.00, UTC_TIMESTAMP(6)); -- Bàn phím cơ Logitech G Pro X TKL Lightspeed (sale: 3.890.000)

-- Chiến dịch 3 (UPCOMING - Sắp diễn ra sau khi Chiến dịch 1 & 2 không xung đột thời gian/sản phẩm)
INSERT INTO promotions (
    created_by_user_id, promotion_name, description, discount_type, discount_value,
    start_date, end_date, status, is_active, created_at, updated_at
) VALUES (
    @admin_user_id,
    'Flash Sale Cuối Tuần Bùng Nổ',
    'Đợt giảm giá cuối tuần cho iPhone 16 Pro, Galaxy S25+, MacBook Air 15 inch, iPad Pro M4 và Sony WH-1000XM5.',
    NULL,
    NULL,
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 3 DAY),
    DATE_ADD(UTC_TIMESTAMP(6), INTERVAL 5 DAY),
    'UPCOMING',
    1,
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
);
SET @promo_upcoming_id = LAST_INSERT_ID();

INSERT INTO promotion_variants (promotion_id, variant_id, promotional_price, created_at) VALUES
(@promo_upcoming_id,  4, 24990000.00, UTC_TIMESTAMP(6)), -- iPhone 16 Pro 128GB Titan Tự Nhiên (sale: 26.990.000)
(@promo_upcoming_id, 17, 21990000.00, UTC_TIMESTAMP(6)), -- Samsung Galaxy S25+ 5G 256GB Xanh Navy (sale: 23.990.000)
(@promo_upcoming_id, 39, 27490000.00, UTC_TIMESTAMP(6)), -- MacBook Air 15 inch M3 16/256GB (sale: 29.490.000)
(@promo_upcoming_id, 64, 24990000.00, UTC_TIMESTAMP(6)), -- iPad Pro M4 11 inch OLED 256GB (sale: 26.990.000)
(@promo_upcoming_id, 83,  6190000.00, UTC_TIMESTAMP(6)), -- Tai nghe chụp tai Sony WH-1000XM5 Đen (sale: 6.990.000)
(@promo_upcoming_id, 93,  5490000.00, UTC_TIMESTAMP(6)); -- Samsung Galaxy Watch7 44mm Bluetooth (sale: 6.290.000)

-- Chiến dịch 4 (ENDED - Dữ liệu lịch sử cho Admin Portal)
INSERT INTO promotions (
    created_by_user_id, promotion_name, description, discount_type, discount_value,
    start_date, end_date, status, is_active, created_at, updated_at
) VALUES (
    @admin_user_id,
    'Siêu Hội Công Nghệ Đầu Tháng',
    'Chiến dịch mở bán ưu đãi đầu tháng đã kết thúc.',
    NULL,
    NULL,
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 10 DAY),
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 3 DAY),
    'ENDED',
    0,
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 11 DAY),
    DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 3 DAY)
);
SET @promo_ended_id = LAST_INSERT_ID();

INSERT INTO promotion_variants (promotion_id, variant_id, promotional_price, created_at) VALUES
(@promo_ended_id, 12, 26490000.00, DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 11 DAY)), -- iPhone 15 Pro Max 256GB
(@promo_ended_id, 21, 21490000.00, DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 11 DAY)), -- Samsung Galaxy Z Flip6 5G 256GB
(@promo_ended_id, 45, 19990000.00, DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 11 DAY)), -- ASUS TUF Gaming A15 RTX 4050
(@promo_ended_id, 88,  4190000.00, DATE_SUB(UTC_TIMESTAMP(6), INTERVAL 11 DAY)); -- Loa Bluetooth Marshall Emberton III

COMMIT;
