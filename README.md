# FreezieMart — 25 Fitur

## Persyaratan
- PHP 8.1+
- MariaDB 10.4+ (atau MySQL 8+)
- Apache (XAMPP/LAMP)
- Database `freeziemart` dari hasil normalisasi yang sudah diimpor

## Instalasi
1. Backup database terlebih dahulu.
2. Buka phpMyAdmin dan pilih database `freeziemart`.
3. Import `FreezieMart_25_Fitur.sql`. Jika terjadi error karena versi server tidak mendukung `CREATE OR REPLACE VIEW` atau window function, gunakan MariaDB 10.4+.
4. Salin folder ini ke `htdocs/FreezieMart_25_Fitur`.
5. Sesuaikan kredensial di `config/database.php`.
6. Pastikan kolom Password_Admin dan Password_Pegawai berisi hash yang dibuat oleh `password_hash()`.
7. Buka `http://localhost/FreezieMart_25_Fitur/login.php`.

## Catatan penting
- Skrip SQL tidak menghapus tabel utama, tetapi membuat tabel pendukung Sesi_Pengguna dan Log_Aktivitas.
- Nama tabel/kolom mengacu pada `FreezieMart_database(2).sql` yang diberikan.
- Fitur POS masih berupa modul operasional dasar/petunjuk integrasi; form checkout penuh perlu dikunci dengan kebijakan stok, nomor ID, dan aturan pembayaran yang disepakati.
- Fitur pembelian memperbarui stok gudang saat Status_Penerimaan berubah menjadi DITERIMA.
- RBAC aplikasi ada di `config/app.php`; role database di fitur 25 adalah lapisan terpisah. Buat akun MariaDB dan tetapkan role secara manual sesuai kebijakan hosting.
- Jangan menaruh kredensial produksi di repository publik. Gunakan environment variables pada hosting.
