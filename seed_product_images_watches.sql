-- ============================================================================
-- TECHORA - Seed hình ảnh sản phẩm & biến thể nhóm Đồng hồ thông minh (product_id: 44 -> 46)
-- Ảnh gốc lưu tại D:\TECHORA\seed-media\products\watches\ và đã upload lên MinIO bucket `products`.
-- ============================================================================

SET NAMES utf8mb4;
START TRANSACTION;

DELETE FROM product_images WHERE product_id BETWEEN 44 AND 46;

INSERT INTO product_images (product_id, image_url, object_key, is_primary, sort_order, created_at) VALUES
(44, 'http://localhost:9010/products/products/2026/12/b8c64a1c02e04623a3fec870ad735ab5-apple-watch-series-10-jet-black.png', 'products/2026/12/b8c64a1c02e04623a3fec870ad735ab5-apple-watch-series-10-jet-black.png', 1, 0, UTC_TIMESTAMP(6)),
(44, 'http://localhost:9010/products/products/2026/12/17b738b45b31491b89665810f9ad2fae-apple-watch-series-10-vang-hong.png', 'products/2026/12/17b738b45b31491b89665810f9ad2fae-apple-watch-series-10-vang-hong.png', 0, 1, UTC_TIMESTAMP(6)),
(44, 'http://localhost:9010/products/products/2026/12/1d3fd8b9ed1b466f920721715f07f3a2-apple-watch-series-10-bac.png', 'products/2026/12/1d3fd8b9ed1b466f920721715f07f3a2-apple-watch-series-10-bac.png', 0, 2, UTC_TIMESTAMP(6)),
(45, 'http://localhost:9010/products/products/2026/12/386194a020744042b9d0fa826b2ebd0d-galaxy-watch7-44mm-xanh-reu.png', 'products/2026/12/386194a020744042b9d0fa826b2ebd0d-galaxy-watch7-44mm-xanh-reu.png', 1, 0, UTC_TIMESTAMP(6)),
(45, 'http://localhost:9010/products/products/2026/12/1466eeaba446418a9279e7bd5a893843-galaxy-watch7-44mm-bac.png', 'products/2026/12/1466eeaba446418a9279e7bd5a893843-galaxy-watch7-44mm-bac.png', 0, 1, UTC_TIMESTAMP(6)),
(46, 'http://localhost:9010/products/products/2026/12/55f71c00fb224aafa68457ce15d645f6-garmin-forerunner-265-den-xam.png', 'products/2026/12/55f71c00fb224aafa68457ce15d645f6-garmin-forerunner-265-den-xam.png', 1, 0, UTC_TIMESTAMP(6)),
(46, 'http://localhost:9010/products/products/2026/12/55da550226634e9292e59e1e5e75bbf3-garmin-forerunner-265-xanh-aqua.png', 'products/2026/12/55da550226634e9292e59e1e5e75bbf3-garmin-forerunner-265-xanh-aqua.png', 0, 1, UTC_TIMESTAMP(6));

UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/b8c64a1c02e04623a3fec870ad735ab5-apple-watch-series-10-jet-black.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 90;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/17b738b45b31491b89665810f9ad2fae-apple-watch-series-10-vang-hong.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 91;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/1d3fd8b9ed1b466f920721715f07f3a2-apple-watch-series-10-bac.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 92;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/386194a020744042b9d0fa826b2ebd0d-galaxy-watch7-44mm-xanh-reu.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 93;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/1466eeaba446418a9279e7bd5a893843-galaxy-watch7-44mm-bac.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 94;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/55f71c00fb224aafa68457ce15d645f6-garmin-forerunner-265-den-xam.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 95;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/55da550226634e9292e59e1e5e75bbf3-garmin-forerunner-265-xanh-aqua.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 96;

COMMIT;
