-- =====================================================================
-- MINI PROJECT FULL-STACK WEB DEVELOPMENT: SQL DATABASE
-- Nama       : Ilham Dwi Putranto
-- Kelas      : FWD 13
-- Case Study : Marketplace Digital Product
-- DBMS       : MySQL / DBeaver
-- =====================================================================
-- D. INDEXING & EXPLAIN 
-- =====================================================================

-- Memastikan target database
USE mp42_marketplace_digital_db;

-- 7.1 Membuat index pada kolom yang sering dipakai di WHERE / ORDER BY / JOIN
CREATE INDEX idx_products_price_stock ON products (price, stock);
CREATE INDEX idx_transactions_date_status ON transactions (transaction_date, status);

-- 7.2 Cek execution plan dengan EXPLAIN
EXPLAIN
SELECT id, name, price, stock
FROM products
WHERE price BETWEEN 50000 AND 200000;

EXPLAIN
SELECT
    t.id AS transaction_id,
    u.name AS buyer_name,
    t.total_price,
    t.status
FROM transactions t
INNER JOIN users u ON t.buyer_id = u.id
WHERE t.status = 'completed'
ORDER BY t.transaction_date DESC;

/*
INTERPRETASI HASIL EXPLAIN:
1. Pada query filter harga produk: jika kolom `type` bernilai `range` dan `key`
   menampilkan `idx_products_price_stock`, artinya MySQL memanfaatkan index untuk
   langsung memindai rentang harga 50.000–200.000 tanpa membaca seluruh baris tabel.
   (Pada dataset kecil ~15 baris, optimizer MySQL kadang tetap memilih `ALL` / full
   table scan karena lebih cepat di memori, namun index akan sangat terasa saat data
   sudah mencapai ribuan hingga jutaan baris.)
   
2. Pada query join `transactions` dan `users`: kolom `key` pada tabel `users`
   menunjukkan `PRIMARY` (`type = eq_ref`), artinya pencocokan `buyer_id = u.id`
   berjalan sangat efisien karena langsung menunjuk 1 baris unik lewat Primary Key.
*/