-- ============================================================================
-- TECHORA - Seed hình ảnh sản phẩm & biến thể nhóm Điện thoại (product_id: 1 -> 15)
-- Ảnh gốc lưu tại D:\TECHORA\seed-media\products\phones\ và đã upload lên MinIO bucket `products`.
-- ============================================================================

SET NAMES utf8mb4;
START TRANSACTION;

DELETE FROM product_images WHERE product_id BETWEEN 1 AND 15;

INSERT INTO product_images (product_id, image_url, object_key, is_primary, sort_order, created_at) VALUES
(1, 'http://localhost:9010/products/products/2026/12/a1874943cfb1442aa77702af5122482e-ip16pm-titan-sa-mac.png', 'products/2026/12/a1874943cfb1442aa77702af5122482e-ip16pm-titan-sa-mac.png', 1, 0, UTC_TIMESTAMP(6)),
(1, 'http://localhost:9010/products/products/2026/12/2907aa22246d48e39419dd024d9bb2e5-ip16pm-titan-tu-nhien.png', 'products/2026/12/2907aa22246d48e39419dd024d9bb2e5-ip16pm-titan-tu-nhien.png', 0, 1, UTC_TIMESTAMP(6)),
(1, 'http://localhost:9010/products/products/2026/12/8e7da36aa23243cc8a811d871c690ea5-ip16pm-titan-den.png', 'products/2026/12/8e7da36aa23243cc8a811d871c690ea5-ip16pm-titan-den.png', 0, 2, UTC_TIMESTAMP(6)),
(2, 'http://localhost:9010/products/products/2026/12/f4e6331d7c20441197985d528955c826-ip16p-titan-tu-nhien.png', 'products/2026/12/f4e6331d7c20441197985d528955c826-ip16p-titan-tu-nhien.png', 1, 0, UTC_TIMESTAMP(6)),
(2, 'http://localhost:9010/products/products/2026/12/f817f866ded04675b72a1f06d535f378-ip16p-titan-sa-mac.png', 'products/2026/12/f817f866ded04675b72a1f06d535f378-ip16p-titan-sa-mac.png', 0, 1, UTC_TIMESTAMP(6)),
(2, 'http://localhost:9010/products/products/2026/12/4284ebdb0ae54e30bc7b9fd809df9032-ip16p-titan-trang.png', 'products/2026/12/4284ebdb0ae54e30bc7b9fd809df9032-ip16p-titan-trang.png', 0, 2, UTC_TIMESTAMP(6)),
(3, 'http://localhost:9010/products/products/2026/12/b8cfe05fd0b4446a9aa10c90383cf1e2-ip16pl-xanh-luu-ly.png', 'products/2026/12/b8cfe05fd0b4446a9aa10c90383cf1e2-ip16pl-xanh-luu-ly.png', 1, 0, UTC_TIMESTAMP(6)),
(3, 'http://localhost:9010/products/products/2026/12/37fcb5faeaae4390a5515ba9d84e5e97-ip16pl-hong.png', 'products/2026/12/37fcb5faeaae4390a5515ba9d84e5e97-ip16pl-hong.png', 0, 1, UTC_TIMESTAMP(6)),
(4, 'http://localhost:9010/products/products/2026/12/cd068ed7e98e4580adbdee8dee7f36d8-ip16-xanh-mong-ket.png', 'products/2026/12/cd068ed7e98e4580adbdee8dee7f36d8-ip16-xanh-mong-ket.png', 1, 0, UTC_TIMESTAMP(6)),
(4, 'http://localhost:9010/products/products/2026/12/f3381c52586b4eda80ab9dc06345ae5d-ip16-den.png', 'products/2026/12/f3381c52586b4eda80ab9dc06345ae5d-ip16-den.png', 0, 1, UTC_TIMESTAMP(6)),
(4, 'http://localhost:9010/products/products/2026/12/a772be52fb6148dcbd070c26a284d66f-ip16-xanh-luu-ly.png', 'products/2026/12/a772be52fb6148dcbd070c26a284d66f-ip16-xanh-luu-ly.png', 0, 2, UTC_TIMESTAMP(6)),
(5, 'http://localhost:9010/products/products/2026/12/f29e7a0c105b48d8ad400cf769a00c5e-ip15pm-titan-tu-nhien.jpg', 'products/2026/12/f29e7a0c105b48d8ad400cf769a00c5e-ip15pm-titan-tu-nhien.jpg', 1, 0, UTC_TIMESTAMP(6)),
(5, 'http://localhost:9010/products/products/2026/12/0ce70836506d4edca07a5489dad686f7-ip15pm-titan-xanh.jpg', 'products/2026/12/0ce70836506d4edca07a5489dad686f7-ip15pm-titan-xanh.jpg', 0, 1, UTC_TIMESTAMP(6)),
(6, 'http://localhost:9010/products/products/2026/12/8cf40de13a35470c8457de712286c150-s25u-xanh-titan.png', 'products/2026/12/8cf40de13a35470c8457de712286c150-s25u-xanh-titan.png', 1, 0, UTC_TIMESTAMP(6)),
(6, 'http://localhost:9010/products/products/2026/12/f2e0a47fb78b450ab4e837911ed04074-s25u-den-titan.png', 'products/2026/12/f2e0a47fb78b450ab4e837911ed04074-s25u-den-titan.png', 0, 1, UTC_TIMESTAMP(6)),
(6, 'http://localhost:9010/products/products/2026/12/0f61daaddaeb46899a879027c5174abc-s25u-xam-titan.png', 'products/2026/12/0f61daaddaeb46899a879027c5174abc-s25u-xam-titan.png', 0, 2, UTC_TIMESTAMP(6)),
(7, 'http://localhost:9010/products/products/2026/12/287fbd0491e74af68278d016b7559dc8-s25p-xanh-navy.png', 'products/2026/12/287fbd0491e74af68278d016b7559dc8-s25p-xanh-navy.png', 1, 0, UTC_TIMESTAMP(6)),
(7, 'http://localhost:9010/products/products/2026/12/39b4c55d1e3b4a47ba420b8febf3caa6-s25p-bac-bang.png', 'products/2026/12/39b4c55d1e3b4a47ba420b8febf3caa6-s25p-bac-bang.png', 0, 1, UTC_TIMESTAMP(6)),
(8, 'http://localhost:9010/products/products/2026/12/19a04bf181f248879d5119155f24ec57-zfold6-xam-metal.jpg', 'products/2026/12/19a04bf181f248879d5119155f24ec57-zfold6-xam-metal.jpg', 1, 0, UTC_TIMESTAMP(6)),
(8, 'http://localhost:9010/products/products/2026/12/a6f8c7e72f2446e38773143e8ed2315b-zfold6-xanh-navy.jpg', 'products/2026/12/a6f8c7e72f2446e38773143e8ed2315b-zfold6-xanh-navy.jpg', 0, 1, UTC_TIMESTAMP(6)),
(9, 'http://localhost:9010/products/products/2026/12/3030226e6a9b41a88d5aa9f85fe5e4ce-zflip6-xanh-mint.jpg', 'products/2026/12/3030226e6a9b41a88d5aa9f85fe5e4ce-zflip6-xanh-mint.jpg', 1, 0, UTC_TIMESTAMP(6)),
(9, 'http://localhost:9010/products/products/2026/12/773bf48627f6441f96945368b45e1e79-zflip6-xanh-maya.jpg', 'products/2026/12/773bf48627f6441f96945368b45e1e79-zflip6-xanh-maya.jpg', 0, 1, UTC_TIMESTAMP(6)),
(10, 'http://localhost:9010/products/products/2026/12/ac016f1129174ca69ab7f13c186f1f98-a55-xanh-den.png', 'products/2026/12/ac016f1129174ca69ab7f13c186f1f98-a55-xanh-den.png', 1, 0, UTC_TIMESTAMP(6)),
(10, 'http://localhost:9010/products/products/2026/12/706051b61200420f9eaee47f3efb67d9-a55-xanh-bang.png', 'products/2026/12/706051b61200420f9eaee47f3efb67d9-a55-xanh-bang.png', 0, 1, UTC_TIMESTAMP(6)),
(10, 'http://localhost:9010/products/products/2026/12/1b3592e1a490491687fe8a7afd6337b8-a55-tim-lilac.png', 'products/2026/12/1b3592e1a490491687fe8a7afd6337b8-a55-tim-lilac.png', 0, 2, UTC_TIMESTAMP(6)),
(11, 'http://localhost:9010/products/products/2026/12/f74de47c64f349cba92c4f7e5d9bc286-xm15u-den-da.png', 'products/2026/12/f74de47c64f349cba92c4f7e5d9bc286-xm15u-den-da.png', 1, 0, UTC_TIMESTAMP(6)),
(11, 'http://localhost:9010/products/products/2026/12/2d4274239b3f4dcf9a7ffae0637ba7fd-xm15u-bac-chrome.png', 'products/2026/12/2d4274239b3f4dcf9a7ffae0637ba7fd-xm15u-bac-chrome.png', 0, 1, UTC_TIMESTAMP(6)),
(12, 'http://localhost:9010/products/products/2026/12/99380dcea9db46c394abf67b27d34eae-xm14tp-xam-titan.png', 'products/2026/12/99380dcea9db46c394abf67b27d34eae-xm14tp-xam-titan.png', 1, 0, UTC_TIMESTAMP(6)),
(12, 'http://localhost:9010/products/products/2026/12/3ba37d782f0347c2bec5fbf177885252-xm14tp-den-titan.png', 'products/2026/12/3ba37d782f0347c2bec5fbf177885252-xm14tp-den-titan.png', 0, 1, UTC_TIMESTAMP(6)),
(13, 'http://localhost:9010/products/products/2026/12/0a4709eacb8d4dc9a24169cac3b33ae8-rn14p-den-bong-dem.jpg', 'products/2026/12/0a4709eacb8d4dc9a24169cac3b33ae8-rn14p-den-bong-dem.jpg', 1, 0, UTC_TIMESTAMP(6)),
(13, 'http://localhost:9010/products/products/2026/12/fb77408e93f646b8b1cee3d149a24a23-rn14p-tim-oai-huong.jpg', 'products/2026/12/fb77408e93f646b8b1cee3d149a24a23-rn14p-tim-oai-huong.jpg', 0, 1, UTC_TIMESTAMP(6)),
(13, 'http://localhost:9010/products/products/2026/12/607091598d874b85a913025c72a51445-rn14p-xanh-san-ho.jpg', 'products/2026/12/607091598d874b85a913025c72a51445-rn14p-xanh-san-ho.jpg', 0, 2, UTC_TIMESTAMP(6)),
(14, 'http://localhost:9010/products/products/2026/12/be6ad0b00354436d9f87067402e14a02-opfx8p-trang-ngoc-trai.png', 'products/2026/12/be6ad0b00354436d9f87067402e14a02-opfx8p-trang-ngoc-trai.png', 1, 0, UTC_TIMESTAMP(6)),
(14, 'http://localhost:9010/products/products/2026/12/d5b23bd5b0bc40af8b37a348c0313928-opfx8p-den-vu-tru.png', 'products/2026/12/d5b23bd5b0bc40af8b37a348c0313928-opfx8p-den-vu-tru.png', 0, 1, UTC_TIMESTAMP(6)),
(15, 'http://localhost:9010/products/products/2026/12/b5f3679f61d44246b0e093d2d7c2ca72-rog9p-den-phantom.png', 'products/2026/12/b5f3679f61d44246b0e093d2d7c2ca72-rog9p-den-phantom.png', 1, 0, UTC_TIMESTAMP(6));

UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/a1874943cfb1442aa77702af5122482e-ip16pm-titan-sa-mac.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 1;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/2907aa22246d48e39419dd024d9bb2e5-ip16pm-titan-tu-nhien.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 2;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/8e7da36aa23243cc8a811d871c690ea5-ip16pm-titan-den.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 3;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/f4e6331d7c20441197985d528955c826-ip16p-titan-tu-nhien.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 4;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/f817f866ded04675b72a1f06d535f378-ip16p-titan-sa-mac.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 5;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/4284ebdb0ae54e30bc7b9fd809df9032-ip16p-titan-trang.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 6;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/b8cfe05fd0b4446a9aa10c90383cf1e2-ip16pl-xanh-luu-ly.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 7;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/37fcb5faeaae4390a5515ba9d84e5e97-ip16pl-hong.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 8;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/cd068ed7e98e4580adbdee8dee7f36d8-ip16-xanh-mong-ket.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 9;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/f3381c52586b4eda80ab9dc06345ae5d-ip16-den.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 10;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/a772be52fb6148dcbd070c26a284d66f-ip16-xanh-luu-ly.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 11;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/f29e7a0c105b48d8ad400cf769a00c5e-ip15pm-titan-tu-nhien.jpg', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 12;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/0ce70836506d4edca07a5489dad686f7-ip15pm-titan-xanh.jpg', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 13;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/8cf40de13a35470c8457de712286c150-s25u-xanh-titan.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 14;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/f2e0a47fb78b450ab4e837911ed04074-s25u-den-titan.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 15;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/0f61daaddaeb46899a879027c5174abc-s25u-xam-titan.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 16;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/287fbd0491e74af68278d016b7559dc8-s25p-xanh-navy.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 17;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/39b4c55d1e3b4a47ba420b8febf3caa6-s25p-bac-bang.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 18;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/19a04bf181f248879d5119155f24ec57-zfold6-xam-metal.jpg', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 19;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/a6f8c7e72f2446e38773143e8ed2315b-zfold6-xanh-navy.jpg', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 20;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/3030226e6a9b41a88d5aa9f85fe5e4ce-zflip6-xanh-mint.jpg', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 21;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/773bf48627f6441f96945368b45e1e79-zflip6-xanh-maya.jpg', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 22;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/ac016f1129174ca69ab7f13c186f1f98-a55-xanh-den.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 23;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/706051b61200420f9eaee47f3efb67d9-a55-xanh-bang.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 24;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/1b3592e1a490491687fe8a7afd6337b8-a55-tim-lilac.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 25;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/f74de47c64f349cba92c4f7e5d9bc286-xm15u-den-da.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 26;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/2d4274239b3f4dcf9a7ffae0637ba7fd-xm15u-bac-chrome.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 27;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/99380dcea9db46c394abf67b27d34eae-xm14tp-xam-titan.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 28;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/3ba37d782f0347c2bec5fbf177885252-xm14tp-den-titan.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 29;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/0a4709eacb8d4dc9a24169cac3b33ae8-rn14p-den-bong-dem.jpg', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 30;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/fb77408e93f646b8b1cee3d149a24a23-rn14p-tim-oai-huong.jpg', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 31;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/607091598d874b85a913025c72a51445-rn14p-xanh-san-ho.jpg', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 32;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/be6ad0b00354436d9f87067402e14a02-opfx8p-trang-ngoc-trai.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 33;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/d5b23bd5b0bc40af8b37a348c0313928-opfx8p-den-vu-tru.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 34;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/b5f3679f61d44246b0e093d2d7c2ca72-rog9p-den-phantom.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 35;
UPDATE product_variants SET image_url = 'http://localhost:9010/products/products/2026/12/b5f3679f61d44246b0e093d2d7c2ca72-rog9p-den-phantom.png', updated_at = UTC_TIMESTAMP(6) WHERE variant_id = 36;

COMMIT;
