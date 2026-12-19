-- =====================================================================
-- MINI PROJECT FULL-STACK WEB DEVELOPMENT: SQL DATABASE
-- Nama       : Ilham Dwi Putranto
-- Kelas      : FWD 13
-- Case Study : Marketplace Digital Product
-- DBMS       : MySQL / DBeaver
-- =====================================================================
-- C. QUERIES 
-- (SQL Fundamentals, Aggregate & Conditional Logic, Join Statements)
-- =====================================================================

-- Memastikan target database
USE mp42_marketplace_digital_db;

-- =====================================================================
-- 4. SQL FUNDAMENTALS
-- =====================================================================

-- 4.1 Tampilkan seluruh produk dari tabel
SELECT *
FROM products;

-- 4.2 Tampilkan nama dan harga produk saja
SELECT name, price
FROM products;

-- 4.3 Tampilkan produk dengan harga antara 50.000 sampai 200.000
SELECT id, name, price
FROM products
WHERE price BETWEEN 50000 AND 200000
ORDER BY price ASC;

-- 4.4 Tampilkan produk yang memiliki stok 0 ATAU harga di atas 500.000
SELECT id, name, price, stock
FROM products
WHERE stock = 0 OR price > 500000
ORDER BY price DESC;

-- 4.5 Tampilkan 5 produk dengan harga tertinggi
SELECT id, name, price, stock
FROM products
ORDER BY price DESC
LIMIT 5;

-- LIKE - Cari produk yang mengandung kata 'Template' atau 'Kit'
SELECT id, name, price
FROM products
WHERE name LIKE '%Template%' OR name LIKE '%Kit%';


-- =====================================================================
-- 5. AGGREGATE & CONDITIONAL LOGIC
-- =====================================================================

-- 5.1 Hitung total user yang terdaftar
SELECT COUNT(*) AS total_users
FROM users;

-- 5.2 Hitung total produk yang tersedia (stok > 0)
SELECT COUNT(*) AS total_available_products
FROM products
WHERE stock > 0;

-- 5.3 Hitung jumlah produk per kategori
SELECT
    pc.name AS category_name,
    COUNT(p.id) AS total_products
FROM product_categories pc
LEFT JOIN products p ON pc.id = p.category_id
GROUP BY pc.id, pc.name
ORDER BY total_products DESC;

-- 5.4 Hitung rata-rata harga produk per kategori
SELECT
    pc.name AS category_name,
    ROUND(AVG(p.price), 2) AS avg_price
FROM product_categories pc
INNER JOIN products p ON pc.id = p.category_id
GROUP BY pc.id, pc.name
ORDER BY avg_price DESC;

-- 5.5 Tampilkan kategori yang memiliki lebih dari 3 produk
SELECT
    pc.name AS category_name,
    COUNT(p.id) AS total_products
FROM product_categories pc
INNER JOIN products p ON pc.id = p.category_id
GROUP BY pc.id, pc.name
HAVING COUNT(p.id) > 3;

-- Klasifikasi tier harga & status stok produk
SELECT
    name,
    price,
    stock,
    CASE
        WHEN price < 100000 THEN 'Budget'
        WHEN price BETWEEN 100000 AND 350000 THEN 'Mid-Range'
        ELSE 'Premium'
    END AS price_tier,
    CASE
        WHEN stock = 0 THEN 'Habis'
        WHEN stock <= 15 THEN 'Menipis'
        ELSE 'Tersedia'
    END AS stock_status
FROM products
ORDER BY price DESC;


-- =====================================================================
-- 6. JOIN STATEMENTS
-- =====================================================================

-- 6.1 Tampilkan daftar produk beserta nama kategorinya
SELECT
    p.id,
    p.name AS product_name,
    pc.name AS category_name,
    p.price,
    p.stock
FROM products p
INNER JOIN product_categories pc ON p.category_id = pc.id
ORDER BY p.id ASC;

-- 6.2 Tampilkan semua kategori meskipun belum memiliki produk
SELECT
    pc.id,
    pc.name AS category_name,
    p.name AS product_name
FROM product_categories pc
LEFT JOIN products p ON pc.id = p.category_id
ORDER BY pc.id ASC;

-- 6.3 Tampilkan semua user meskipun belum pernah membeli produk
SELECT
    u.id,
    u.name AS user_name,
    u.role,
    t.id AS transaction_id,
    t.total_price,
    t.status
FROM users u
LEFT JOIN transactions t ON u.id = t.buyer_id
ORDER BY u.id ASC;

-- 6.4 Tampilkan daftar transaksi beserta nama buyer
SELECT
    t.id AS transaction_id,
    u.name AS buyer_name,
    p.name AS product_name,
    t.quantity,
    t.total_price,
    t.status,
    t.transaction_date
FROM transactions t
INNER JOIN users u ON t.buyer_id = u.id
INNER JOIN products p ON t.product_id = p.id
ORDER BY t.transaction_date DESC;

-- 6.5 Tampilkan daftar produk beserta nama user yang mengupload produk tersebut
SELECT
    p.id AS product_id,
    p.name AS product_name,
    u.name AS seller_name,
    u.email AS seller_email,
    p.price
FROM products p
INNER JOIN users u ON p.seller_id = u.id
ORDER BY p.id ASC;

