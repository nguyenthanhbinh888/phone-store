-- PhoneStore | Chỉ nạp dữ liệu mẫu nếu cả 9 bảng đều trống.
-- Tài khoản thử nghiệm: admin / admin123 và user / user123.
SET NAMES utf8mb4;
USE phone_store_db;

START TRANSACTION;
SET @load_demo =
  NOT EXISTS (SELECT 1 FROM users)
  AND NOT EXISTS (SELECT 1 FROM brands)
  AND NOT EXISTS (SELECT 1 FROM categories)
  AND NOT EXISTS (SELECT 1 FROM products)
  AND NOT EXISTS (SELECT 1 FROM product_variants)
  AND NOT EXISTS (SELECT 1 FROM product_images)
  AND NOT EXISTS (SELECT 1 FROM reviews)
  AND NOT EXISTS (SELECT 1 FROM orders)
  AND NOT EXISTS (SELECT 1 FROM order_items);

-- users
INSERT INTO `users` (`id`, `is_active`, `address`, `created_at`, `email`, `full_name`, `password`, `phone_number`, `role`, `updated_at`, `username`)
SELECT 1,0x01,'Hà Nội, Việt Nam',NOW(6),'admin@phonestore.vn','Quản trị viên PhoneStore','$2a$10$fNeQoPW/S0jHdg32w67G5OCf7j8Owr06pB7KpZRgT8Mm2qngX9YIe','0900000001','ROLE_ADMIN',NOW(6),'admin'
WHERE @load_demo;
INSERT INTO `users` (`id`, `is_active`, `address`, `created_at`, `email`, `full_name`, `password`, `phone_number`, `role`, `updated_at`, `username`)
SELECT 2,0x01,'TP. Hồ Chí Minh, Việt Nam',NOW(6),'user@phonestore.vn','Nguyễn Văn A (Khách hàng)','$2a$10$6CWHgaNNjU1lIfjA7ViBmOQwcnB2ebMhwdAstlHLRdXnfMs6cGwwS','0900000002','ROLE_USER',NOW(6),'user'
WHERE @load_demo;

-- brands
INSERT INTO `brands` (`id`, `created_at`, `description`, `logo_url`, `name`, `slug`)
SELECT 1,NOW(6),'Hãng công nghệ hàng đầu thế giới với hệ sinh thái iPhone, iPad, Mac.','https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg','Apple','apple'
WHERE @load_demo;
INSERT INTO `brands` (`id`, `created_at`, `description`, `logo_url`, `name`, `slug`)
SELECT 2,NOW(6),'Tập đoàn điện tử hàng đầu Hàn Quốc, nổi tiếng với dòng flagship Galaxy.','https://upload.wikimedia.org/wikipedia/commons/2/24/Samsung_Logo.svg','Samsung','samsung'
WHERE @load_demo;
INSERT INTO `brands` (`id`, `created_at`, `description`, `logo_url`, `name`, `slug`)
SELECT 3,NOW(6),'Đột phá công nghệ với hiệu năng mạnh mẽ và camera Leica đỉnh cao.','https://upload.wikimedia.org/wikipedia/commons/a/ae/Xiaomi_logo_%282021-%29.svg','Xiaomi','xiaomi'
WHERE @load_demo;
INSERT INTO `brands` (`id`, `created_at`, `description`, `logo_url`, `name`, `slug`)
SELECT 4,NOW(6),'Thương hiệu smartphone tập trung vào camera chân dung và sạc nhanh SuperVOOC.','https://upload.wikimedia.org/wikipedia/commons/b/b8/OPPO_Logo.svg','OPPO','oppo'
WHERE @load_demo;

-- categories
INSERT INTO `categories` (`id`, `created_at`, `description`, `name`, `slug`)
SELECT 1,NOW(6),'Những mẫu điện thoại đỉnh cao nhất với công nghệ tiên phong và vật liệu sang trọng.','Flagship Cao Cấp','flagship'
WHERE @load_demo;
INSERT INTO `categories` (`id`, `created_at`, `description`, `name`, `slug`)
SELECT 2,NOW(6),'Cân bằng hoàn hảo giữa hiệu năng, thời lượng pin và mức giá hợp lý.','Tầm Trung Nổi Bật','tam-trung'
WHERE @load_demo;
INSERT INTO `categories` (`id`, `created_at`, `description`, `name`, `slug`)
SELECT 3,NOW(6),'Điện thoại thông minh giá tốt, đáp ứng mượt mà mọi nhu cầu liên lạc và giải trí cơ bản.','Phổ Thông Giá Rẻ','pho-thong'
WHERE @load_demo;

-- products
INSERT INTO `products` (`id`, `battery`, `camera`, `chipset`, `created_at`, `description`, `is_active`, `is_featured`, `name`, `os`, `screen`, `slug`, `thumbnail_url`, `updated_at`, `brand_id`, `category_id`)
SELECT 1,'4685 mAh, Sạc nhanh 45W, MagSafe','Chính 48MP Fusion, Siêu rộng 48MP, Tele 12MP zoom 5x','Apple A18 Pro (3nm)',NOW(6),'iPhone 16 Pro Max với thiết kế titan bền nhẹ tuyệt mỹ, màn hình lớn nhất từng có 6.9 inch, nút Điều Khiển Camera hoàn toàn mới và chip A18 Pro đỉnh cao cho trải nghiệm Apple Intelligence.',0x01,0x01,'iPhone 16 Pro Max','iOS 18','6.9 inch Super Retina XDR OLED, 120Hz ProMotion','iphone-16-pro-max','https://images.unsplash.com/photo-1695048133142-1a20484d2569?auto=format&fit=crop&w=800&q=80',NOW(6),1,1
WHERE @load_demo;
INSERT INTO `products` (`id`, `battery`, `camera`, `chipset`, `created_at`, `description`, `is_active`, `is_featured`, `name`, `os`, `screen`, `slug`, `thumbnail_url`, `updated_at`, `brand_id`, `category_id`)
SELECT 2,'5000 mAh, Sạc siêu nhanh 45W','Chính 200MP, Tele 50MP 5x, Tele 10MP 3x, Siêu rộng 12MP','Snapdragon 8 Gen 3 for Galaxy (4nm)',NOW(6),'Khám phá quyền năng Galaxy AI trên Galaxy S24 Ultra với khung viền Titan sang trọng, bút S Pen tích hợp, màn hình phẳng chống chói Corning Gorilla Armor và hệ thống camera 200MP siêu zoom.',0x01,0x01,'Samsung Galaxy S24 Ultra','Android 14, One UI 6.1 (Galaxy AI)','6.8 inch Dynamic AMOLED 2X, QHD+, 120Hz, 2600 nits','samsung-galaxy-s24-ultra','https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?auto=format&fit=crop&w=800&q=80',NOW(6),2,1
WHERE @load_demo;
INSERT INTO `products` (`id`, `battery`, `camera`, `chipset`, `created_at`, `description`, `is_active`, `is_featured`, `name`, `os`, `screen`, `slug`, `thumbnail_url`, `updated_at`, `brand_id`, `category_id`)
SELECT 3,'5000 mAh, Sạc HyperCharge 90W có dây, 80W không dây','Hệ 4 camera Leica 50MP, cảm biến chính LYT-900 1-inch','Snapdragon 8 Gen 3 (4nm)',NOW(6),'Kiệt tác nhiếp ảnh di động với cụm 4 ống kính quang học Leica Summilux, cảm biến 1-inch thế hệ mới và thiết kế lưng da thuần chay chuẩn phong cách máy ảnh cổ điển.',0x01,0x01,'Xiaomi 14 Ultra','Xiaomi HyperOS (Android 14)','6.73 inch LTPO AMOLED, WQHD+, 120Hz, Dolby Vision','xiaomi-14-ultra','https://images.unsplash.com/photo-1598327105666-5b89351aff97?auto=format&fit=crop&w=800&q=80',NOW(6),3,1
WHERE @load_demo;
INSERT INTO `products` (`id`, `battery`, `camera`, `chipset`, `created_at`, `description`, `is_active`, `is_featured`, `name`, `os`, `screen`, `slug`, `thumbnail_url`, `updated_at`, `brand_id`, `category_id`)
SELECT 4,'5000 mAh, Sạc nhanh 25W','Chính 50MP OIS, Siêu rộng 12MP, Macro 5MP','Exynos 1480 (4nm) với GPU AMD Xclipse 530',NOW(6),'Galaxy A55 5G nâng tầm với khung kim loại vát phẳng thời thượng, mặt lưng kính Gorilla Glass Victus+ cùng khả năng kháng nước bụi IP67 chuẩn mực.',0x01,0x00,'Samsung Galaxy A55 5G','Android 14, One UI 6.1','6.6 inch Super AMOLED, FHD+, 120Hz, HDR10+','samsung-galaxy-a55-5g','https://images.unsplash.com/photo-1580910051074-3eb694886505?auto=format&fit=crop&w=800&q=80',NOW(6),2,2
WHERE @load_demo;
INSERT INTO `products` (`id`, `battery`, `camera`, `chipset`, `created_at`, `description`, `is_active`, `is_featured`, `name`, `os`, `screen`, `slug`, `thumbnail_url`, `updated_at`, `brand_id`, `category_id`)
SELECT 5,'5000 mAh, Sạc siêu nhanh SuperVOOC 80W','Chính 50MP Sony LYT-600 OIS, Chân dung AI, Siêu rộng 8MP','MediaTek Dimensity 7300-Energy (4nm)',NOW(6),'Chuyên gia chân dung AI với thiết kế dòng chảy bạc tương lai, độ bền chuẩn quân đội và các tính năng AI Studio chỉnh sửa ảnh ma thuật.',0x01,0x00,'OPPO Reno12 5G','ColorOS 14 (Android 14)','6.7 inch AMOLED cong 3D viền siêu mỏng, 120Hz','oppo-reno-12-5g','https://images.unsplash.com/photo-1565849904461-04a58ad377e0?auto=format&fit=crop&w=800&q=80',NOW(6),4,2
WHERE @load_demo;
INSERT INTO `products` (`id`, `battery`, `camera`, `chipset`, `created_at`, `description`, `is_active`, `is_featured`, `name`, `os`, `screen`, `slug`, `thumbnail_url`, `updated_at`, `brand_id`, `category_id`)
SELECT 6,'5100 mAh, Sạc nhanh turbo 67W','Chính 200MP siêu nét OIS, Siêu rộng 8MP, Macro 2MP','Snapdragon 7s Gen 2 (4nm)',NOW(6),'Mẫu điện thoại quốc dân sở hữu camera siêu phân giải 200MP, màn hình AMOLED 1.5K sắc nét hàng đầu phân khúc phổ thông.',0x01,0x00,'Xiaomi Redmi Note 13 Pro 5G','MIUI 14 (nâng cấp HyperOS)','6.67 inch AMOLED 1.5K CrystalRes, 120Hz, 1800 nits','xiaomi-redmi-note-13-pro-5g','https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=800&q=80',NOW(6),3,3
WHERE @load_demo;

-- product_variants
INSERT INTO `product_variants` (`id`, `color`, `color_code`, `image_url`, `original_price`, `price`, `ram`, `sku`, `stock_quantity`, `storage`, `product_id`)
SELECT 1,'Titan Sa Mạc','#c2bcaf','https://images.unsplash.com/photo-1695048133142-1a20484d2569?auto=format&fit=crop&w=800&q=80',36990000.00,34990000.00,'8GB','IP16PM-256-DESERT',49,'256GB',1
WHERE @load_demo;
INSERT INTO `product_variants` (`id`, `color`, `color_code`, `image_url`, `original_price`, `price`, `ram`, `sku`, `stock_quantity`, `storage`, `product_id`)
SELECT 2,'Titan Sa Mạc','#c2bcaf','https://images.unsplash.com/photo-1695048133142-1a20484d2569?auto=format&fit=crop&w=800&q=80',42990000.00,40990000.00,'8GB','IP16PM-512-DESERT',30,'512GB',1
WHERE @load_demo;
INSERT INTO `product_variants` (`id`, `color`, `color_code`, `image_url`, `original_price`, `price`, `ram`, `sku`, `stock_quantity`, `storage`, `product_id`)
SELECT 3,'Titan Đen','#3b3a38','https://images.unsplash.com/photo-1592750475338-74b7b21085ab?auto=format&fit=crop&w=800&q=80',36990000.00,34990000.00,'8GB','IP16PM-256-BLACK',45,'256GB',1
WHERE @load_demo;
INSERT INTO `product_variants` (`id`, `color`, `color_code`, `image_url`, `original_price`, `price`, `ram`, `sku`, `stock_quantity`, `storage`, `product_id`)
SELECT 4,'Xám Titan','#696a6c','https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?auto=format&fit=crop&w=800&q=80',31990000.00,28990000.00,'12GB','S24U-256-GRAY',40,'256GB',2
WHERE @load_demo;
INSERT INTO `product_variants` (`id`, `color`, `color_code`, `image_url`, `original_price`, `price`, `ram`, `sku`, `stock_quantity`, `storage`, `product_id`)
SELECT 5,'Đen Titan','#2a2b2c','https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?auto=format&fit=crop&w=800&q=80',35990000.00,32990000.00,'12GB','S24U-512-BLACK',25,'512GB',2
WHERE @load_demo;
INSERT INTO `product_variants` (`id`, `color`, `color_code`, `image_url`, `original_price`, `price`, `ram`, `sku`, `stock_quantity`, `storage`, `product_id`)
SELECT 6,'Đen Huyền Bí','#1c1c1c','https://images.unsplash.com/photo-1598327105666-5b89351aff97?auto=format&fit=crop&w=800&q=80',29990000.00,26990000.00,'16GB','MI14U-512-BLACK',20,'512GB',3
WHERE @load_demo;
INSERT INTO `product_variants` (`id`, `color`, `color_code`, `image_url`, `original_price`, `price`, `ram`, `sku`, `stock_quantity`, `storage`, `product_id`)
SELECT 7,'Xanh Iceblue','#c0dbeb','https://images.unsplash.com/photo-1580910051074-3eb694886505?auto=format&fit=crop&w=800&q=80',9990000.00,9490000.00,'8GB','A55-128-BLUE',59,'128GB',4
WHERE @load_demo;
INSERT INTO `product_variants` (`id`, `color`, `color_code`, `image_url`, `original_price`, `price`, `ram`, `sku`, `stock_quantity`, `storage`, `product_id`)
SELECT 8,'Xanh Iceblue','#c0dbeb','https://images.unsplash.com/photo-1580910051074-3eb694886505?auto=format&fit=crop&w=800&q=80',11490000.00,10490000.00,'8GB','A55-256-BLUE',40,'256GB',4
WHERE @load_demo;
INSERT INTO `product_variants` (`id`, `color`, `color_code`, `image_url`, `original_price`, `price`, `ram`, `sku`, `stock_quantity`, `storage`, `product_id`)
SELECT 9,'Bạc Vũ Trụ','#dcdde1','https://images.unsplash.com/photo-1565849904461-04a58ad377e0?auto=format&fit=crop&w=800&q=80',12990000.00,11990000.00,'12GB','RENO12-256-SILVER',30,'256GB',5
WHERE @load_demo;
INSERT INTO `product_variants` (`id`, `color`, `color_code`, `image_url`, `original_price`, `price`, `ram`, `sku`, `stock_quantity`, `storage`, `product_id`)
SELECT 10,'Đen Bán Dạ','#212121','https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=800&q=80',8990000.00,8490000.00,'8GB','NOTE13P-256-BLACK',55,'256GB',6
WHERE @load_demo;

-- product_images
INSERT INTO `product_images` (`id`, `display_order`, `image_url`, `is_primary`, `product_id`)
SELECT 1,1,'https://images.unsplash.com/photo-1695048133142-1a20484d2569?auto=format&fit=crop&w=800&q=80',0x01,1
WHERE @load_demo;
INSERT INTO `product_images` (`id`, `display_order`, `image_url`, `is_primary`, `product_id`)
SELECT 2,1,'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?auto=format&fit=crop&w=800&q=80',0x01,2
WHERE @load_demo;
INSERT INTO `product_images` (`id`, `display_order`, `image_url`, `is_primary`, `product_id`)
SELECT 3,1,'https://images.unsplash.com/photo-1598327105666-5b89351aff97?auto=format&fit=crop&w=800&q=80',0x01,3
WHERE @load_demo;
INSERT INTO `product_images` (`id`, `display_order`, `image_url`, `is_primary`, `product_id`)
SELECT 4,1,'https://images.unsplash.com/photo-1580910051074-3eb694886505?auto=format&fit=crop&w=800&q=80',0x01,4
WHERE @load_demo;
INSERT INTO `product_images` (`id`, `display_order`, `image_url`, `is_primary`, `product_id`)
SELECT 5,1,'https://images.unsplash.com/photo-1565849904461-04a58ad377e0?auto=format&fit=crop&w=800&q=80',0x01,5
WHERE @load_demo;
INSERT INTO `product_images` (`id`, `display_order`, `image_url`, `is_primary`, `product_id`)
SELECT 6,1,'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=800&q=80',0x01,6
WHERE @load_demo;

-- reviews
INSERT INTO `reviews` (`id`, `comment`, `created_at`, `rating`, `updated_at`, `product_id`, `user_id`)
SELECT 1,'Máy dùng rất mượt, pin trâu, camera chụp đêm cực kỳ sắc nét. Rất hài lòng!',NOW(6),5,NOW(6),1,2
WHERE @load_demo;
INSERT INTO `reviews` (`id`, `comment`, `created_at`, `rating`, `updated_at`, `product_id`, `user_id`)
SELECT 2,'Sản phẩm chính hãng chất lượng cao, đóng gói rất cẩn thận và giao nhanh.',NOW(6),5,NOW(6),1,1
WHERE @load_demo;
INSERT INTO `reviews` (`id`, `comment`, `created_at`, `rating`, `updated_at`, `product_id`, `user_id`)
SELECT 3,'Màn hình rất đẹp, thiết kế sang trọng cầm đầm tay. Điểm trừ nhẹ là máy hơi ấm khi chơi game nặng liên tục.',NOW(6),4,NOW(6),2,2
WHERE @load_demo;

-- orders
INSERT INTO `orders` (`id`, `created_at`, `customer_email`, `customer_name`, `customer_phone`, `discount_amount`, `final_amount`, `note`, `order_code`, `payment_method`, `payment_status`, `shipping_address`, `shipping_fee`, `status`, `total_amount`, `updated_at`, `user_id`)
SELECT 1,NOW(6),'demo@example.com','Nguyễn Minh Anh','0900000002',0.00,34990000.00,NULL,'ORD-20261215-04A15','COD','PAID','123 Đường Mẫu, Hà Nội',0.00,'COMPLETED',34990000.00,NOW(6),2
WHERE @load_demo;
INSERT INTO `orders` (`id`, `created_at`, `customer_email`, `customer_name`, `customer_phone`, `discount_amount`, `final_amount`, `note`, `order_code`, `payment_method`, `payment_status`, `shipping_address`, `shipping_fee`, `status`, `total_amount`, `updated_at`, `user_id`)
SELECT 2,NOW(6),'demo@example.com','Nguyễn Minh Anh','0900000002',0.00,9490000.00,NULL,'ORD-20261215-E1F00','COD','UNPAID','123 Đường Mẫu, Hà Nội',0.00,'PENDING',9490000.00,NOW(6),2
WHERE @load_demo;

-- order_items
INSERT INTO `order_items` (`id`, `product_name`, `product_thumbnail`, `quantity`, `subtotal`, `unit_price`, `variant_details`, `order_id`, `variant_id`)
SELECT 1,'iPhone 16 Pro Max','https://images.unsplash.com/photo-1695048133142-1a20484d2569?auto=format&fit=crop&w=800&q=80',1,34990000.00,34990000.00,'Màu: Titan Sa Mạc, Bộ nhớ: 256GB, RAM: 8GB',1,1
WHERE @load_demo;
INSERT INTO `order_items` (`id`, `product_name`, `product_thumbnail`, `quantity`, `subtotal`, `unit_price`, `variant_details`, `order_id`, `variant_id`)
SELECT 2,'Samsung Galaxy A55 5G','https://images.unsplash.com/photo-1580910051074-3eb694886505?auto=format&fit=crop&w=800&q=80',1,9490000.00,9490000.00,'Màu: Xanh Iceblue, Bộ nhớ: 128GB, RAM: 8GB',2,7
WHERE @load_demo;

COMMIT;
SELECT IF(@load_demo, 'Đã nạp dữ liệu mẫu', 'Bỏ qua vì đã có dữ liệu') AS ket_qua;
