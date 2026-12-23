# FreezieMart

**Sistem Informasi Manajemen Penjualan dan Persediaan Produk Frozen Food Berbasis Point of Sale (POS)**

FreezieMart adalah aplikasi berbasis PHP dan MySQL/MariaDB untuk membantu operasional toko frozen food. Aplikasi berfokus pada penjualan langsung di toko (offline retail), pengelolaan produk dan persediaan, pembelian dari pemasok, transaksi POS, pembayaran, serta laporan.

> Repository: https://github.com/tiarasyahla/FreezieMart

---

## Daftar Isi

1. [Fitur Aplikasi](#fitur-aplikasi)
2. [Teknologi](#teknologi)
3. [Struktur Repository](#struktur-repository)
4. [Persyaratan](#persyaratan)
5. [Menyiapkan Proyek di Komputer](#menyiapkan-proyek-di-komputer)
6. [Menyiapkan Database](#menyiapkan-database)
7. [Konfigurasi Koneksi](#konfigurasi-koneksi)
8. [Menjalankan Aplikasi](#menjalankan-aplikasi)
9. [Login dan Hak Akses](#login-dan-hak-akses)
10. [Kolaborasi dengan GitHub](#kolaborasi-dengan-github)
11. [Aturan Kerja Kelompok](#aturan-kerja-kelompok)
12. [Troubleshooting](#troubleshooting)
13. [Hosting](#hosting)
14. [Checklist Anggota Baru](#checklist-anggota-baru)

---

## Fitur Aplikasi

Repository ini berisi implementasi aplikasi FreezieMart dengan modul berikut:

- Login dan logout pengguna.
- Dashboard.
- Pengelolaan pengguna.
- Pengaturan hak akses berdasarkan peran.
- Katalog dan pencarian produk.
- POS/keranjang belanja.
- Proses checkout dan pembayaran.
- Perhitungan total, diskon, dan kembalian.
- Riwayat transaksi dan bukti transaksi.
- Pengelolaan persediaan dan lokasi penyimpanan.
- Informasi pembelian dan pemasok.
- Pemantauan tanggal kedaluwarsa dan stok minimum.
- Laporan penjualan dan keuntungan.
- Analisis produk terlaris, pelanggan, kasir, dan pemasok.
- Pencatatan aktivitas pengguna.

Fitur database tambahan seperti VIEW, FUNCTION, PROCEDURE, TRIGGER, tabel sesi, dan log aktivitas didefinisikan di `FreezieMart_25_Fitur.sql`.

## Teknologi

| Komponen | Teknologi |
|---|---|
| Backend | PHP 8.1+ |
| Database | MariaDB 10.4+ atau MySQL 8+ |
| Koneksi database | PDO (`pdo_mysql`) |
| Frontend | HTML, CSS, JavaScript |
| Web server lokal | Apache |
| Version control | Git dan GitHub |

## Struktur Repository

Struktur file pada repository ini:

```text
FreezieMart/
├── assets/
│   ├── css/
│   │   └── style.css
│   └── js/
│       └── app.js
├── config/
│   ├── app.php
│   └── database.example.php
├── includes/
│   ├── footer.php
│   └── header.php
├── activity.php
├── dashboard.php
├── index.php
├── inventory.php
├── login.php
├── logout.php
├── pos.php
├── process_checkout.php
├── products.php
├── purchases.php
├── receipt.php
├── reports.php
├── transactions.php
├── users.php
├── FreezieMart_25_Fitur.sql
└── README.md
```

**Catatan:** `config/database.php` tidak disimpan di repository. Setiap anggota membuat file tersebut sendiri dari `config/database.example.php`, lalu mengisi kredensial database lokalnya.

---

## Persyaratan

Sebelum menjalankan aplikasi, siapkan:

- PHP 8.1 atau lebih baru.
- Apache.
- MySQL 8+ atau MariaDB 10.4+.
- Ekstensi PHP `pdo_mysql`.
- Git.
- Editor kode, misalnya Visual Studio Code.

Paket yang mudah digunakan:
- Windows: [XAMPP](https://www.apachefriends.org/).
- macOS: [MAMP](https://www.mamp.info/).
- Git: [git-scm.com](https://git-scm.com/).
- Editor: [Visual Studio Code](https://code.visualstudio.com/).

Pastikan ekstensi `pdo_mysql` aktif pada PHP yang digunakan Apache.

---

## Menyiapkan Proyek di Komputer

### 1. Minta akses repository

Ketua repository perlu menambahkan username GitHub anggota melalui:

**Repository → Settings → Collaborators → Add people**

Terima undangan kolaborasi yang dikirim GitHub.

### 2. Clone repository

Buka Terminal, Command Prompt, atau terminal VS Code, lalu jalankan:

```bash
git clone https://github.com/tiarasyahla/FreezieMart.git
cd FreezieMart
```

Jika sudah pernah clone, jangan clone ulang. Masuk ke folder repository dan ambil perubahan terbaru:

```bash
git pull origin main
```

Jika branch utama repository bukan `main`, gunakan nama branch yang benar.

### 3. Letakkan folder di web root

**XAMPP (Windows)**

Letakkan folder repository di:

```text
C:\xampp\htdocs\FreezieMart
```

**MAMP (macOS)**

Letakkan folder repository di document root MAMP, biasanya:

```text
/Applications/MAMP/htdocs/FreezieMart
```

**Linux/Apache**

Contoh lokasi document root:

```text
/var/www/html/FreezieMart
```

---

## Menyiapkan Database

### Penting: database dasar/hasil normalisasi

File `FreezieMart_25_Fitur.sql` **bukan dump lengkap seluruh database dasar**. Di bagian awal skrip tertulis bahwa skrip tersebut dijalankan pada database `freeziemart` yang sudah memiliki 16 tabel hasil normalisasi. Skrip fitur menambahkan objek pendukung seperti VIEW, FUNCTION, PROCEDURE, TRIGGER, tabel sesi, dan role.

Karena itu, sebelum menjalankan `FreezieMart_25_Fitur.sql`, kelompok harus menyediakan dan mengimpor terlebih dahulu file SQL database dasar hasil normalisasi yang berisi 16 tabel utama. File database dasar tersebut tidak terdapat di repository ini. Minta file tersebut kepada ketua kelompok/pengelola database.

### 1. Jalankan MySQL/MariaDB

Buka control panel XAMPP/MAMP dan aktifkan MySQL. Aktifkan Apache juga untuk menjalankan aplikasi.

### 2. Buat database

Buka phpMyAdmin:
- XAMPP: `http://localhost/phpmyadmin`
- MAMP: biasanya `http://localhost:8888/phpMyAdmin` (ikuti port MAMP).

Buat database dengan nama:

```text
freeziemart
```

Gunakan charset `utf8mb4`. Samakan nama database ini dengan konfigurasi PHP dan perintah `USE freeziemart` di skrip SQL.

### 3. Import database dasar hasil normalisasi

1. Pilih database `freeziemart` di phpMyAdmin.
2. Buka tab **Import**.
3. Pilih file SQL database dasar hasil normalisasi (16 tabel) dari ketua kelompok.
4. Jalankan import.
5. Pastikan tabel utama seperti `Admin`, `Pegawai`, `Jabatan`, `Produk`, `Kategori_Produk`, `Pelanggan`, `Pemasok`, `Pembelian`, `Detail_Pembelian`, `Transaksi`, `Detail_Transaksi`, `Pembayaran`, `Gudang`, `Stok_Gudang`, `Lokasi_Pajang`, dan `Stok_Pajang` tersedia.

Nama dan struktur tabel harus sesuai dengan yang dirujuk oleh aplikasi serta skrip fitur.

### 4. Import skrip 25 fitur

Setelah database dasar berhasil diimpor:

1. Pilih database `freeziemart`.
2. Buka tab **Import**.
3. Pilih `FreezieMart_25_Fitur.sql` dari repository.
4. Jalankan import.
5. Periksa pesan hasil import dan pastikan VIEW, FUNCTION, PROCEDURE, TRIGGER, serta tabel pendukung berhasil dibuat.

Alternatif melalui terminal:

```bash
mysql -u root -p freeziemart < FreezieMart_25_Fitur.sql
```

Sesuaikan username, host, dan password MySQL lokal.

**Perhatian:**
- Backup database sebelum menjalankan skrip.
- Jangan menjalankan ulang skrip secara membabi buta. Jika objek sudah ada, beberapa perintah `CREATE` dapat menghasilkan error karena objek tersebut telah dibuat.
- Skrip menggunakan `CREATE ROLE` dan `GRANT`. Hak untuk menjalankan perintah tersebut bergantung pada versi dan privilege akun database.
- Jika terjadi error, simpan pesan error lengkap dan diskusikan dengan pengelola database. Jangan menghapus tabel utama untuk mengatasi error tanpa backup.

---

## Konfigurasi Koneksi

Di repository tersedia:

```text
config/database.example.php
```

Buat salinannya dengan nama:

```text
config/database.php
```

Jangan mengubah atau menghapus file contoh. `database.php` adalah konfigurasi lokal yang tidak boleh di-commit.

Contoh isi `config/database.php`:

```php
<?php
declare(strict_types=1);

$host = '127.0.0.1';
$db   = 'freeziemart';
$user = 'root';
$pass = ''; // Sesuaikan dengan password MySQL lokal

$dsn = "mysql:host=$host;dbname=$db;charset=utf8mb4";

$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES => false
];

try {
    $pdo = new PDO($dsn, $user, $pass, $options);
} catch (PDOException $e) {
    http_response_code(500);
    exit('Koneksi database gagal.');
}
```

Nilai di atas hanya contoh untuk lingkungan lokal. Pada beberapa instalasi, username, password, host, atau port MySQL bisa berbeda. Sesuaikan dengan pengaturan komputer sendiri.

**Jangan pernah commit `config/database.php`, password database, token, atau kredensial lain ke GitHub.** Jika kredensial pernah terlanjur terunggah, ganti password tersebut.

---

## Menjalankan Aplikasi

1. Pastikan Apache dan MySQL/MariaDB aktif.
2. Pastikan database dasar dan skrip fitur sudah diimpor.
3. Pastikan `config/database.php` sudah dibuat dan benar.
4. Buka browser.

URL umum XAMPP:

```text
http://localhost/FreezieMart/
```

URL umum MAMP:

```text
http://localhost:8888/FreezieMart/
```

Jika port MAMP berbeda, gunakan port yang ditampilkan di aplikasi MAMP.

`index.php` mengarahkan pengguna ke `dashboard.php`. Jika belum login, aplikasi akan mengarahkan pengguna ke halaman login.

---

## Login dan Hak Akses

Halaman login:

```text
http://localhost/FreezieMart/login.php
```

Autentikasi membaca akun dari tabel `Admin` dan `Pegawai`. Password diverifikasi dengan `password_verify()`, sehingga nilai password pada database harus berupa hash yang sesuai, bukan password teks biasa.

README ini tidak menetapkan username atau password contoh karena akun yang tersedia bergantung pada data di database dasar kelompok. Minta akun uji yang valid kepada ketua/pengelola database.

Pemetaan izin halaman diatur dalam `config/app.php`:

| Role aplikasi | Akses yang dipetakan |
|---|---|
| ADMIN | Semua permission aplikasi |
| KASIR | Dashboard, produk, POS, transaksi, struk, laporan penjualan |
| GUDANG | Dashboard, produk, persediaan, pembelian (baca), kedaluwarsa, stok |
| STAF PENGADAAN | Dashboard, produk, pembelian (baca), persediaan |

Role pegawai diperoleh dari nama jabatan pada tabel `Jabatan`. Jika role atau nama jabatan di database diubah, periksa pemetaan permission di `config/app.php`.

---

## Kolaborasi dengan GitHub

Agar pekerjaan anggota tidak saling menimpa, gunakan branch masing-masing dan ajukan Pull Request.

### 1. Sebelum mulai bekerja

Pindah ke branch utama dan ambil perubahan terbaru:

```bash
git checkout main
git pull origin main
```

### 2. Buat branch pekerjaan

Gunakan nama branch yang menjelaskan tugas:

```bash
git checkout -b fitur/nama-fitur
```

Contoh:

```bash
git checkout -b fitur/perbaikan-pos
```

### 3. Simpan perubahan

Periksa file yang berubah:

```bash
git status
```

Tambahkan perubahan:

```bash
git add .
```

Buat commit dengan pesan yang jelas:

```bash
git commit -m "Perbaiki proses checkout POS"
```

### 4. Push branch ke GitHub

```bash
git push -u origin fitur/perbaikan-pos
```

### 5. Buat Pull Request

1. Buka repository GitHub.
2. Pilih tombol **Compare & pull request** atau menu Pull requests.
3. Pastikan branch tujuan (base) adalah `main`.
4. Jelaskan perubahan dan cara mengujinya.
5. Buat Pull Request.
6. Minta anggota lain meninjau.
7. Setelah disetujui, gabungkan (merge) ke `main`.

Setelah perubahan digabung, anggota lain memperbarui salinan lokal:

```bash
git checkout main
git pull origin main
```

**Jangan mengerjakan langsung di branch `main` secara bersamaan.**

---

## Aturan Kerja Kelompok

1. Koordinasikan pembagian halaman/fitur agar dua orang tidak mengubah file yang sama pada waktu bersamaan.
2. Jangan mengubah nama tabel, kolom, primary key, atau foreign key tanpa persetujuan kelompok.
3. Perubahan struktur database harus disertai skrip SQL perubahan/migrasi dan instruksi menjalankannya.
4. Jangan commit `config/database.php` atau kredensial.
5. Jangan memasukkan data pelanggan asli atau data sensitif ke repository.
6. Uji perubahan di database lokal sebelum membuat Pull Request.
7. Jelaskan perubahan yang dibuat pada deskripsi Pull Request.
8. Backup database sebelum perubahan skema.
9. Jika mengubah `config/app.php`, periksa kembali akses semua role agar tidak menimbulkan error 403.
10. Jangan menghapus pemeriksaan autentikasi, permission, atau CSRF hanya untuk menghilangkan error.

### Jika terjadi merge conflict

Periksa file yang konflik:

```bash
git status
```

Buka file tersebut dan gabungkan perubahan dengan hati-hati. Setelah selesai:

```bash
git add .
git commit
git push
```

Jika ragu, koordinasikan dengan anggota yang mengubah bagian tersebut.

---

## Troubleshooting

### Koneksi database gagal

Periksa:
- MySQL/MariaDB sedang berjalan.
- Database `freeziemart` sudah dibuat.
- Nama database, host, username, dan password di `config/database.php` benar.
- Ekstensi PHP `pdo_mysql` aktif.
- Database dasar dan tabel-tabelnya sudah diimpor.

### Halaman 404

Periksa:
- Folder `FreezieMart` berada di document root Apache.
- Nama folder di URL sama dengan nama folder proyek.
- Apache berjalan dan port URL benar.

### Error 403 — tidak memiliki hak akses

Periksa role akun pegawai pada tabel `Jabatan` dan pemetaan permission di `config/app.php`. Jangan menghapus pemeriksaan akses sebagai jalan pintas.

### Error 419 — token form tidak valid

Muat ulang halaman dan login kembali jika sesi sudah berakhir, lalu ulangi tindakan.

### Tabel, view, procedure, atau kolom tidak ditemukan

Periksa urutan import:
1. Database dasar hasil normalisasi (16 tabel).
2. `FreezieMart_25_Fitur.sql`.

Pastikan kedua skrip dijalankan pada database `freeziemart` dan struktur tabel sesuai dengan versi proyek.

### Error collation / Illegal mix of collations

Pastikan charset dan collation database, tabel, kolom, serta koneksi menggunakan pengaturan yang kompatibel. Backup sebelum mengubah collation.

### Checkout gagal

Periksa:
- Pengguna sudah login dan memiliki izin POS.
- Produk dan stok tersedia.
- Struktur tabel transaksi, detail transaksi, pembayaran, dan stok sesuai dengan database dasar.
- Tabel yang terlibat mendukung transaksi InnoDB.
- Lihat pesan error server/log untuk mengetahui penyebab sebenarnya; jangan menampilkan kredensial atau detail sensitif ke pengguna.

---

## Hosting

Untuk menjalankan aplikasi ini secara online, gunakan hosting yang secara eksplisit mendukung PHP dan MySQL/MariaDB. GitHub hanya menyimpan source code; GitHub Pages tidak menjalankan PHP dan MySQL.

Sebelum deploy:
1. Pastikan aplikasi berjalan stabil di lokal.
2. Pilih hosting yang mendukung versi PHP dan database yang dibutuhkan.
3. Buat database dan user database pada hosting.
4. Import database dasar hasil normalisasi, kemudian `FreezieMart_25_Fitur.sql`.
5. Atur kredensial database di server, bukan di repository.
6. Aktifkan HTTPS.
7. Uji login, role, POS, checkout, stok, laporan, dan logout.
8. Siapkan backup database berkala.

Jika semua anggota perlu melihat data transaksi yang sama, aplikasi online harus terhubung ke satu database pusat. Database lokal pada laptop masing-masing tidak otomatis tersinkronisasi.

---

## Checklist Anggota Baru

- [ ] Sudah menerima undangan Collaborator GitHub.
- [ ] Sudah meng-install PHP/Apache/MySQL atau XAMPP/MAMP.
- [ ] Sudah clone repository `https://github.com/tiarasyahla/FreezieMart.git`.
- [ ] Sudah menempatkan folder di document root.
- [ ] Sudah memperoleh file SQL database dasar hasil normalisasi (16 tabel).
- [ ] Sudah membuat database `freeziemart`.
- [ ] Sudah mengimpor database dasar.
- [ ] Sudah mengimpor `FreezieMart_25_Fitur.sql`.
- [ ] Sudah menyalin `config/database.example.php` menjadi `config/database.php`.
- [ ] Sudah mengatur koneksi database lokal.
- [ ] Aplikasi berhasil dibuka di browser.
- [ ] Sudah berhasil login dengan akun uji.
- [ ] Sudah memahami branch, commit, push, dan Pull Request.

---

## Keamanan

- Jangan commit password atau kredensial database.
- Jangan gunakan akun database administrator untuk aplikasi hosting jika tidak diperlukan.
- Gunakan HTTPS untuk aplikasi online.
- Batasi hak akses user database sesuai kebutuhan aplikasi.
- Gunakan akun uji selama pengembangan.
- Backup database secara berkala.
- Jangan mengunggah data pribadi pelanggan ke repository.
