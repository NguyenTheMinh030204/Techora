-- ============================================================================
-- TECHORA - Seed hình ảnh sản phẩm & biến thể nhóm Máy tính bảng (product_id: 28 -> 33)
-- Ảnh gốc lưu tại D:\TECHORA\seed-media\products\tablets\ và đã upload lên MinIO bucket `products`.
-- ============================================================================

SET NAMES utf8mb4;
START TRANSACTION;

DELETE FROM product_images WHERE product_id BETWEEN 28 AND 33;

INSERT INTO product_images (product_id, image_url, object_key, is_primary, sort_order, created_at) VALUES
(28, 'http://localhost:9010/products/products/2026/12/6aa40026765348dbb5327c24f341b83c-ipad-air6-m2-11-xanh-duong.png', 'products/2026/12/6aa40026765348dbb5327c24f341b83c-ipad-air6-m2-11-xanh-duong.png', 1, 0, UTC_TIMESTAMP(6)),
(28, 'http://localhost:9010/products/products/2026/12/2397d2efe8974aa593e206b5d72bc573-ipad-air6-m2-11-anh-sao.png', 'products/2026/12/2397d2efe8974aa593e206b5d72bc573-ipad-air6-m2-11-anh-sao.png', 0, 1, UTC_TIMESTAMP(6)),
(28, 'http://localhost:9010/products/products/2026/12/b89a21b3c0094c23b4ff7be845441de4-ipad-air6-m2-11-xam-khong-gian.png', 'products/2026/12/b89a21b3c0094c23b4ff7be845441de4-ipad-air6-m2-11-xam-khong-gian.png', 0, 2, UTC_TIMESTAMP(6)),
(29, 'http://localhost:9010/products/products/2026/12/17edf88947ea44faa4fff736316967a6-ipad-pro-m4-11-den-khong-gian.png', 'products/2026/12/17edf88947ea44faa4fff736316967a6-ipad-pro-m4-11-den-khong-gian.png', 1, 0, UTC_TIMESTAMP(6)),
(29, 'http://localhost:9010/products/products/2026/12/5b6061185b07467885769a243b63c7bd-ipad-pro-m4-11-bac.png', 'products/2026/12/5b6061185b07467885769a243b63c7bd-ipad-pro-m4-11-bac.png', 0, 1, UTC_TIMESTAMP(6)),
(30, 'http://localhost:9010/products/products/2026/12/e1c9211d56fa4597aa88eedbd2bc2949-ipad-gen10-10-9-xanh-duong.png', 'products/2026/12/e1c9211d56fa4597aa88eedbd2bc2949-ipad-gen10-10-9-xanh-duong.png', 1, 0, UTC_TIMESTAMP(6)),
(30, 'http://localhost:9010/products/products/2026/12/ef2930c28cf241cbbc9933e7d2e5ef66-ipad-gen10-10-9-bac.png', 'products/2026/12/ef2930c28cf241cbbc9933e7d2e5ef66-ipad-gen10-10-9-bac.png', 0, 1, UTC_TIMESTAMP(6)),
(31, 'http://localhost:9010/products/products/2026/12/f6e89c33357c411db00d392fa664ca2e-galaxy-tab-s10-plus-xam-moonstone.png', 'products/2026/12/f6e89c33357c411db00d392fa664ca2e-galaxy-tab-s10-plus-xam-moonstone.png', 1, 0, UTC_TIMESTAMP(6)),
(31, 'http://localhost:9010/products/products/2026/12/1d73e631101242b0b4f84aecfc28c96a-galaxy-tab-s10-plus-bac-bach-kim.png', 'products/2026/12/1d73e631101242b0b4f84aecfc28c96a-galaxy-tab-s10-plus-bac-bach-kim.png', 0, 1, UTC_TIMESTAMP(6)),
(32, 'http://localhost:9010/products/products/2026/12/ffaa413e8eb44535be57e046ae8bf171-galaxy-tab-a9-plus-xam-than-chi.png', 'products/2026/12/ffaa413e8eb44535be57e046ae8bf171-galaxy-tab-a9-plus-xam-than-chi.png', 1, 0, UTC_TIMESTAMP(6)),
(32, 'http://localhost:9010/products/products/2026/12/eaaad86371254faba37ec65e40afa6b7-galaxy-tab-a9-plus-xanh-navy.png', 'products/2026/12/eaaad86371254faba37ec65e40afa6b7-galaxy-tab-a9-plus-xanh-navy.png', 0, 1, UTC_TIMESTAMP(6)),
(33, 'http://localhost:9010/products/products/2026/12/171e013392b3435a921ed35b424280ef-xiaomi-pad-7-den-than-chi.png', 'products/2026/12/171e013392b3435a921ed35b424280ef-xiaomi-pad-7-den-than-chi.png', 1, 0, UTC_TIMESTAMP(6)),
(33, 'http://localhost:9010/products/products/2026/12/58fe150870864defaca33d7ed89a1dbf-xiaomi-pad-7-xanh-duong.png', 'products/2026/12/58fe150870864defaca33d7ed89a1dbf-xiaomi-pad-7-xanh-duong.png', 0, 1, UTC_TIMESTAMP(6));

UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/6aa40026765348dbb5327c24f341b83c-ipad-air6-m2-11-xanh-duong.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 61;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/2397d2efe8974aa593e206b5d72bc573-ipad-air6-m2-11-anh-sao.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 62;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/b89a21b3c0094c23b4ff7be845441de4-ipad-air6-m2-11-xam-khong-gian.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 63;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/17edf88947ea44faa4fff736316967a6-ipad-pro-m4-11-den-khong-gian.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 64;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/5b6061185b07467885769a243b63c7bd-ipad-pro-m4-11-bac.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 65;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/e1c9211d56fa4597aa88eedbd2bc2949-ipad-gen10-10-9-xanh-duong.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 66;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/ef2930c28cf241cbbc9933e7d2e5ef66-ipad-gen10-10-9-bac.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 67;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/f6e89c33357c411db00d392fa664ca2e-galaxy-tab-s10-plus-xam-moonstone.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 68;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/1d73e631101242b0b4f84aecfc28c96a-galaxy-tab-s10-plus-bac-bach-kim.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 69;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/ffaa413e8eb44535be57e046ae8bf171-galaxy-tab-a9-plus-xam-than-chi.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 70;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/eaaad86371254faba37ec65e40afa6b7-galaxy-tab-a9-plus-xanh-navy.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 71;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/171e013392b3435a921ed35b424280ef-xiaomi-pad-7-den-than-chi.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 72;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/58fe150870864defaca33d7ed89a1dbf-xiaomi-pad-7-xanh-duong.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 73;

COMMIT;
