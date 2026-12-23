-- FreezieMart: 25 Fitur
-- Target: MariaDB 10.4+ / MySQL 8+
-- Jalankan pada database freeziemart yang sudah berisi 16 tabel hasil normalisasi.
-- Backup database terlebih dahulu. Skrip ini menambah VIEW, FUNCTION, PROCEDURE,
-- TRIGGER, tabel pendukung sesi/audit, dan role; tidak menghapus tabel utama.

USE freeziemart;
DELIMITER //

-- Fitur 1: autentikasi dan manajemen sesi
CREATE TABLE IF NOT EXISTS Sesi_Pengguna (
  ID_Sesi BIGINT AUTO_INCREMENT PRIMARY KEY,
  Jenis_Pengguna ENUM('ADMIN','PEGAWAI') NOT NULL,
  ID_Pengguna VARCHAR(5) NOT NULL,
  Token_Hash CHAR(64) NOT NULL,
  Dibuat_Pada DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  Berakhir_Pada DATETIME NOT NULL,
  Status_Sesi ENUM('AKTIF','KADALUWARSA','DICABUT') NOT NULL DEFAULT 'AKTIF',
  INDEX idx_sesi_pengguna (Jenis_Pengguna, ID_Pengguna, Status_Sesi)
) ENGINE=InnoDB//

CREATE PROCEDURE sp_buat_sesi(IN p_jenis VARCHAR(10), IN p_id VARCHAR(5),
 IN p_token CHAR(64), IN p_menit INT)
BEGIN
 INSERT INTO Sesi_Pengguna(Jenis_Pengguna,ID_Pengguna,Token_Hash,Berakhir_Pada)
 VALUES (UPPER(p_jenis),p_id,p_token,DATE_ADD(NOW(),INTERVAL p_menit MINUTE));
END//

-- Fitur 2: manajemen pengguna (data admin/pegawai tetap di tabel asal)
CREATE PROCEDURE sp_tambah_pegawai(
 IN p_id VARCHAR(5), IN p_nama VARCHAR(100), IN p_username VARCHAR(50),
 IN p_hash VARCHAR(255), IN p_telp VARCHAR(20), IN p_alamat VARCHAR(255),
 IN p_tgl DATE, IN p_shift VARCHAR(50), IN p_jabatan VARCHAR(5), IN p_admin VARCHAR(5))
BEGIN
 INSERT INTO Pegawai(ID_Pegawai,Nama_Pegawai,Username_Pegawai,Password_Pegawai,
 No_Telp_Pegawai,Alamat_Pegawai,Tgl_Masuk,Shift_Kerja,ID_Jabatan,ID_Admin)
 VALUES(p_id,p_nama,p_username,p_hash,p_telp,p_alamat,p_tgl,p_shift,p_jabatan,p_admin);
END//

-- Fitur 3: RBAC berbasis Jabatan.Hak_Akses dan Role_Admin
CREATE VIEW v_pengguna_hak_akses AS
 SELECT 'ADMIN' AS Jenis_Pengguna, ID_Admin AS ID_Pengguna, Nama_Admin AS Nama,
        Role_Admin AS Peran, 'ADMIN' AS Hak_Akses
 FROM Admin
 UNION ALL
 SELECT 'PEGAWAI', p.ID_Pegawai, p.Nama_Pegawai, j.Jabatan, j.Hak_Akses
 FROM Pegawai p LEFT JOIN Jabatan j ON j.ID_Jabatan=p.ID_Jabatan//

-- Fitur 4: audit trail
CREATE TABLE IF NOT EXISTS Log_Aktivitas (
 ID_Log BIGINT AUTO_INCREMENT PRIMARY KEY, Jenis_Pengguna VARCHAR(10) NOT NULL,
 ID_Pengguna VARCHAR(5) NOT NULL, Aktivitas VARCHAR(100) NOT NULL,
 Detail_Aktivitas TEXT, Waktu_Aktivitas DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 INDEX idx_log_waktu(Waktu_Aktivitas), INDEX idx_log_user(Jenis_Pengguna,ID_Pengguna)
) ENGINE=InnoDB//
CREATE PROCEDURE sp_catat_aktivitas(IN p_jenis VARCHAR(10),IN p_id VARCHAR(5),
 IN p_aktivitas VARCHAR(100),IN p_detail TEXT)
BEGIN INSERT INTO Log_Aktivitas(Jenis_Pengguna,ID_Pengguna,Aktivitas,Detail_Aktivitas)
 VALUES(p_jenis,p_id,p_aktivitas,p_detail); END//

-- Fitur 5: katalog produk
CREATE OR REPLACE VIEW v_katalog_produk AS
 SELECT p.Kode_Produk,p.Nama_Produk,k.Nama_Kategori,p.Merek,p.Varian,p.Ukuran,
 p.Harga_Beli,p.Harga_Jual,p.Tgl_Kedaluwarsa,
 COALESCE(g.Total_Gudang,0) AS Stok_Gudang,COALESCE(l.Total_Pajang,0) AS Stok_Pajang,
 COALESCE(g.Total_Gudang,0)+COALESCE(l.Total_Pajang,0) AS Total_Stok
 FROM Produk p LEFT JOIN Kategori_Produk k ON k.ID_Kategori=p.ID_Kategori
 LEFT JOIN (SELECT Kode_Produk,SUM(Stok_di_Gudang) Total_Gudang FROM Stok_Gudang GROUP BY Kode_Produk) g ON g.Kode_Produk=p.Kode_Produk
 LEFT JOIN (SELECT Kode_Produk,SUM(Stok_di_Pajang) Total_Pajang FROM Stok_Pajang GROUP BY Kode_Produk) l ON l.Kode_Produk=p.Kode_Produk//

-- Fitur 6: pencarian produk multi-kolom
CREATE PROCEDURE sp_cari_produk(IN p_kata VARCHAR(120))
BEGIN
 SELECT * FROM v_katalog_produk
 WHERE Nama_Produk LIKE CONCAT('%',p_kata,'%') OR Merek LIKE CONCAT('%',p_kata,'%')
 OR Varian LIKE CONCAT('%',p_kata,'%') OR Nama_Kategori LIKE CONCAT('%',p_kata,'%')
 ORDER BY Nama_Produk; END//

-- Fitur 7: pembaruan stok otomatis saat pembelian berstatus DITERIMA
CREATE TRIGGER trg_pembelian_stok AFTER UPDATE ON Pembelian FOR EACH ROW
BEGIN
 IF NEW.Status_Penerimaan='DITERIMA' AND OLD.Status_Penerimaan<>'DITERIMA' THEN
  INSERT INTO Stok_Gudang(Kode_Produk,ID_Gudang,Stok_di_Gudang)
  SELECT d.Kode_Produk,d.ID_Gudang_Tujuan,d.Qty_Beli
  FROM Detail_Pembelian d WHERE d.No_Pembelian=NEW.No_Pembelian
  ON DUPLICATE KEY UPDATE Stok_di_Gudang=Stok_di_Gudang+VALUES(Stok_di_Gudang);
 END IF;
END//

-- Fitur 8: pelacakan lokasi persediaan
CREATE OR REPLACE VIEW v_lokasi_persediaan AS
 SELECT p.Kode_Produk,p.Nama_Produk,'GUDANG' AS Jenis_Lokasi,g.ID_Gudang AS ID_Lokasi,
        g.Nama_Gudang AS Nama_Lokasi,sg.Stok_di_Gudang AS Jumlah_Stok
 FROM Stok_Gudang sg JOIN Produk p ON p.Kode_Produk=sg.Kode_Produk
 JOIN Gudang g ON g.ID_Gudang=sg.ID_Gudang
 UNION ALL
 SELECT p.Kode_Produk,p.Nama_Produk,'PAJANG',lp.ID_Lokasi_Pajang,lp.Nama_Lokasi_Pajang,sp.Stok_di_Pajang
 FROM Stok_Pajang sp JOIN Produk p ON p.Kode_Produk=sp.Kode_Produk
 JOIN Lokasi_Pajang lp ON lp.ID_Lokasi_Pajang=sp.ID_Lokasi_Pajang//

-- Fitur 9: monitoring kedaluwarsa
CREATE OR REPLACE VIEW v_monitor_kedaluwarsa AS
 SELECT Kode_Produk,Nama_Produk,Tgl_Kedaluwarsa,
 DATEDIFF(Tgl_Kedaluwarsa,CURDATE()) AS Sisa_Hari,
 CASE WHEN Tgl_Kedaluwarsa<CURDATE() THEN 'KEDALUWARSA'
 WHEN Tgl_Kedaluwarsa<=DATE_ADD(CURDATE(),INTERVAL 30 DAY) THEN 'SEGERA KEDALUWARSA'
 ELSE 'AMAN' END AS Status_Kedaluwarsa
 FROM Produk WHERE Tgl_Kedaluwarsa IS NOT NULL//

-- Fitur 10: peringatan stok minimum
CREATE OR REPLACE VIEW v_peringatan_stok AS
 SELECT Kode_Produk,Nama_Produk,Total_Stok,
 CASE WHEN Total_Stok=0 THEN 'HABIS' WHEN Total_Stok<=10 THEN 'RENDAH' ELSE 'CUKUP' END Status_Stok
 FROM v_katalog_produk WHERE Total_Stok<=10//

-- Fitur 11: peringkat produk terlaris
CREATE OR REPLACE VIEW v_produk_terlaris AS
 SELECT p.Kode_Produk,p.Nama_Produk,SUM(dt.Qty) AS Total_Terjual,
 SUM(dt.Subtotal_Item) AS Nilai_Penjualan,
 DENSE_RANK() OVER(ORDER BY SUM(dt.Qty) DESC) AS Peringkat
 FROM Detail_Transaksi dt JOIN Transaksi t ON t.No_Transaksi=dt.No_Transaksi
 JOIN Produk p ON p.Kode_Produk=dt.Kode_Produk
 GROUP BY p.Kode_Produk,p.Nama_Produk//

-- Fitur 12: ringkasan transaksi POS
CREATE OR REPLACE VIEW v_ringkasan_pos AS
 SELECT t.No_Transaksi,t.Tgl_Transaksi,t.Jam,pg.Nama_Pegawai,
 pl.Nama_Pelanggan,t.Total_Belanja,t.Diskon_Rp,t.Total_Bayar,
 py.Metode_Pembayaran,py.Status_Pembayaran
 FROM Transaksi t LEFT JOIN Pegawai pg ON pg.ID_Pegawai=t.ID_Pegawai
 LEFT JOIN Pelanggan pl ON pl.ID_Pelanggan=t.ID_Pelanggan
 LEFT JOIN Pembayaran py ON py.ID_Pembayaran=t.ID_Pembayaran//

-- Fitur 13: kalkulasi total belanja
CREATE FUNCTION fn_total_transaksi(p_no VARCHAR(8)) RETURNS DECIMAL(14,2)
READS SQL DATA
BEGIN DECLARE v_total DECIMAL(14,2);
 SELECT COALESCE(SUM(Qty*Harga_Satuan),0) INTO v_total
 FROM Detail_Transaksi WHERE No_Transaksi=p_no;
 RETURN v_total; END//

-- Fitur 14: manajemen diskon
CREATE PROCEDURE sp_terapkan_diskon(IN p_no VARCHAR(8),IN p_persen DECIMAL(5,2))
BEGIN
 UPDATE Transaksi SET Total_Belanja=fn_total_transaksi(p_no),
 Diskon_Persen=GREATEST(0,LEAST(100,p_persen)),
 Diskon_Rp=ROUND(fn_total_transaksi(p_no)*GREATEST(0,LEAST(100,p_persen))/100,2),
 Total_Bayar=ROUND(fn_total_transaksi(p_no)*(1-GREATEST(0,LEAST(100,p_persen))/100),2)
 WHERE No_Transaksi=p_no;
END//

-- Fitur 15: pembayaran dan uang kembalian
CREATE PROCEDURE sp_proses_pembayaran(IN p_id VARCHAR(8),IN p_metode VARCHAR(30),
 IN p_diterima DECIMAL(14,2),IN p_total DECIMAL(14,2))
BEGIN
 INSERT INTO Pembayaran(ID_Pembayaran,Metode_Pembayaran,Jumlah_Diterima,Uang_Kembalian,Status_Pembayaran)
 VALUES(p_id,p_metode,p_diterima,GREATEST(p_diterima-p_total,0),
 CASE WHEN p_diterima>=p_total THEN 'BERHASIL' ELSE 'KURANG' END);
END//

-- Fitur 16: riwayat transaksi
CREATE OR REPLACE VIEW v_riwayat_transaksi AS
 SELECT * FROM v_ringkasan_pos//

-- Fitur 17: bukti transaksi digital
CREATE OR REPLACE VIEW v_bukti_transaksi AS
 SELECT t.No_Transaksi,t.Tgl_Transaksi,t.Jam,pg.Nama_Pegawai,pl.Nama_Pelanggan,
 p.Kode_Produk,p.Nama_Produk,dt.Qty,dt.Harga_Satuan,dt.Subtotal_Item,
 t.Total_Belanja,t.Diskon_Rp,t.Total_Bayar,py.Metode_Pembayaran,
 py.Jumlah_Diterima,py.Uang_Kembalian,py.Status_Pembayaran
 FROM Transaksi t JOIN Detail_Transaksi dt ON dt.No_Transaksi=t.No_Transaksi
 JOIN Produk p ON p.Kode_Produk=dt.Kode_Produk
 LEFT JOIN Pegawai pg ON pg.ID_Pegawai=t.ID_Pegawai
 LEFT JOIN Pelanggan pl ON pl.ID_Pelanggan=t.ID_Pelanggan
 LEFT JOIN Pembayaran py ON py.ID_Pembayaran=t.ID_Pembayaran//

-- Fitur 18: laporan kinerja penjualan
CREATE OR REPLACE VIEW v_laporan_penjualan_harian AS
 SELECT Tgl_Transaksi,COUNT(*) Jumlah_Transaksi,SUM(Total_Bayar) Omzet,
 AVG(Total_Bayar) Rata_Rata_Transaksi
 FROM Transaksi GROUP BY Tgl_Transaksi//

-- Fitur 19: analisis keuntungan
CREATE OR REPLACE VIEW v_analisis_keuntungan AS
 SELECT t.No_Transaksi,t.Tgl_Transaksi,
 SUM(dt.Qty*dt.Harga_Satuan) Nilai_Penjualan,
 SUM(dt.Qty*p.Harga_Beli) Estimasi_HPP,
 SUM(dt.Qty*(dt.Harga_Satuan-p.Harga_Beli)) Laba_Kotor
 FROM Transaksi t JOIN Detail_Transaksi dt ON dt.No_Transaksi=t.No_Transaksi
 JOIN Produk p ON p.Kode_Produk=dt.Kode_Produk
 GROUP BY t.No_Transaksi,t.Tgl_Transaksi//

-- Fitur 20: laporan keuntungan periodik
CREATE PROCEDURE sp_laporan_keuntungan(IN p_mulai DATE,IN p_selesai DATE)
BEGIN
 SELECT Tgl_Transaksi,COUNT(*) Jumlah_Transaksi,SUM(Nilai_Penjualan) Penjualan,
 SUM(Estimasi_HPP) HPP,SUM(Laba_Kotor) Laba_Kotor
 FROM v_analisis_keuntungan WHERE Tgl_Transaksi BETWEEN p_mulai AND p_selesai
 GROUP BY Tgl_Transaksi ORDER BY Tgl_Transaksi;
END//

-- Fitur 21: laporan pengadaan barang
CREATE OR REPLACE VIEW v_laporan_pembelian AS
 SELECT b.No_Pembelian,b.Tgl_Pembelian,b.Tgl_Diterima,b.Status_Penerimaan,
 s.Nama_Pemasok,pg.Nama_Pegawai,b.Total_Pembelian,
 COUNT(d.Kode_Produk) Jenis_Produk,SUM(d.Qty_Beli) Total_Unit
 FROM Pembelian b JOIN Pemasok s ON s.ID_Pemasok=b.ID_Pemasok
 LEFT JOIN Pegawai pg ON pg.ID_Pegawai=b.ID_Pegawai_Pencatat
 LEFT JOIN Detail_Pembelian d ON d.No_Pembelian=b.No_Pembelian
 GROUP BY b.No_Pembelian,b.Tgl_Pembelian,b.Tgl_Diterima,b.Status_Penerimaan,
 s.Nama_Pemasok,pg.Nama_Pegawai,b.Total_Pembelian//

-- Fitur 22: analisis pembelian pelanggan
CREATE OR REPLACE VIEW v_analisis_pelanggan AS
 SELECT pl.ID_Pelanggan,pl.Nama_Pelanggan,COUNT(t.No_Transaksi) Frekuensi_Belanja,
 COALESCE(SUM(t.Total_Bayar),0) Total_Belanja,
 MAX(t.Tgl_Transaksi) Transaksi_Terakhir
 FROM Pelanggan pl LEFT JOIN Transaksi t ON t.ID_Pelanggan=pl.ID_Pelanggan
 GROUP BY pl.ID_Pelanggan,pl.Nama_Pelanggan//

-- Fitur 23: analisis kinerja kasir
CREATE OR REPLACE VIEW v_kinerja_kasir AS
 SELECT pg.ID_Pegawai,pg.Nama_Pegawai,COUNT(t.No_Transaksi) Jumlah_Transaksi,
 COALESCE(SUM(t.Total_Bayar),0) Total_Penjualan,
 DENSE_RANK() OVER(ORDER BY COALESCE(SUM(t.Total_Bayar),0) DESC) Peringkat
 FROM Pegawai pg LEFT JOIN Transaksi t ON t.ID_Pegawai=pg.ID_Pegawai
 GROUP BY pg.ID_Pegawai,pg.Nama_Pegawai//

-- Fitur 24: analisis kinerja pemasok
CREATE OR REPLACE VIEW v_kinerja_pemasok AS
 SELECT s.ID_Pemasok,s.Nama_Pemasok,COUNT(b.No_Pembelian) Frekuensi_Pembelian,
 COALESCE(SUM(b.Total_Pembelian),0) Nilai_Pengadaan,
 MAX(b.Tgl_Pembelian) Pembelian_Terakhir
 FROM Pemasok s LEFT JOIN Pembelian b ON b.ID_Pemasok=s.ID_Pemasok
 GROUP BY s.ID_Pemasok,s.Nama_Pemasok//

-- Fitur 25: keamanan akses database
-- Jalankan bagian CREATE ROLE/GRANT sebagai administrator database.
CREATE ROLE IF NOT EXISTS 'fm_admin'//
CREATE ROLE IF NOT EXISTS 'fm_kasir'//
CREATE ROLE IF NOT EXISTS 'fm_gudang'//
GRANT SELECT,INSERT,UPDATE,DELETE,EXECUTE ON freeziemart.* TO 'fm_admin'//
GRANT SELECT ON freeziemart.v_katalog_produk TO 'fm_kasir'//
GRANT SELECT ON freeziemart.v_riwayat_transaksi TO 'fm_kasir'//
GRANT SELECT ON freeziemart.v_bukti_transaksi TO 'fm_kasir'//
GRANT SELECT ON freeziemart.v_lokasi_persediaan TO 'fm_gudang'//
GRANT SELECT ON freeziemart.v_monitor_kedaluwarsa TO 'fm_gudang'//
GRANT SELECT ON freeziemart.v_peringatan_stok TO 'fm_gudang'//

DELIMITER ;

-- CONTOH PEMERIKSAAN OUTPUT (jalankan setelah skrip berhasil)
-- Fitur 3: SELECT * FROM v_pengguna_hak_akses;
-- Fitur 5: SELECT * FROM v_katalog_produk;
-- Fitur 6: CALL sp_cari_produk('suki');
-- Fitur 8: SELECT * FROM v_lokasi_persediaan;
-- Fitur 9: SELECT * FROM v_monitor_kedaluwarsa;
-- Fitur 10: SELECT * FROM v_peringatan_stok;
-- Fitur 11: SELECT * FROM v_produk_terlaris;
-- Fitur 12/16: SELECT * FROM v_riwayat_transaksi;
-- Fitur 13: SELECT fn_total_transaksi('TRX00001');
-- Fitur 18: SELECT * FROM v_laporan_penjualan_harian;
-- Fitur 19: SELECT * FROM v_analisis_keuntungan;
-- Fitur 20: CALL sp_laporan_keuntungan('2026-01-01','2026-12-31');
-- Fitur 21: SELECT * FROM v_laporan_pembelian;
-- Fitur 22: SELECT * FROM v_analisis_pelanggan;
-- Fitur 23: SELECT * FROM v_kinerja_kasir;
-- Fitur 24: SELECT * FROM v_kinerja_pemasok;
