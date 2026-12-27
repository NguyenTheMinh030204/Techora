-- ============================================================================
-- TECHORA - Seed Danh mục (Categories) & Thương hiệu (Brands) chuẩn bán lẻ công nghệ
-- Tương thích 100% với Techora.Catalog (CategoryUtils, DynamicVariantInputs,
-- MegaMenu) và bộ 50 sản phẩm trong seed_product_specs_50.sql.
-- ============================================================================

SET NAMES utf8mb4;
START TRANSACTION;

-- ============================================================================
-- 1. DANH MỤC GỐC (ROOT CATEGORIES: 1 -> 6)
-- Giữ ID 1..4 và slug gốc để khớp route & bộ lọc FE (?category=phone|tablet|laptop|accessory)
-- ============================================================================
INSERT INTO categories (category_id, parent_id, name, slug, description, is_visible, variant_schema, created_at, updated_at) VALUES
(
    1,
    NULL,
    'Điện thoại di động',
    'dien-thoai-di-dong',
    'Smartphone chính hãng VN/A, bảo hành điện tử, hỗ trợ trả góp 0%',
    1,
    '[{"key":"color","label":"Màu sắc","storage":"COLUMN","type":"text","required":true},{"key":"ramGb","label":"RAM","storage":"COLUMN","type":"select","options":[4,6,8,12,16],"unit":"GB","required":true},{"key":"romGb","label":"Bộ nhớ trong","storage":"COLUMN","type":"select","options":[64,128,256,512,1024],"unit":"GB","required":true},{"key":"edition","label":"Phiên bản","storage":"ATTRIBUTE","type":"select","options":["VN/A","Chính hãng","eSIM"],"required":false}]',
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    2,
    NULL,
    'Máy tính bảng',
    'may-tinh-bang',
    'Tablet học tập, giải trí, thiết kế đồ họa và làm việc di động',
    1,
    '[{"key":"color","label":"Màu sắc","storage":"COLUMN","type":"text","required":true},{"key":"ramGb","label":"RAM","storage":"COLUMN","type":"select","options":[4,6,8,12,16],"unit":"GB","required":true},{"key":"romGb","label":"Bộ nhớ trong","storage":"COLUMN","type":"select","options":[64,128,256,512,1024],"unit":"GB","required":true},{"key":"connectionType","label":"Chuẩn kết nối","storage":"COLUMN","type":"select","options":["Wifi Only","5G + Wifi","LTE"],"required":true},{"key":"edition","label":"Phiên bản","storage":"ATTRIBUTE","type":"select","options":["Chính hãng","eSIM"],"required":false}]',
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    3,
    NULL,
    'Laptop & MacBook',
    'laptop-pc',
    'MacBook, Laptop Gaming hiệu năng cao và Laptop văn phòng mỏng nhẹ',
    1,
    '[{"key":"color","label":"Màu sắc","storage":"COLUMN","type":"text","required":true},{"key":"cpu","label":"Vi xử lý (CPU)","storage":"ATTRIBUTE","type":"text","required":true},{"key":"ramGb","label":"RAM","storage":"COLUMN","type":"select","options":[8,16,32,64],"unit":"GB","required":true},{"key":"romGb","label":"Ổ cứng SSD","storage":"COLUMN","type":"select","options":[256,512,1024,2048],"unit":"GB","required":true},{"key":"gpu","label":"Card đồ họa (GPU)","storage":"ATTRIBUTE","type":"text","required":false},{"key":"screen","label":"Màn hình","storage":"ATTRIBUTE","type":"text","required":false}]',
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    4,
    NULL,
    'Phụ kiện & Âm thanh',
    'phu-kien-am-thanh',
    'Tai nghe chống ồn, loa Bluetooth, sạc nhanh GaN và gaming gear chính hãng',
    1,
    '[{"key":"color","label":"Màu sắc","storage":"COLUMN","type":"text","required":true},{"key":"connectionType","label":"Chuẩn kết nối","storage":"COLUMN","type":"select","options":["USB-C","Lightning","USB-A","Bluetooth 5.3","3.5mm","MagSafe","Wireless 2.4G"],"required":true},{"key":"wattage","label":"Công suất","storage":"ATTRIBUTE","type":"text","required":false},{"key":"cableLength","label":"Độ dài dây","storage":"ATTRIBUTE","type":"text","required":false},{"key":"compatibleModel","label":"Thiết bị tương thích","storage":"ATTRIBUTE","type":"text","required":false}]',
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    5,
    NULL,
    'Đồng hồ thông minh',
    'dong-ho-thong-minh',
    'Smartwatch theo dõi sức khỏe, luyện tập thể thao chuyên sâu và định vị GPS',
    1,
    '[{"key":"color","label":"Màu sắc","storage":"COLUMN","type":"text","required":true},{"key":"sizeMm","label":"Kích thước mặt","storage":"ATTRIBUTE","type":"select","options":["40mm","41mm","42mm","44mm","45mm","46mm","49mm"],"required":true},{"key":"connectionType","label":"Chuẩn kết nối","storage":"COLUMN","type":"select","options":["GPS","GPS + LTE","Bluetooth 5.3"],"required":true},{"key":"edition","label":"Phiên bản","storage":"ATTRIBUTE","type":"select","options":["Dây Cao Su","Dây Vải","Viền Titan"],"required":false}]',
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
),
(
    6,
    NULL,
    'Màn hình & PC',
    'man-hinh-pc',
    'Màn hình Gaming tần số quét cao, màn hình đồ họa chuẩn màu và PC Mini',
    1,
    '[{"key":"color","label":"Màu sắc","storage":"COLUMN","type":"text","required":true},{"key":"screen","label":"Kích thước & Độ phân giải","storage":"ATTRIBUTE","type":"text","required":true},{"key":"refreshRate","label":"Tần số quét","storage":"ATTRIBUTE","type":"select","options":["60Hz","75Hz","120Hz","165Hz","180Hz","240Hz"],"required":false},{"key":"connectionType","label":"Cổng kết nối","storage":"COLUMN","type":"select","options":["HDMI + DisplayPort","USB-C + HDMI + DP","Thunderbolt 4"],"required":false}]',
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
);

-- ============================================================================
-- 2. DANH MỤC CON (SUBCATEGORIES: 7 -> 27)
-- Các danh mục con kế thừa variant_schema từ danh mục cha (trừ PC Mini có schema riêng)
-- ============================================================================
INSERT INTO categories (category_id, parent_id, name, slug, description, is_visible, variant_schema, created_at, updated_at) VALUES
-- Nhánh Điện thoại di động (parent_id = 1)
(7,  1, 'iPhone (Apple)',               'iphone-apple',               'Các dòng iPhone chính hãng VN/A từ Apple', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(8,  1, 'Samsung Galaxy',               'samsung-galaxy',             'Galaxy S, Galaxy Z gập và Galaxy A series', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(9,  1, 'Xiaomi / Redmi',               'xiaomi-redmi',               'Flagship Xiaomi Leica và Redmi Note cấu hình cao', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(10, 1, 'OPPO',                         'oppo',                       'Điện thoại OPPO Find và Reno camera chuyên nghiệp', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(11, 1, 'Điện thoại Gaming',            'dien-thoai-gaming',          'Smartphone chuyên game hiệu năng cao, tản nhiệt tối ưu', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),

-- Nhánh Máy tính bảng (parent_id = 2)
(12, 2, 'iPad (Apple)',                 'ipad-apple',                 'iPad Pro, iPad Air, iPad Gen chính hãng Apple', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(13, 2, 'Samsung Galaxy Tab',           'samsung-galaxy-tab',         'Máy tính bảng Samsung Galaxy Tab S và Tab A', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(14, 2, 'Xiaomi Pad',                   'xiaomi-pad',                 'Máy tính bảng Xiaomi Pad màn hình 144Hz giá tốt', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),

-- Nhánh Laptop & MacBook (parent_id = 3)
(15, 3, 'MacBook',                      'macbook',                    'MacBook Air và MacBook Pro chip Apple Silicon', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(16, 3, 'Laptop Gaming',                'laptop-gaming',              'Laptop chơi game RTX từ ASUS ROG, Lenovo Legion, Acer Nitro, MSI', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(17, 3, 'Laptop Văn phòng & Mỏng nhẹ',  'laptop-van-phong-mong-nhe',  'Laptop doanh nhân, học tập từ Dell, HP, ASUS Zenbook, ThinkPad', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),

-- Nhánh Phụ kiện & Âm thanh (parent_id = 4) -> hiển thị thành tab lọc ở Trang chủ
(18, 4, 'Tai nghe Bluetooth & Chống ồn','tai-nghe-bluetooth-chong-on','Tai nghe True Wireless và chụp tai chống ồn chủ động ANC', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(19, 4, 'Loa Bluetooth Di động',        'loa-bluetooth-di-dong',      'Loa di động chống nước JBL, Marshall âm thanh sống động', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(20, 4, 'Sạc nhanh GaN & Pin dự phòng', 'sac-nhanh-gan-pin-du-phong', 'Củ sạc nhanh công nghệ GaN và pin sạc dự phòng PD', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(21, 4, 'Chuột & Bàn phím Gaming',      'chuot-ban-phim-gaming',      'Chuột công thái học và bàn phím cơ không dây cao cấp', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),

-- Nhánh Đồng hồ thông minh (parent_id = 5)
(22, 5, 'Apple Watch',                  'apple-watch',                'Đồng hồ thông minh Apple Watch chính hãng VN/A', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(23, 5, 'Samsung Galaxy Watch',         'samsung-galaxy-watch',       'Đồng hồ thông minh Samsung Galaxy Watch Wear OS', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(24, 5, 'Đồng hồ thể thao Garmin',      'dong-ho-the-thao-garmin',    'Đồng hồ GPS chuyên chạy bộ, triathlon và thể thao ngoài trời', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),

-- Nhánh Màn hình & PC (parent_id = 6)
(25, 6, 'Màn hình Gaming',              'man-hinh-gaming',            'Màn hình tần số quét 165Hz–240Hz, phản hồi 1ms G-Sync / FreeSync', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(26, 6, 'Màn hình Đồ họa & Văn phòng',  'man-hinh-do-hoa-van-phong',  'Màn hình chuẩn màu 100% sRGB / DCI-P3, cổng USB-C tiện dụng', 1, NULL, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(
    27,
    6,
    'PC Mini & Máy tính để bàn',
    'pc-mini-may-tinh-de-ban',
    'Máy tính để bàn nhỏ gọn hiệu năng cao như Apple Mac Mini',
    1,
    '[{"key":"color","label":"Màu sắc","storage":"COLUMN","type":"text","required":true},{"key":"cpu","label":"Vi xử lý (CPU)","storage":"ATTRIBUTE","type":"text","required":true},{"key":"ramGb","label":"RAM","storage":"COLUMN","type":"select","options":[16,24,32,64],"unit":"GB","required":true},{"key":"romGb","label":"Ổ cứng SSD","storage":"COLUMN","type":"select","options":[256,512,1024,2048],"unit":"GB","required":true},{"key":"connectionType","label":"Cổng mạng","storage":"COLUMN","type":"select","options":["Gigabit Ethernet","10Gb Ethernet"],"required":false}]',
    UTC_TIMESTAMP(6),
    UTC_TIMESTAMP(6)
);

-- ============================================================================
-- 3. THƯƠNG HIỆU (BRANDS: 1 -> 17)
-- Khớp đầy đủ 17 hãng của 50 sản phẩm trong seed_product_specs_50.sql
-- Lưu ý: logo_url tạm để NULL (FE tự fallback text hoặc MINIO_BRAND_LOGOS),
-- sẽ cập nhật đồng loạt khi chèn thư mục logo thương hiệu.
-- ============================================================================
INSERT INTO brands (brand_id, name, slug, logo_url, description, is_visible, created_at, updated_at) VALUES
(1,  'Apple',    'apple',    NULL, 'Thương hiệu công nghệ hàng đầu thế giới với hệ sinh thái iPhone, iPad, Mac, Watch và AirPods', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(2,  'Samsung',  'samsung',  NULL, 'Tập đoàn điện tử công nghệ đa quốc gia với dòng Galaxy S, Galaxy Z, Tab, Watch và màn hình Odyssey', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(3,  'Xiaomi',   'xiaomi',   NULL, 'Hệ sinh thái thiết bị thông minh, smartphone camera Leica và máy tính bảng cấu hình cao giá tốt', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(4,  'OPPO',     'oppo',     NULL, 'Thương hiệu smartphone nổi bật với công nghệ camera Hasselblad và sạc siêu nhanh SuperVOOC', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(5,  'ASUS',     'asus',     NULL, 'Nhà sản xuất laptop gaming ROG / TUF, Zenbook OLED, ROG Phone và màn hình đồ họa ProArt', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(6,  'Lenovo',   'lenovo',   NULL, 'Thương hiệu laptop số 1 thế giới với dòng gaming Legion và laptop doanh nhân ThinkPad', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(7,  'Acer',     'acer',     NULL, 'Hãng máy tính nổi tiếng với dòng laptop gaming quốc dân Acer Nitro hiệu năng trên giá thành tốt', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(8,  'MSI',      'msi',      NULL, 'Thương hiệu phần cứng và laptop gaming Katana / Stealth chuyên dụng cho game thủ và creator', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(9,  'Dell',     'dell',     NULL, 'Hãng máy tính Mỹ bền bỉ với laptop Inspiron / XPS và màn hình đồ họa UltraSharp chuẩn màu', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(10, 'HP',       'hp',       NULL, 'Thương hiệu laptop văn phòng và doanh nghiệp Pavilion, Envy, EliteBook hàng đầu toàn cầu', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(11, 'LG',       'lg',       NULL, 'Thương hiệu hiển thị hàng đầu với dòng màn hình gaming UltraGear Nano IPS / OLED tốc độ cao', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(12, 'Sony',     'sony',     NULL, 'Đỉnh cao công nghệ âm thanh chống ồn WH-1000X, Hi-Res Audio và thiết bị giải trí Nhật Bản', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(13, 'JBL',      'jbl',      NULL, 'Thương hiệu loa Bluetooth di động chống nước và âm bass uy lực hàng đầu từ Mỹ', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(14, 'Marshall', 'marshall', NULL, 'Huyền thoại âm thanh cổ điển từ Anh Quốc với thiết kế vintage và chất âm rock đặc trưng', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(15, 'Garmin',   'garmin',   NULL, 'Thương hiệu đồng hồ thông minh GPS đa băng tần chuyên nghiệp cho vận động viên và thể thao', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(16, 'Anker',    'anker',    NULL, 'Thương hiệu phụ kiện sạc nhanh GaN và pin dự phòng PowerIQ số 1 toàn cầu', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6)),
(17, 'Logitech', 'logitech', NULL, 'Hãng phụ kiện chuột văn phòng MX Master và bàn phím cơ gaming G Pro hàng đầu Thụy Sĩ', 1, UTC_TIMESTAMP(6), UTC_TIMESTAMP(6));

-- ============================================================================
-- 4. LIÊN KẾT DANH MỤC - THƯƠNG HIỆU (CATEGORY_BRANDS)
-- Gắn cả danh mục cha (để CategoryMegaMenu lọc đúng hãng theo tab ngành hàng)
-- và danh mục con tương ứng.
-- ============================================================================
INSERT INTO category_brands (category_id, brand_id) VALUES
-- Apple (1)
(1, 1), (7, 1),
(2, 1), (12, 1),
(3, 1), (15, 1),
(4, 1), (18, 1),
(5, 1), (22, 1),
(6, 1), (27, 1),

-- Samsung (2)
(1, 2), (8, 2),
(2, 2), (13, 2),
(4, 2), (18, 2),
(5, 2), (23, 2),
(6, 2), (25, 2),

-- Xiaomi (3)
(1, 3), (9, 3),
(2, 3), (14, 3),

-- OPPO (4)
(1, 4), (10, 4),

-- ASUS (5)
(1, 5), (11, 5),
(3, 5), (16, 5), (17, 5),
(6, 5), (26, 5),

-- Lenovo (6)
(3, 6), (16, 6), (17, 6),

-- Acer (7)
(3, 7), (16, 7),

-- MSI (8)
(3, 8), (16, 8),

-- Dell (9)
(3, 9), (17, 9),
(6, 9), (26, 9),

-- HP (10)
(3, 10), (17, 10),

-- LG (11)
(6, 11), (25, 11),

-- Sony (12)
(4, 12), (18, 12),

-- JBL (13)
(4, 13), (19, 13),

-- Marshall (14)
(4, 14), (19, 14),

-- Garmin (15)
(5, 15), (24, 15),

-- Anker (16)
(4, 16), (20, 16),

-- Logitech (17)
(4, 17), (21, 17);

COMMIT;
