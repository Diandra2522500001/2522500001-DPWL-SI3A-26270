-- P11 - Pemenuhan atau Penyerahan Objek Transaksi dengan MVC
-- Satu-satunya perubahan basis data yang dibutuhkan P11:
-- nilai 'aktif' pada kolom t_sewa.status_sewa (dipakai SerahTerima_model::prosesSerahTerima()).
-- Tidak ada tabel atau kolom baru. Jalankan di phpMyAdmin pada database db_dpwl_diandra.

ALTER TABLE `t_sewa`
  MODIFY `status_sewa` ENUM('keranjang','diajukan','menunggu konfirmasi','disetujui','ditolak','selesai','lunas','aktif')
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'keranjang';
