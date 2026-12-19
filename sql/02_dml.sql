-- =====================================================================
-- MINI PROJECT FULL-STACK WEB DEVELOPMENT: SQL DATABASE
-- Nama       : Ilham Dwi Putranto
-- Kelas      : FWD 13
-- Case Study : Marketplace Digital Product
-- DBMS       : MySQL / DBeaver
-- =====================================================================
-- B. Data Manipulation Language (DML) / : INSERT DATA DUMMY (10–15)
-- =====================================================================

-- Memastikan target database
USE mp42_marketplace_digital_db;

-- 12 Users (id 1-4 seller, id 5-10 buyer, id 11 admin, id 12 buyer tanpa transaksi)
INSERT INTO users (name, email, password_hash, role, phone, address) VALUES
('Raka Pratama', 'raka.pratama@mail.com', '$2y$10$hashRaka001', 'seller', '081234567801', 'Yogyakarta'),
('Nadia Kusuma', 'nadia.kusuma@mail.com', '$2y$10$hashNadia002', 'seller', '081234567802', 'Bandung'),
('Dimas Setiawan', 'dimas.setiawan@mail.com', '$2y$10$hashDimas003', 'seller', '081234567803', 'Jakarta Selatan'),
('Siti Rahmawati', 'siti.rahma@mail.com', '$2y$10$hashSiti004', 'seller', '081234567804', 'Surabaya'),
('Budi Santoso', 'budi.santoso@mail.com', '$2y$10$hashBudi005', 'buyer', '081234567805', 'Semarang'),
('Citra Lestari', 'citra.lestari@mail.com', '$2y$10$hashCitra006', 'buyer', '081234567806', 'Sleman'),
('Andi Wijaya', 'andi.wijaya@mail.com', '$2y$10$hashAndi007', 'buyer', '081234567807', 'Malang'),
('Dewi Anggraini', 'dewi.anggraini@mail.com', '$2y$10$hashDewi008', 'buyer', '081234567808', 'Bekasi'),
('Fajar Nugroho', 'fajar.nugroho@mail.com', '$2y$10$hashFajar009', 'buyer', '081234567809', 'Solo'),
('Gita Permata', 'gita.permata@mail.com', '$2y$10$hashGita010', 'buyer', '081234567810', 'Depok'),
('Admin Utama', 'admin@marketdigital.com', '$2y$10$hashAdmin011', 'admin', '081234567811', 'Jakarta Pusat'),
('Hendra Saputra', 'hendra.saputra@mail.com', '$2y$10$hashHendra012', 'buyer', '081234567812', 'Kebumen');

-- 10 Product Categories (id 9 & 10 sengaja kosong / belum punya produk)
INSERT INTO product_categories (name, description) VALUES
('E-Book & Panduan', 'Buku digital, modul belajar, dan panduan praktis.'),
('Template UI/UX', 'Kit desain Figma, Adobe XD, dan komponen web.'),
('Source Code & Script', 'Boilerplate aplikasi web, mobile, dan API.'),
('Preset Foto & LUT', 'Preset Lightroom dan color grading video.'),
('Font & Tipografi', 'Koleksi font komersial untuk desain grafis.'),
('Audio & SFX', 'Efek suara, musik bebas royalti, dan jingle.'),
('Template Presentasi', 'Slide deck PowerPoint, Keynote, dan Google Slides.'),
('Ilustrasi & Ikon', 'Aset vektor SVG, PNG, dan ikon 3D.'),
('Plugin & Add-on', 'Ekstensi browser dan plugin editor (belum ada produk).'),
('Printable & Planner', 'Template jurnal, kalender, dan planner cetak (belum ada produk).');

-- 15 Products
-- Catatan:
-- - Kategori 2 (Template UI/UX) punya 4 produk (> 3)
-- - Kategori 3 (Source Code & Script) punya 4 produk (> 3)
-- - Ada produk dengan stock = 0 dan harga > 500.000
INSERT INTO products (category_id, seller_id, name, description, price, stock, image_url) VALUES
(1, 1, 'E-Book Kuasai SQL Dasar Sampai Mahir', 'Panduan lengkap MySQL dari ERD hingga optimasi query.', 75000.00, 100, 'https://img.example.com/sql-ebook.png'),
(1, 2, 'Panduan Freelance Web Developer 2026', 'Tips mencari klien dan menentukan tarif proyek.', 120000.00, 50, 'https://img.example.com/freelance-ebook.png'),
(2, 2, 'SaaS Dashboard Figma UI Kit', 'Lebih dari 80 komponen dashboard modern.', 185000.00, 40, 'https://img.example.com/saas-ui.png'),
(2, 2, 'E-Commerce Mobile App UI Kit', 'Desain aplikasi belanja lengkap iOS & Android.', 250000.00, 0, 'https://img.example.com/ecom-ui.png'),
(2, 4, 'Landing Page Startup Template', '15 varian hero section dan pricing table.', 95000.00, 60, 'https://img.example.com/landing-ui.png'),
(2, 4, 'Design System Enterprise Pro', 'Token warna, tipografi, dan komponen skala besar.', 550000.00, 15, 'https://img.example.com/ds-pro.png'),
(3, 1, 'Boilerplate Next.js + Express Auth', 'Starter kit full-stack lengkap dengan JWT.', 320000.00, 25, 'https://img.example.com/nextjs-kit.png'),
(3, 3, 'REST API Marketplace Node.js', 'Source code backend marketplace siap pakai.', 650000.00, 10, 'https://img.example.com/api-market.png'),
(3, 3, 'POS Kasir Web App React + MySQL', 'Aplikasi kasir ringan untuk UMKM.', 750000.00, 5, 'https://img.example.com/pos-app.png'),
(3, 1, 'Script Otomasi Backup MySQL', 'CLI tool untuk backup database terjadwal.', 150000.00, 0, 'https://img.example.com/backup-script.png'),
(4, 4, 'Cinematic Moody Lightroom Preset', '20 preset untuk foto street dan portrait.', 65000.00, 200, 'https://img.example.com/preset-moody.png'),
(5, 2, 'Nusantara Sans Font Family', '6 weight font modern untuk branding.', 175000.00, 80, 'https://img.example.com/font-sans.png'),
(6, 3, 'Ambient Lo-Fi Music Pack', '10 track musik santai bebas royalti.', 45000.00, 120, 'https://img.example.com/lofi-pack.png'),
(7, 4, 'Pitch Deck Investor 50 Slides', 'Template presentasi siap pakai untuk startup.', 110000.00, 90, 'https://img.example.com/pitch-deck.png'),
(8, 2, '3D Fintech Icon Pack (100 Icons)', 'Ikon 3D resolusi tinggi format PNG & Blender.', 520000.00, 30, 'https://img.example.com/3d-icons.png');

-- 12 Transactions
-- Catatan: Buyer id 10 (Gita Permata) & id 12 (Hendra Saputra) sengaja belum pernah transaksi
INSERT INTO transactions (buyer_id, product_id, quantity, unit_price, total_price, status, transaction_date) VALUES
(5, 1, 1, 75000.00, 75000.00, 'completed', '2026-11-01 10:15:00'),
(5, 3, 1, 185000.00, 185000.00, 'completed', '2026-11-03 14:20:00'),
(6, 2, 1, 120000.00, 120000.00, 'paid', '2026-11-05 09:00:00'),
(6, 11, 2, 65000.00, 130000.00, 'completed', '2026-11-07 16:45:00'),
(7, 7, 1, 320000.00, 320000.00, 'completed', '2026-11-10 11:30:00'),
(7, 8, 1, 650000.00, 650000.00, 'paid', '2026-11-12 13:10:00'),
(8, 5, 1, 95000.00, 95000.00, 'pending', '2026-11-14 08:50:00'),
(8, 12, 1, 175000.00, 175000.00, 'completed', '2026-11-15 19:25:00'),
(9, 9, 1, 750000.00, 750000.00, 'completed', '2026-11-18 15:00:00'),
(9, 13, 2, 45000.00, 90000.00, 'cancelled', '2026-11-19 20:10:00'),
(5, 14, 1, 110000.00, 110000.00, 'completed', '2026-11-22 12:05:00'),
(7, 15, 1, 520000.00, 520000.00, 'shipped', '2026-11-25 17:40:00');

-- Memastikan seed
SELECT *
FROM products;

SELECT *
FROM product_categories;

SELECT *
FROM users;

SELECT *
FROM transactions;