-- P12 - Penyelesaian atau Pengembalian Objek Transaksi dengan MVC
-- Satu-satunya perubahan basis data yang dibutuhkan P12:
-- nilai 'rusak' pada t_kembali.stts_blk (sebelumnya hanya 'normal' dan 'terlambat').
-- Tidak ada tabel atau kolom baru. Jalankan di phpMyAdmin pada database db_dpwl_diandra.

ALTER TABLE t_kembali
  MODIFY COLUMN stts_blk
  ENUM('normal', 'terlambat', 'rusak')
  COLLATE utf8mb4_unicode_520_ci
  NOT NULL DEFAULT 'normal';
