-- ============================================================================
-- TECHORA - Seed hình ảnh sản phẩm & biến thể nhóm Màn hình & PC (product_id: 34 -> 38)
-- Ảnh gốc lưu tại D:\TECHORA\seed-media\products\monitors-pc\ và đã upload lên MinIO bucket `products`.
-- ============================================================================

SET NAMES utf8mb4;
START TRANSACTION;

DELETE FROM product_images WHERE product_id BETWEEN 34 AND 38;

INSERT INTO product_images (product_id, image_url, object_key, is_primary, sort_order, created_at) VALUES
(34, 'http://localhost:9010/products/products/2026/12/bf244cba6e0c45ff86230c1c924b51ec-lg-ultragear-27gs75q-den-do.png', 'products/2026/12/bf244cba6e0c45ff86230c1c924b51ec-lg-ultragear-27gs75q-den-do.png', 1, 0, UTC_TIMESTAMP(6)),
(35, 'http://localhost:9010/products/products/2026/12/0f3ccfcf4dc8411daa9a220e1aa10bfe-samsung-odyssey-g5-27-den-titan.png', 'products/2026/12/0f3ccfcf4dc8411daa9a220e1aa10bfe-samsung-odyssey-g5-27-den-titan.png', 1, 0, UTC_TIMESTAMP(6)),
(36, 'http://localhost:9010/products/products/2026/12/acaeef1ed24a465dac40ef452644180f-dell-ultrasharp-u2724d-bac-bach-kim.png', 'products/2026/12/acaeef1ed24a465dac40ef452644180f-dell-ultrasharp-u2724d-bac-bach-kim.png', 1, 0, UTC_TIMESTAMP(6)),
(37, 'http://localhost:9010/products/products/2026/12/d7b407b9e12d45c69b91b8d1fcf17169-asus-proart-pa278qv-den.png', 'products/2026/12/d7b407b9e12d45c69b91b8d1fcf17169-asus-proart-pa278qv-den.png', 1, 0, UTC_TIMESTAMP(6)),
(38, 'http://localhost:9010/products/products/2026/12/82df5c47dc464023a648e539eaad364a-apple-mac-mini-m4-bac-nhom.png', 'products/2026/12/82df5c47dc464023a648e539eaad364a-apple-mac-mini-m4-bac-nhom.png', 1, 0, UTC_TIMESTAMP(6));

UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/bf244cba6e0c45ff86230c1c924b51ec-lg-ultragear-27gs75q-den-do.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 74;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/0f3ccfcf4dc8411daa9a220e1aa10bfe-samsung-odyssey-g5-27-den-titan.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 75;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/acaeef1ed24a465dac40ef452644180f-dell-ultrasharp-u2724d-bac-bach-kim.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 76;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/d7b407b9e12d45c69b91b8d1fcf17169-asus-proart-pa278qv-den.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 77;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/82df5c47dc464023a648e539eaad364a-apple-mac-mini-m4-bac-nhom.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 78;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/82df5c47dc464023a648e539eaad364a-apple-mac-mini-m4-bac-nhom.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 79;

COMMIT;
