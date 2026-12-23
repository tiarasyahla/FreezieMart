# FreezieMart — Panduan Instalasi & Kolaborasi

Aplikasi POS (Point of Sale) dan manajemen persediaan berbasis **PHP, PDO, dan MySQL/MariaDB**.

Dokumen ini ditujukan untuk anggota kelompok yang ingin menjalankan proyek di laptop masing-masing, mengembangkan kode bersama melalui GitHub, dan menguji aplikasi secara lokal.

---

## 1. Gambaran proyek

FreezieMart menyediakan modul-modul berikut:

- Login dan manajemen sesi pengguna.
- Hak akses berdasarkan peran pengguna (admin, kasir, gudang, dan staf pengadaan).
- Dashboard.
- Katalog dan pencarian produk.
- POS/keranjang dan proses checkout.
- Riwayat transaksi dan bukti transaksi.
- Persediaan, lokasi stok, dan pemantauan kedaluwarsa.
- Pembelian/penerimaan barang.
- Laporan dan analisis.
- Log aktivitas.

**Teknologi utama**

| Bagian | Teknologi |
|---|---|
| Backend | PHP 8.1 atau lebih baru |
| Database | MariaDB 10.4+ atau MySQL 8+ |
| Koneksi database | PDO |
| Frontend | HTML, CSS, JavaScript |
| Web server lokal | Apache (XAMPP/MAMP/Laragon) |
| Kolaborasi kode | Git dan GitHub |

> GitHub menyimpan dan membagikan kode sumber, bukan menjalankan PHP atau menyediakan database MySQL untuk aplikasi ini. Setiap anggota dapat menjalankan aplikasi di laptop masing-masing. Agar semua orang mengakses satu aplikasi online dengan data yang sama, proyek perlu dipasang pada hosting yang mendukung PHP dan MySQL/MariaDB.

---

## 2. Persiapan perangkat

### Windows

Install salah satu:
- [XAMPP](https://www.apachefriends.org/) — menyediakan Apache, PHP, dan MariaDB.
- [Git](https://git-scm.com/downloads).
- Editor kode, misalnya [Visual Studio Code](https://code.visualstudio.com/).

### macOS

Install salah satu:
- [MAMP](https://www.mamp.info/) atau paket PHP + MariaDB/MySQL yang sudah tersedia.
- [Git](https://git-scm.com/downloads) (dapat juga melalui Xcode Command Line Tools).
- [Visual Studio Code](https://code.visualstudio.com/).

### Linux

Install:
- Apache.
- PHP 8.1+ beserta ekstensi `pdo_mysql`.
- MariaDB 10.4+ atau MySQL 8+.
- Git dan editor kode.

Pastikan ekstensi PHP `pdo_mysql` aktif. Aplikasi menggunakan PDO untuk terhubung ke database.

---

## 3. Mendapatkan kode dari GitHub

Jika repository sudah dibuat oleh ketua kelompok:

1. Minta ketua menambahkan akun GitHub anggota sebagai **Collaborator** pada repository.
2. Buka halaman repository di GitHub.
3. Klik **Code**, salin URL HTTPS repository.
4. Buka Terminal/Command Prompt.
5. Jalankan:

```bash
git clone https://github.com/USERNAME/NAMA-REPOSITORY.git
```

6. Masuk ke folder hasil clone:

```bash
cd NAMA-REPOSITORY
```

Jika repository sudah pernah di-clone, untuk mengambil perubahan terbaru gunakan:

```bash
git pull origin main
```

> Ganti `USERNAME`, `NAMA-REPOSITORY`, dan `main` sesuai alamat repository serta nama branch yang digunakan kelompok.

---

## 4. Menempatkan folder proyek di web server lokal

Folder utama proyek adalah `FreezieMart_25_Fitur`.

### XAMPP (Windows)

1. Salin folder `FreezieMart_25_Fitur` ke:

```text
C:\xampp\htdocs\
```

2. Pastikan susunan foldernya seperti berikut:

```text
C:\xampp\htdocs\FreezieMart_25_Fitur\
```

3. Buka XAMPP Control Panel.
4. Jalankan **Apache** dan **MySQL**.

### MAMP (macOS)

1. Salin folder `FreezieMart_25_Fitur` ke document root MAMP. Lokasi default yang umum digunakan:

```text
/Applications/MAMP/htdocs/
```

2. Jalankan server Apache dan MySQL dari MAMP.
3. Jika port Apache bukan `8888`, gunakan port yang tampil pada pengaturan MAMP.

### Linux (Apache)

Salin folder proyek ke document root Apache, misalnya:

```text
/var/www/html/FreezieMart_25_Fitur/
```

Atur kepemilikan dan izin folder sesuai konfigurasi Apache pada komputer masing-masing.

---

## 5. Menyiapkan database

Database proyek terdiri dari dua tahap: **database utama hasil normalisasi** dan **skrip fitur FreezieMart**.

### Tahap A — Buat database

1. Buka phpMyAdmin. Umumnya:
   - XAMPP: `http://localhost/phpmyadmin`
   - MAMP: `http://localhost:8888/phpMyAdmin` (port dapat berbeda).
2. Buat database dengan nama:

```text
freeziemart
```

3. Gunakan charset `utf8mb4` dan collation yang tersedia pada server, misalnya `utf8mb4_unicode_ci`.

### Tahap B — Import database utama

Jika database utama belum ada isinya:

1. Pilih database `freeziemart`.
2. Buka tab **Import**.
3. Pilih file SQL database utama hasil normalisasi yang dibagikan oleh ketua kelompok.
4. Jalankan import.
5. Pastikan tabel-tabel utama berhasil dibuat.

Database utama harus sudah berisi tabel-tabel hasil normalisasi sebelum skrip fitur dijalankan. Skrip fitur tidak menggantikan import database utama.

### Tahap C — Import skrip 25 fitur

1. Pilih database `freeziemart`.
2. Buka tab **Import**.
3. Pilih file `FreezieMart_25_Fitur.sql`.
4. Jalankan import.
5. Periksa apakah objek pendukung berhasil dibuat, seperti view, procedure, function, trigger, tabel sesi, dan log aktivitas.

**Penting:**
- Buat backup database sebelum import atau menjalankan ulang skrip.
- Skrip fitur ditujukan untuk database utama yang sudah dinormalisasi.
- Jika skrip pernah dijalankan, jangan mengulang import secara sembarangan. Beberapa objek seperti trigger/procedure dapat sudah ada dan menyebabkan pesan bahwa objek tersebut telah dibuat.
- Gunakan MariaDB 10.4+ atau MySQL 8+ sesuai target skrip. Perbedaan versi server dapat menyebabkan sintaks tertentu tidak didukung.
- Nama database pada baris `USE freeziemart;` di file SQL harus sesuai dengan nama database yang dibuat.

### Tahap D — Samakan nama database pada konfigurasi PHP

Buka:

```text
config/database.php
```

Sesuaikan host, nama database, username, dan password database dengan instalasi lokal anggota. Contoh:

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
    exit('Koneksi database gagal. Periksa konfigurasi database.');
}
```

Contoh di atas hanya contoh konfigurasi lokal. Pada komputer masing-masing, username dan password dapat berbeda. **Jangan commit password asli ke GitHub.** Untuk repository publik, gunakan konfigurasi lokal yang tidak dilacak Git atau environment variables.

> Perhatikan kapitalisasi nama database. Pada beberapa sistem operasi, nama database dapat bersifat case-sensitive. Samakan nilai `$db` dengan nama database yang benar-benar dibuat.

---

## 6. Menjalankan aplikasi

Setelah Apache dan MySQL aktif, buka browser:

```text
http://localhost/FreezieMart_25_Fitur/
```

atau langsung:

```text
http://localhost/FreezieMart_25_Fitur/login.php
```

Untuk MAMP, URL umumnya:

```text
http://localhost:8888/FreezieMart_25_Fitur/
```

Gunakan port sesuai konfigurasi web server masing-masing.

Jika halaman tidak terbuka:
- Pastikan Apache aktif.
- Pastikan folder proyek berada di document root yang benar.
- Pastikan URL dan port sesuai.
- Pastikan file `index.php` berada di dalam folder proyek.

---

## 7. Akun login dan password

Login menggunakan akun yang tersimpan pada tabel `Admin` atau `Pegawai`.

- Username admin diambil dari `Username_Admin`.
- Username pegawai diambil dari `Username_Pegawai`.
- Password diverifikasi menggunakan `password_verify()`, sehingga kolom password harus berisi hash yang dibuat dengan `password_hash()`.

Jangan mengasumsikan password akun dari contoh atau screenshot akan berlaku pada database anggota. Gunakan akun yang memang tersedia pada database kelompok.

Jika belum ada akun yang dapat digunakan:
1. Minta ketua kelompok atau pengelola database menyiapkan akun uji.
2. Pastikan password tersimpan sebagai hash `password_hash()`, bukan teks biasa.
3. Pastikan akun pegawai memiliki jabatan yang sesuai pada tabel `Jabatan`.

### Peran pengguna

Hak akses aplikasi diatur pada `config/app.php`. Secara umum:
- **ADMIN**: akses penuh berdasarkan aturan aplikasi.
- **KASIR**: dashboard, katalog, POS, transaksi, struk, dan laporan penjualan.
- **GUDANG**: dashboard, katalog, persediaan, pembelian (baca), kedaluwarsa, dan stok.
- **STAF PENGADAAN**: dashboard, katalog, pembelian (baca), dan persediaan.

Hak akses aktual mengikuti pemetaan permission di `config/app.php`. Jika mengubah nama role/jabatan pada database, periksa juga pemetaan tersebut.

---

## 8. Struktur folder penting

```text
FreezieMart_25_Fitur/
├── assets/
│   ├── css/
│   │   └── style.css       # Tampilan dan responsive layout
│   └── js/
│       └── app.js          # Interaksi sisi browser
├── config/
│   ├── app.php             # Session, autentikasi, role, permission, CSRF
│   └── database.php        # Koneksi PDO ke MySQL/MariaDB
├── includes/
│   ├── header.php          # Header dan navigasi bersama
│   └── footer.php          # Footer dan penutup layout
├── activity.php            # Log aktivitas
├── dashboard.php           # Dashboard
├── index.php               # Pengarah ke dashboard
├── inventory.php           # Persediaan
├── login.php               # Login
├── logout.php              # Logout
├── pos.php                 # Halaman kasir/POS
├── process_checkout.php    # Proses checkout ke database
├── products.php            # Katalog produk
├── purchases.php           # Informasi pembelian
├── receipt.php             # Bukti transaksi
├── reports.php             # Laporan
├── transactions.php        # Riwayat transaksi
├── users.php               # Pengelolaan pengguna
├── FreezieMart_25_Fitur.sql # View, procedure, trigger, dan objek fitur
└── README.md               # Panduan proyek
```

---

## 9. Alur kerja kolaborasi GitHub

Agar perubahan anggota tidak saling menimpa, sebaiknya setiap anggota mengerjakan branch masing-masing.

### Sebelum mulai bekerja

Ambil perubahan terbaru:

```bash
git checkout main
git pull origin main
```

Buat branch untuk tugas:

```bash
git checkout -b fitur/nama-fitur
```

Contoh:

```bash
git checkout -b fitur/perbaikan-dashboard
```

### Setelah selesai mengubah kode

Periksa file yang berubah:

```bash
git status
```

Tambahkan file yang memang ingin dikirim:

```bash
git add .
```

Buat commit:

```bash
git commit -m "Perbaiki tampilan dashboard"
```

Kirim branch ke GitHub:

```bash
git push -u origin fitur/nama-fitur
```

### Buat Pull Request

1. Buka repository di GitHub.
2. Pilih **Compare & pull request**.
3. Pastikan base branch adalah `main`.
4. Tulis ringkasan perubahan dan cara mengujinya.
5. Buat Pull Request.
6. Minta anggota lain memeriksa perubahan sebelum di-merge.

Setelah Pull Request di-merge, anggota lain dapat mengambil versi terbaru:

```bash
git checkout main
git pull origin main
```

**Hindari mengerjakan langsung di branch `main` secara bersamaan.** Gunakan branch dan Pull Request agar perubahan lebih mudah ditinjau dan konflik lebih terkendali.

---

## 10. Aturan penting saat mengerjakan proyek bersama

1. Jangan mengubah struktur tabel atau nama kolom tanpa koordinasi dengan anggota lain.
2. Jika ada perubahan database, sertakan file SQL perubahan/migrasi dan tulis instruksi menjalankannya.
3. Jangan mengirim file database lokal berisi data pribadi atau kredensial.
4. Jangan commit password, token, atau konfigurasi rahasia.
5. Jangan menghapus file atau mengubah konfigurasi bersama tanpa memberi tahu anggota lain.
6. Sebelum mengedit file yang sama, koordinasikan siapa yang mengerjakannya.
7. Uji perubahan pada database lokal sebelum membuat Pull Request.
8. Sertakan screenshot jika perubahan menyangkut tampilan.
9. Jangan mengubah database bersama secara langsung tanpa backup dan persetujuan kelompok.

### Jika terjadi merge conflict

1. Jalankan `git status` untuk melihat file yang konflik.
2. Buka file yang ditandai konflik.
3. Pilih dan gabungkan perubahan yang benar; jangan langsung menghapus perubahan anggota lain.
4. Setelah konflik selesai:

```bash
git add .
git commit
git push
```

Jika belum yakin menyelesaikan konflik, minta bantuan anggota yang mengubah file tersebut.

---

## 11. Troubleshooting

### A. `Koneksi database gagal`

Periksa:
- MySQL/MariaDB sudah berjalan.
- Host, nama database, username, dan password di `config/database.php` benar.
- Database `freeziemart` sudah dibuat dan sudah diimport.
- Ekstensi PHP `pdo_mysql` aktif.

### B. `404 Not Found`

Periksa:
- Folder proyek berada di document root Apache.
- Nama folder pada URL sama dengan nama folder proyek.
- Apache berjalan pada port yang benar.

### C. `403 - Anda tidak memiliki hak akses untuk halaman ini`

Periksa:
- Akun yang digunakan memiliki role/jabatan yang sesuai.
- Nilai jabatan di tabel `Jabatan` sesuai dengan pemetaan permission di `config/app.php`.
- Halaman yang dibuka memang diizinkan untuk role tersebut.

Jangan mengatasi 403 dengan menghapus pemeriksaan permission. Perbaiki pemetaan hak akses sesuai kebutuhan aplikasi.

### D. `419 - Token form tidak valid`

Muat ulang halaman, login kembali jika sesi sudah berakhir, lalu ulangi tindakan.

### E. Error tabel, view, atau kolom tidak ditemukan

Periksa urutan setup database:
1. Database utama hasil normalisasi sudah diimport.
2. Skrip `FreezieMart_25_Fitur.sql` sudah dijalankan pada database yang benar.
3. Nama tabel dan kolom sesuai dengan versi SQL yang digunakan aplikasi.

### F. Error collation atau `Illegal mix of collations`

Error ini biasanya terjadi karena perbandingan teks menggunakan collation yang berbeda. Pastikan database, tabel, kolom, dan koneksi menggunakan charset/collation yang kompatibel. Backup database sebelum mengubah collation, dan koordinasikan perubahan dengan kelompok.

### G. Checkout gagal

Periksa:
- Akun yang login adalah akun pegawai/kasir yang memiliki permission POS.
- Produk memiliki stok yang cukup di lokasi pajang atau gudang.
- Tabel transaksi, detail transaksi, dan pembayaran sudah sesuai dengan struktur database.
- Database menggunakan InnoDB agar transaksi dapat di-commit/rollback.

---

## 12. Hosting dan akses dari perangkat anggota

Untuk versi PHP + MySQL/MariaDB ini, pilih layanan hosting yang secara eksplisit mendukung:
- PHP 8.1+.
- MySQL/MariaDB.
- Database dan user database.
- HTTPS.
- Pengaturan environment/config rahasia.

**GitHub Pages tidak dapat menjalankan PHP dan MySQL. Vercel juga bukan pilihan langsung yang sederhana untuk aplikasi PHP tradisional ini.** Keduanya dapat dipakai untuk menyimpan repository, tetapi aplikasi perlu ditempatkan pada hosting PHP.

Jika aplikasi sudah dipasang pada hosting:
1. Deploy file proyek ke hosting.
2. Buat database MySQL/MariaDB pada hosting.
3. Import database utama dan skrip fitur sesuai urutan di atas.
4. Atur kredensial database melalui konfigurasi server.
5. Aktifkan HTTPS.
6. Bagikan URL aplikasi kepada anggota.
7. Buat akun login terpisah untuk setiap anggota.

Dengan begitu, anggota dapat membuka aplikasi dari laptop atau ponsel melalui URL yang sama. Jika masih berjalan lokal di laptop ketua, anggota lain tidak otomatis dapat mengaksesnya melalui internet.

---

## 13. Checklist singkat anggota baru

- [ ] Sudah menerima akses Collaborator repository GitHub.
- [ ] Sudah meng-install PHP/Apache/MySQL atau XAMPP/MAMP.
- [ ] Sudah clone repository.
- [ ] Folder proyek sudah ditempatkan di document root.
- [ ] Database utama hasil normalisasi sudah diimport.
- [ ] Skrip `FreezieMart_25_Fitur.sql` sudah dijalankan.
- [ ] `config/database.php` sudah disesuaikan dengan database lokal.
- [ ] Aplikasi berhasil dibuka melalui browser.
- [ ] Sudah berhasil login menggunakan akun uji.
- [ ] Sudah memahami alur branch, commit, push, dan Pull Request.

---

## 14. Catatan keamanan

- Jangan gunakan kredensial database contoh untuk server publik.
- Jangan menyimpan password database atau password akun dalam repository.
- Jangan menampilkan detail exception database kepada pengguna aplikasi.
- Gunakan HTTPS saat aplikasi online.
- Gunakan akun database dengan hak akses minimum yang diperlukan.
- Lakukan backup database secara berkala.
- Gunakan akun uji, bukan data pelanggan atau transaksi asli, selama pengembangan.
