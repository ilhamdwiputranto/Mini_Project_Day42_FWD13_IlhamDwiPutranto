# Mini Project Full-Stack Web Development: SQL Database

## Case Study: Marketplace Digital Product

**Nama:** Ilham Dwi Putranto  
**Kelas:** FWD 13  
**DBMS:** MySQL (DBeaver)  
**Database Name:** `mp42_marketplace_digital_db`  
**Tools:** MySQL Server, DBeaver, Draw.io

---

## 1. Struktur Repositori

```text
mini-project-sql-marketplace/
├── erd/
│   ├── erd_marketplace.drawio
│   └── erd_marketplace.png
├── sql/
│   ├── 01_ddl.sql
│   ├── 02_dml.sql
│   ├── 03_queries.sql
│   └── 04_optimization.sql
├── screenshots/
│   ├── 01_ddl.sql.png
│   ├── 02_dml.sql.png
│   ├── 02_dml.sql-users.png
│   ├── 02_dml.sql-product_categories.png
│   ├── 02_dml.sql-products.png
│   ├── 02_dml.sql-transactions.png
│   ├── 4_1_all_products.png
│   ├── 4_2_product_name_price.png
│   ├── 4_3_price_between_50k_200k.png
│   ├── 4_4_stock_0_or_price_above_500k.png
│   ├── 4_5_top_5_highest_price.png
│   ├── 4_6_like_template_kit.png
│   ├── 5_1_total_users.png
│   ├── 5_2_total_available_products.png
│   ├── 5_3_products_per_category.png
│   ├── 5_4_avg_price_per_category.png
│   ├── 5_5_category_more_than_3_products.png
│   ├── 5_6_case_when_price_stock_tier.png
│   ├── 6_1_inner_join_products_category.png
│   ├── 6_2_left_join_all_categories.png
│   ├── 6_3_left_join_all_users_transactions.png
│   ├── 6_4_inner_join_transactions_buyer.png
│   ├── 6_5_inner_join_products_seller.png
│   ├── 7_1_indexes.png
│   ├── 7_2_explain_products_price.png
│   └── 7_2_explain_transactions_users.png
└── README.md
```

---

## 2. Entity Relationship Diagram (ERD)

![ERD Marketplace Digital Product](./erd/erd_marketplace.png)

> File mentah Draw.io tersedia di [`./erd/erd_marketplace.drawio`](./erd/erd_marketplace.drawio).

### Primary Key (PK) & Foreign Key (FK)

| Tabel                    | Primary Key (PK)            | Foreign Key (FK)                                                      | Constraint Utama                                                         |
| :----------------------- | :-------------------------- | :-------------------------------------------------------------------- | :----------------------------------------------------------------------- |
| **`users`**              | `id` (`INT AUTO_INCREMENT`) | —                                                                     | `email` (`UNIQUE NOT NULL`), `role` (`ENUM`), timestamps                 |
| **`product_categories`** | `id` (`INT AUTO_INCREMENT`) | —                                                                     | `name` (`UNIQUE NOT NULL`)                                               |
| **`products`**           | `id` (`INT AUTO_INCREMENT`) | `category_id` → `product_categories(id)`<br>`seller_id` → `users(id)` | `price >= 0`, `stock >= 0`, timestamps                                   |
| **`transactions`**       | `id` (`INT AUTO_INCREMENT`) | `buyer_id` → `users(id)`<br>`product_id` → `products(id)`             | `quantity > 0`, `unit_price >= 0`, `total_price >= 0`, `status` (`ENUM`) |

### Relationship & Cardinality

Semua relasi menggunakan notasi _Crow's Foot_ (`||` = _exactly one_, `o<` = _zero or many_):

1. **`product_categories` (1) : (N) `products`** (_categorizes_)  
   Satu kategori dapat menaungi nol atau banyak produk, sedangkan satu produk hanya dimiliki oleh tepat satu kategori.
2. **`users` (1) : (N) `products`** (_uploads_)  
   Satu user (seller) dapat meng-upload nol atau banyak produk, sedangkan satu produk di-upload oleh tepat satu user.
3. **`users` (1) : (N) `transactions`** (_buys_)  
   Satu user (buyer) dapat melakukan nol atau banyak transaksi pembelian.
4. **`products` (1) : (N) `transactions`** (_sold in_)  
   Satu produk dapat muncul pada nol atau banyak transaksi.

---

## 3. DDL & DML

Urutan eksekusi file SQL:

1. [`sql/01_ddl.sql`](./sql/01_ddl.sql) — Pembuatan database `mp42_marketplace_digital_db` dan 4 tabel lengkap dengan PK, FK, `NOT NULL`, `UNIQUE`, `CHECK`, `ENUM`, dan timestamp.
2. [`sql/02_dml.sql`](./sql/02_dml.sql) — Pengisian data dummy:
   - `users`: **12 record** (termasuk 2 buyer tanpa transaksi untuk uji `LEFT JOIN`)
   - `product_categories`: **10 record** (termasuk 2 kategori kosong untuk uji `LEFT JOIN`)
   - `products`: **15 record** (mencakup variasi harga 45.000–750.000, stok 0, dan kategori dengan > 3 produk)
   - `transactions`: **12 record**

### Bukti Eksekusi DDL & DML

- **Struktur Database & Tabel (`01_ddl.sql`):**  
  ![Struktur Database](./screenshots/01_ddl.sql.png)
- **Data Dummy `users`:**  
  ![DML Users](./screenshots/02_dml.sql-users.png)
- **Data Dummy `product_categories`:**  
  ![DML Product Categories](./screenshots/02_dml.sql-product_categories.png)
- **Data Dummy `products`:**  
  ![DML Products](./screenshots/02_dml.sql-products.png)
- **Data Dummy `transactions`:**  
  ![DML Transactions](./screenshots/02_dml.sql-transactions.png)

---

## 4. Hasil Query SQL (`sql/03_queries.sql`)

### A. SQL Fundamentals

1. **Tampilkan seluruh produk dari tabel**  
   ![4.1 All Products](./screenshots/4_1_all_products.png)
2. **Tampilkan nama dan harga produk saja**  
   ![4.2 Product Name Price](./screenshots/4_2_product_name_price.png)
3. **Tampilkan produk dengan harga antara 50.000 sampai 200.000**  
   ![4.3 Price Between 50k 200k](./screenshots/4_3_price_between_50k_200k.png)
4. **Tampilkan produk yang memiliki stok 0 ATAU harga di atas 500.000**  
   ![4.4 Stock 0 or Price Above 500k](./screenshots/4_4_stock_0_or_price_above_500k.png)
5. **Tampilkan 5 produk dengan harga tertinggi**  
   ![4.5 Top 5 Highest Price](./screenshots/4_5_top_5_highest_price.png)
6. **Bonus `LIKE` — Cari produk dengan kata kunci `'Template'` atau `'Kit'`**  
   ![4.6 LIKE Template Kit](./screenshots/4_6_like_template_kit.png)

### B. Aggregate & Conditional Logic

1. **Hitung total user yang terdaftar**  
   ![5.1 Total Users](./screenshots/5_1_total_users.png)
2. **Hitung total produk yang tersedia (`stock > 0`)**  
   ![5.2 Total Available Products](./screenshots/5_2_total_available_products.png)
3. **Hitung jumlah produk per kategori**  
   ![5.3 Products per Category](./screenshots/5_3_products_per_category.png)
4. **Hitung rata-rata harga produk per kategori**  
   ![5.4 Avg Price per Category](./screenshots/5_4_avg_price_per_category.png)
5. **Tampilkan kategori yang memiliki lebih dari 3 produk**  
   ![5.5 Category More Than 3 Products](./screenshots/5_5_category_more_than_3_products.png)
6. **Bonus `CASE WHEN` — Klasifikasi tier harga & status stok produk**  
   ![5.6 CASE WHEN Price Stock Tier](./screenshots/5_6_case_when_price_stock_tier.png)

### C. Join Statements

1. **Daftar produk beserta nama kategorinya (`INNER JOIN`)**  
   ![6.1 INNER JOIN Products Category](./screenshots/6_1_inner_join_products_category.png)
2. **Semua kategori meskipun belum memiliki produk (`LEFT JOIN`)**  
   ![6.2 LEFT JOIN All Categories](./screenshots/6_2_left_join_all_categories.png)
3. **Semua user meskipun belum pernah membeli produk (`LEFT JOIN`)**  
   ![6.3 LEFT JOIN All Users Transactions](./screenshots/6_3_left_join_all_users_transactions.png)
4. **Daftar transaksi beserta nama buyer (`INNER JOIN`)**  
   ![6.4 INNER JOIN Transactions Buyer](./screenshots/6_4_inner_join_transactions_buyer.png)
5. **Daftar produk beserta nama user/seller yang meng-upload (`INNER JOIN`)**  
   ![6.5 INNER JOIN Products Seller](./screenshots/6_5_inner_join_products_seller.png)

---

## 5. Optimization: Indexing & `EXPLAIN` (`sql/04_optimization.sql`)

Indeks tambahan dibuat untuk mempercepat query pencarian, filter, dan pengurutan:

- `idx_products_price_stock` pada `products (price, stock)`
- `idx_transactions_date_status` pada `transactions (transaction_date, status)`

### Daftar Indexes di DBeaver

![7.1 Indexes](./screenshots/7_1_indexes.png)

### Hasil `EXPLAIN`

1. **Filter harga produk (`WHERE price BETWEEN 50000 AND 200000`)**  
   ![7.2 EXPLAIN Products Price](./screenshots/7_2_explain_products_price.png)
   - **`possible_keys`:** `idx_products_price_stock` — MySQL mengenali dan mempertimbangkan indeks yang telah dibuat.
   - **`type = ALL`, `rows = 15`:** Karena jumlah data masih kecil (15 baris), _optimizer_ MySQL tetap memilih _full table scan_ agar lebih ringan di memori. Pada dataset besar (ribuan hingga jutaan baris), MySQL akan beralih menggunakan indeks (`type = range`).

2. **Join transaksi dan user (`WHERE t.status = 'completed' ORDER BY t.transaction_date DESC`)**  
   ![7.2 EXPLAIN Transactions Users](./screenshots/7_2_explain_transactions_users.png)
   - **Tabel `transactions` (`t`):** `type = ALL`, `rows = 12` — membaca 12 baris transaksi terlebih dahulu karena dataset masih kecil.
   - **Tabel `users` (`u`):** `type = eq_ref`, `key = PRIMARY`, `rows = 1` — pencocokan `t.buyer_id = u.id` berjalan sangat efisien karena langsung menunjuk tepat 1 baris unik melalui Primary Key.
