-- FreshMart MySQL 8.0 Database Schema
-- Note: Django migrations automatically create and manage these exact tables.
-- Use this script to initialize the database and user on MySQL 8.0+.

CREATE DATABASE IF NOT EXISTS freshmart_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- Create dedicated least-privilege application user (adjust password before production)
CREATE USER IF NOT EXISTS 'freshmart_user'@'localhost' IDENTIFIED BY 'StrongPassword123!';
CREATE USER IF NOT EXISTS 'freshmart_user'@'127.0.0.1' IDENTIFIED BY 'StrongPassword123!';
GRANT ALL PRIVILEGES ON freshmart_db.* TO 'freshmart_user'@'localhost';
GRANT ALL PRIVILEGES ON freshmart_db.* TO 'freshmart_user'@'127.0.0.1';
FLUSH PRIVILEGES;

USE freshmart_db;

-- Reference DDL for all 14 FreshMart domain tables:
-- 1. users
-- 2. customer_profiles (FK -> users.id)
-- 3. addresses (FK -> users.id)
-- 4. categories
-- 5. products (FK -> categories.id)
-- 6. product_images (FK -> products.id)
-- 7. reviews (FK -> products.id, users.id; UNIQUE(product_id, user_id))
-- 8. coupons
-- 9. delivery_settings
-- 10. cart (FK -> users.id, coupons.id)
-- 11. cart_items (FK -> cart.id, products.id; UNIQUE(cart_id, product_id, unit))
-- 12. orders (FK -> users.id)
-- 13. order_items (FK -> orders.id, products.id)
-- 14. payments (UNIQUE FK -> orders.id)
