-- ============================================================================
-- TECHORA - Seed hình ảnh sản phẩm & biến thể nhóm Phụ kiện & Âm thanh (product_id: 39->43, 47->50)
-- Ảnh gốc lưu tại D:\TECHORA\seed-media\products\audio-accessories\ và đã upload lên MinIO bucket `products`.
-- ============================================================================

SET NAMES utf8mb4;
START TRANSACTION;

DELETE FROM product_images WHERE product_id IN (39, 40, 41, 42, 43, 47, 48, 49, 50);

INSERT INTO product_images (product_id, image_url, object_key, is_primary, sort_order, created_at) VALUES
(39, 'http://localhost:9010/products/products/2026/12/21eb99edfda74517a259f73f46cc2590-airpods-pro-2-usbc-trang.png', 'products/2026/12/21eb99edfda74517a259f73f46cc2590-airpods-pro-2-usbc-trang.png', 1, 0, UTC_TIMESTAMP(6)),
(40, 'http://localhost:9010/products/products/2026/12/ae8e8cb50e2f4c959c93a9e74799aa2e-galaxy-buds3-pro-bac.png', 'products/2026/12/ae8e8cb50e2f4c959c93a9e74799aa2e-galaxy-buds3-pro-bac.png', 1, 0, UTC_TIMESTAMP(6)),
(40, 'http://localhost:9010/products/products/2026/12/f913b291bdad4e3dbbbb4fca67c2ed62-galaxy-buds3-pro-trang.png', 'products/2026/12/f913b291bdad4e3dbbbb4fca67c2ed62-galaxy-buds3-pro-trang.png', 0, 1, UTC_TIMESTAMP(6)),
(41, 'http://localhost:9010/products/products/2026/12/0eefb31c40434adb8a0b651f8780425c-sony-wh-1000xm5-den.png', 'products/2026/12/0eefb31c40434adb8a0b651f8780425c-sony-wh-1000xm5-den.png', 1, 0, UTC_TIMESTAMP(6)),
(41, 'http://localhost:9010/products/products/2026/12/098ce9c7191647959c11abba45e5bdb5-sony-wh-1000xm5-bac-platinum.png', 'products/2026/12/098ce9c7191647959c11abba45e5bdb5-sony-wh-1000xm5-bac-platinum.png', 0, 1, UTC_TIMESTAMP(6)),
(42, 'http://localhost:9010/products/products/2026/12/6132b27e70f0486cb28a10d43e67a619-jbl-charge-5-den.png', 'products/2026/12/6132b27e70f0486cb28a10d43e67a619-jbl-charge-5-den.png', 1, 0, UTC_TIMESTAMP(6)),
(42, 'http://localhost:9010/products/products/2026/12/b898ab7a2f904f2e919c66798dbe5fae-jbl-charge-5-xanh-duong.png', 'products/2026/12/b898ab7a2f904f2e919c66798dbe5fae-jbl-charge-5-xanh-duong.png', 0, 1, UTC_TIMESTAMP(6)),
(42, 'http://localhost:9010/products/products/2026/12/7f353f6832e94998857232b197572e67-jbl-charge-5-do.png', 'products/2026/12/7f353f6832e94998857232b197572e67-jbl-charge-5-do.png', 0, 2, UTC_TIMESTAMP(6)),
(43, 'http://localhost:9010/products/products/2026/12/640d64e902614f29b385ab34e5abd6c5-marshall-emberton-iii-den-brass.png', 'products/2026/12/640d64e902614f29b385ab34e5abd6c5-marshall-emberton-iii-den-brass.png', 1, 0, UTC_TIMESTAMP(6)),
(43, 'http://localhost:9010/products/products/2026/12/e5a02507fcf941bd8518c26d419580e4-marshall-emberton-iii-kem.png', 'products/2026/12/e5a02507fcf941bd8518c26d419580e4-marshall-emberton-iii-kem.png', 0, 1, UTC_TIMESTAMP(6)),
(47, 'http://localhost:9010/products/products/2026/12/a4197ebd798d4332bbbc8dde7c4a646d-anker-nano-ii-65w-den-1c.png', 'products/2026/12/a4197ebd798d4332bbbc8dde7c4a646d-anker-nano-ii-65w-den-1c.png', 1, 0, UTC_TIMESTAMP(6)),
(47, 'http://localhost:9010/products/products/2026/12/2726506218ed4e34b27ba19b1cb48dac-anker-nano-ii-65w-den-2c1a.png', 'products/2026/12/2726506218ed4e34b27ba19b1cb48dac-anker-nano-ii-65w-den-2c1a.png', 0, 1, UTC_TIMESTAMP(6)),
(48, 'http://localhost:9010/products/products/2026/12/39ceadacf35b4925839ce3457654ad1f-anker-zolo-20000-den.png', 'products/2026/12/39ceadacf35b4925839ce3457654ad1f-anker-zolo-20000-den.png', 1, 0, UTC_TIMESTAMP(6)),
(48, 'http://localhost:9010/products/products/2026/12/a8368597da3047b88e42e8165bd2bed8-anker-zolo-20000-trang.png', 'products/2026/12/a8368597da3047b88e42e8165bd2bed8-anker-zolo-20000-trang.png', 0, 1, UTC_TIMESTAMP(6)),
(48, 'http://localhost:9010/products/products/2026/12/ef07ba211b8f4085b3649c27c61baa37-anker-zolo-20000-xanh-pastel.png', 'products/2026/12/ef07ba211b8f4085b3649c27c61baa37-anker-zolo-20000-xanh-pastel.png', 0, 2, UTC_TIMESTAMP(6)),
(49, 'http://localhost:9010/products/products/2026/12/09b57e4144a848da84e00245462317bf-logitech-mx-master-3s-den-than-chi.png', 'products/2026/12/09b57e4144a848da84e00245462317bf-logitech-mx-master-3s-den-than-chi.png', 1, 0, UTC_TIMESTAMP(6)),
(49, 'http://localhost:9010/products/products/2026/12/1f1757f30d14442ca01e032051e78b88-logitech-mx-master-3s-xam-nhat.png', 'products/2026/12/1f1757f30d14442ca01e032051e78b88-logitech-mx-master-3s-xam-nhat.png', 0, 1, UTC_TIMESTAMP(6)),
(50, 'http://localhost:9010/products/products/2026/12/0cc8e94699a94f63b1d296e3b1a999f4-logitech-g-pro-x-tkl-den.png', 'products/2026/12/0cc8e94699a94f63b1d296e3b1a999f4-logitech-g-pro-x-tkl-den.png', 1, 0, UTC_TIMESTAMP(6)),
(50, 'http://localhost:9010/products/products/2026/12/9e725abd3fd74409a07f9b70f13c9453-logitech-g-pro-x-tkl-trang.png', 'products/2026/12/9e725abd3fd74409a07f9b70f13c9453-logitech-g-pro-x-tkl-trang.png', 0, 1, UTC_TIMESTAMP(6));

UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/21eb99edfda74517a259f73f46cc2590-airpods-pro-2-usbc-trang.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 80;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/ae8e8cb50e2f4c959c93a9e74799aa2e-galaxy-buds3-pro-bac.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 81;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/f913b291bdad4e3dbbbb4fca67c2ed62-galaxy-buds3-pro-trang.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 82;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/0eefb31c40434adb8a0b651f8780425c-sony-wh-1000xm5-den.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 83;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/098ce9c7191647959c11abba45e5bdb5-sony-wh-1000xm5-bac-platinum.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 84;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/6132b27e70f0486cb28a10d43e67a619-jbl-charge-5-den.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 85;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/b898ab7a2f904f2e919c66798dbe5fae-jbl-charge-5-xanh-duong.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 86;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/7f353f6832e94998857232b197572e67-jbl-charge-5-do.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 87;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/640d64e902614f29b385ab34e5abd6c5-marshall-emberton-iii-den-brass.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 88;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/e5a02507fcf941bd8518c26d419580e4-marshall-emberton-iii-kem.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 89;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/a4197ebd798d4332bbbc8dde7c4a646d-anker-nano-ii-65w-den-1c.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 97;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/2726506218ed4e34b27ba19b1cb48dac-anker-nano-ii-65w-den-2c1a.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 98;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/39ceadacf35b4925839ce3457654ad1f-anker-zolo-20000-den.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 99;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/a8368597da3047b88e42e8165bd2bed8-anker-zolo-20000-trang.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 100;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/ef07ba211b8f4085b3649c27c61baa37-anker-zolo-20000-xanh-pastel.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 101;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/09b57e4144a848da84e00245462317bf-logitech-mx-master-3s-den-than-chi.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 102;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/1f1757f30d14442ca01e032051e78b88-logitech-mx-master-3s-xam-nhat.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 103;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/0cc8e94699a94f63b1d296e3b1a999f4-logitech-g-pro-x-tkl-den.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 104;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/9e725abd3fd74409a07f9b70f13c9453-logitech-g-pro-x-tkl-trang.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 105;

COMMIT;
