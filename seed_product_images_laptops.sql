-- ============================================================================
-- TECHORA - Seed hình ảnh sản phẩm & biến thể nhóm Laptop & MacBook (product_id: 16 -> 27)
-- Ảnh gốc lưu tại D:\TECHORA\seed-media\products\laptops\ và đã upload lên MinIO bucket `products`.
-- ============================================================================

SET NAMES utf8mb4;
START TRANSACTION;

DELETE FROM product_images WHERE product_id BETWEEN 16 AND 27;

INSERT INTO product_images (product_id, image_url, object_key, is_primary, sort_order, created_at) VALUES
(16, 'http://localhost:9010/products/products/2026/12/3c7a699f553549b89492b8a4fdbfe82c-mba13-m4-xanh-da-troi.png', 'products/2026/12/3c7a699f553549b89492b8a4fdbfe82c-mba13-m4-xanh-da-troi.png', 1, 0, UTC_TIMESTAMP(6)),
(16, 'http://localhost:9010/products/products/2026/12/175cec5e13c545378ab8b601d689ed50-mba13-m4-dem-xanh-tham.png', 'products/2026/12/175cec5e13c545378ab8b601d689ed50-mba13-m4-dem-xanh-tham.png', 0, 1, UTC_TIMESTAMP(6)),
(17, 'http://localhost:9010/products/products/2026/12/99fa62eb75b74818959ec008ca27fc75-mba15-m3-anh-sao.png', 'products/2026/12/99fa62eb75b74818959ec008ca27fc75-mba15-m3-anh-sao.png', 1, 0, UTC_TIMESTAMP(6)),
(17, 'http://localhost:9010/products/products/2026/12/5878a796eebb4620bda7b8a8de75e1b4-mba15-m3-xam-khong-gian.png', 'products/2026/12/5878a796eebb4620bda7b8a8de75e1b4-mba15-m3-xam-khong-gian.png', 0, 1, UTC_TIMESTAMP(6)),
(18, 'http://localhost:9010/products/products/2026/12/f1de9d6237a5407d8e5a797930aac356-mbp14-m4p-den-khong-gian.png', 'products/2026/12/f1de9d6237a5407d8e5a797930aac356-mbp14-m4p-den-khong-gian.png', 1, 0, UTC_TIMESTAMP(6)),
(18, 'http://localhost:9010/products/products/2026/12/44078ebf19da41f09025c72187ae3167-mbp14-m4p-bac.png', 'products/2026/12/44078ebf19da41f09025c72187ae3167-mbp14-m4p-bac.png', 0, 1, UTC_TIMESTAMP(6)),
(19, 'http://localhost:9010/products/products/2026/12/92cfaedfbad444d2b414c7f5f94afe72-rog-strix-g16-xam-eclipse.png', 'products/2026/12/92cfaedfbad444d2b414c7f5f94afe72-rog-strix-g16-xam-eclipse.png', 1, 0, UTC_TIMESTAMP(6)),
(20, 'http://localhost:9010/products/products/2026/12/b79fb932e8ca47c7a246509e56eb1305-tuf-a15-xam-mecha.png', 'products/2026/12/b79fb932e8ca47c7a246509e56eb1305-tuf-a15-xam-mecha.png', 1, 0, UTC_TIMESTAMP(6)),
(20, 'http://localhost:9010/products/products/2026/12/bbcff6ae126c4a29a1dc52237b8d9fba-tuf-a15-den-graphite.png', 'products/2026/12/bbcff6ae126c4a29a1dc52237b8d9fba-tuf-a15-den-graphite.png', 0, 1, UTC_TIMESTAMP(6)),
(21, 'http://localhost:9010/products/products/2026/12/794d1a6868d24d9288cecab68ecdda2d-legion-slim5-xam-luna.png', 'products/2026/12/794d1a6868d24d9288cecab68ecdda2d-legion-slim5-xam-luna.png', 1, 0, UTC_TIMESTAMP(6)),
(22, 'http://localhost:9010/products/products/2026/12/3407e572111c4a31a98e3ab4a580d5a0-nitro-v15-den-obsidian.png', 'products/2026/12/3407e572111c4a31a98e3ab4a580d5a0-nitro-v15-den-obsidian.png', 1, 0, UTC_TIMESTAMP(6)),
(23, 'http://localhost:9010/products/products/2026/12/5a7740390d524f57abf66c8cbf458e1c-msi-katana15-den.png', 'products/2026/12/5a7740390d524f57abf66c8cbf458e1c-msi-katana15-den.png', 1, 0, UTC_TIMESTAMP(6)),
(24, 'http://localhost:9010/products/products/2026/12/e00fe36be4cc4720903433fa7126fecb-dell-3530-bac-platinum.png', 'products/2026/12/e00fe36be4cc4720903433fa7126fecb-dell-3530-bac-platinum.png', 1, 0, UTC_TIMESTAMP(6)),
(24, 'http://localhost:9010/products/products/2026/12/91ef639f4bd84524912703a2dcefe029-dell-3530-den-carbon.png', 'products/2026/12/91ef639f4bd84524912703a2dcefe029-dell-3530-den-carbon.png', 0, 1, UTC_TIMESTAMP(6)),
(25, 'http://localhost:9010/products/products/2026/12/1dfe69c06ea64ff59c83c0a7e1d6a806-hp-pavilion15-vang-am.png', 'products/2026/12/1dfe69c06ea64ff59c83c0a7e1d6a806-hp-pavilion15-vang-am.png', 1, 0, UTC_TIMESTAMP(6)),
(25, 'http://localhost:9010/products/products/2026/12/7ae2a6c8af13483cbb4a997c5316d03b-hp-pavilion15-bac-tu-nhien.jpg', 'products/2026/12/7ae2a6c8af13483cbb4a997c5316d03b-hp-pavilion15-bac-tu-nhien.jpg', 0, 1, UTC_TIMESTAMP(6)),
(26, 'http://localhost:9010/products/products/2026/12/534ca367cde848e88da3232eeb1db8b2-zenbook14-xanh-ponder.png', 'products/2026/12/534ca367cde848e88da3232eeb1db8b2-zenbook14-xanh-ponder.png', 1, 0, UTC_TIMESTAMP(6)),
(26, 'http://localhost:9010/products/products/2026/12/0e50a7a306b24482b0c300d893696285-zenbook14-bac-suong-mu.jpg', 'products/2026/12/0e50a7a306b24482b0c300d893696285-zenbook14-bac-suong-mu.jpg', 0, 1, UTC_TIMESTAMP(6)),
(27, 'http://localhost:9010/products/products/2026/12/d4f3c09ac60b47078682099c5db70ee0-thinkpad-x1c-gen12-den-carbon.png', 'products/2026/12/d4f3c09ac60b47078682099c5db70ee0-thinkpad-x1c-gen12-den-carbon.png', 1, 0, UTC_TIMESTAMP(6));

UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/3c7a699f553549b89492b8a4fdbfe82c-mba13-m4-xanh-da-troi.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 37;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/175cec5e13c545378ab8b601d689ed50-mba13-m4-dem-xanh-tham.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 38;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/99fa62eb75b74818959ec008ca27fc75-mba15-m3-anh-sao.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 39;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/5878a796eebb4620bda7b8a8de75e1b4-mba15-m3-xam-khong-gian.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 40;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/f1de9d6237a5407d8e5a797930aac356-mbp14-m4p-den-khong-gian.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 41;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/44078ebf19da41f09025c72187ae3167-mbp14-m4p-bac.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 42;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/92cfaedfbad444d2b414c7f5f94afe72-rog-strix-g16-xam-eclipse.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 43;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/92cfaedfbad444d2b414c7f5f94afe72-rog-strix-g16-xam-eclipse.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 44;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/b79fb932e8ca47c7a246509e56eb1305-tuf-a15-xam-mecha.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 45;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/bbcff6ae126c4a29a1dc52237b8d9fba-tuf-a15-den-graphite.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 46;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/794d1a6868d24d9288cecab68ecdda2d-legion-slim5-xam-luna.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 47;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/794d1a6868d24d9288cecab68ecdda2d-legion-slim5-xam-luna.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 48;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/3407e572111c4a31a98e3ab4a580d5a0-nitro-v15-den-obsidian.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 49;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/3407e572111c4a31a98e3ab4a580d5a0-nitro-v15-den-obsidian.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 50;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/5a7740390d524f57abf66c8cbf458e1c-msi-katana15-den.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 51;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/5a7740390d524f57abf66c8cbf458e1c-msi-katana15-den.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 52;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/e00fe36be4cc4720903433fa7126fecb-dell-3530-bac-platinum.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 53;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/91ef639f4bd84524912703a2dcefe029-dell-3530-den-carbon.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 54;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/1dfe69c06ea64ff59c83c0a7e1d6a806-hp-pavilion15-vang-am.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 55;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/7ae2a6c8af13483cbb4a997c5316d03b-hp-pavilion15-bac-tu-nhien.jpg', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 56;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/534ca367cde848e88da3232eeb1db8b2-zenbook14-xanh-ponder.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 57;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/0e50a7a306b24482b0c300d893696285-zenbook14-bac-suong-mu.jpg', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 58;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/d4f3c09ac60b47078682099c5db70ee0-thinkpad-x1c-gen12-den-carbon.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 59;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/d4f3c09ac60b47078682099c5db70ee0-thinkpad-x1c-gen12-den-carbon.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 60;

COMMIT;
