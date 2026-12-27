-- ============================================================================
-- TECHORA - Cập nhật logo_url cho toàn bộ 17 thương hiệu (brands: 1 -> 17)
-- Upload 17 file trong thư mục seed-media/brands/ (ở thư mục gốc d:\TECHORA) vào bucket `brands`
-- trên MinIO (http://localhost:9011) trước hoặc ngay sau khi chạy script này.
-- ============================================================================

SET NAMES utf8mb4;
START TRANSACTION;

UPDATE brands SET logo_url = 'http://localhost:9010/brands/apple.png',    updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 1;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/samsung.png',  updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 2;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/xiaomi.png',   updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 3;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/oppo.png',     updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 4;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/asus.png',     updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 5;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/lenovo.png',   updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 6;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/acer.png',     updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 7;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/msi.png',      updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 8;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/dell.png',     updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 9;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/hp.png',       updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 10;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/lg.png',       updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 11;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/sony.png',     updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 12;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/jbl.png',      updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 13;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/marshall.png', updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 14;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/garmin.png',   updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 15;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/anker.png',    updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 16;
UPDATE brands SET logo_url = 'http://localhost:9010/brands/logitech.png', updated_at = UTC_TIMESTAMP(6) WHERE brand_id = 17;

COMMIT;
