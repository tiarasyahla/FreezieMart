<?php
require 'config/database.php';
require 'config/app.php';
require_permission('users');

$success = '';
$error = '';

// Halaman ini khusus ADMIN. Password baru selalu disimpan sebagai hash.
if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['action'] ?? '') === 'add_employee') {
    verify_csrf();

    $id = strtoupper(trim($_POST['id_pegawai'] ?? ''));
    $name = trim($_POST['nama_pegawai'] ?? '');
    $username = trim($_POST['username_pegawai'] ?? '');
    $password = (string) ($_POST['password_pegawai'] ?? '');
    $phone = trim($_POST['no_telp_pegawai'] ?? '');
    $address = trim($_POST['alamat_pegawai'] ?? '');
    $dateJoined = $_POST['tgl_masuk'] ?? date('Y-m-d');
    $shift = trim($_POST['shift_kerja'] ?? 'Pagi');
    $jobId = trim($_POST['id_jabatan'] ?? '');
    $adminId = $_SESSION['user']['jenis'] === 'ADMIN' ? $_SESSION['user']['id'] : null;

    if ($id === '' || $name === '' || $username === '' || $password === '' || $jobId === '') {
        $error = 'ID, nama, username, password, dan jabatan wajib diisi.';
    } elseif (strlen($id) > 5 || strlen($password) < 8) {
        $error = 'ID maksimal 5 karakter dan password minimal 8 karakter.';
    } else {
        try {
            $hash = password_hash($password, PASSWORD_DEFAULT);
            $insert = $pdo->prepare('
                INSERT INTO Pegawai
                (ID_Pegawai, Nama_Pegawai, Username_Pegawai, Password_Pegawai,
                 No_Telp_Pegawai, Alamat_Pegawai, Tgl_Masuk, Shift_Kerja, ID_Jabatan, ID_Admin)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            ');
            $insert->execute([$id, $name, $username, $hash, $phone, $address, $dateJoined, $shift, $jobId, $adminId]);
            log_activity($pdo, 'TAMBAH_PEGAWAI', 'Menambahkan pegawai ' . $id . ' - ' . $name);
            $success = 'Pegawai berhasil ditambahkan. Akun dapat digunakan untuk login.';
        } catch (PDOException $exception) {
            $error = $exception->getCode() === '23000'
                ? 'ID atau username sudah digunakan, atau jabatan tidak valid.'
                : 'Data pegawai gagal disimpan. Periksa struktur tabel dan koneksi database.';
        }
    }
}

$rows = $pdo->query('SELECT * FROM v_pengguna_hak_akses ORDER BY Jenis_Pengguna, Nama')->fetchAll();
$jobs = $pdo->query('SELECT ID_Jabatan, Jabatan, Hak_Akses FROM Jabatan ORDER BY Jabatan')->fetchAll();

require 'includes/header.php';
?>

<div class="page-heading">
  <div>
    <div class="eyebrow">ADMINISTRASI</div>
    <h1>Manajemen Pengguna &amp; Hak Akses</h1>
    <p>Kelola akun pegawai dan tinjau peran yang berlaku di FreezieMart.</p>
  </div>
</div>

<?php if ($success): ?><div class="alert success"><?= h($success) ?></div><?php endif; ?>
<?php if ($error): ?><div class="alert"><?= h($error) ?></div><?php endif; ?>

<section class="panel">
  <div class="panel-head"><div><h3>Tambah Pegawai</h3><p>Akun baru akan disimpan dengan password hash.</p></div></div>
  <form method="post" class="form-grid">
    <input type="hidden" name="csrf" value="<?= h(csrf_token()) ?>">
    <input type="hidden" name="action" value="add_employee">
    <label>ID Pegawai<input name="id_pegawai" maxlength="5" placeholder="PG001" required></label>
    <label>Nama Pegawai<input name="nama_pegawai" maxlength="100" required></label>
    <label>Username<input name="username_pegawai" maxlength="50" required></label>
    <label>Password<input type="password" name="password_pegawai" minlength="8" required></label>
    <label>Nomor Telepon<input name="no_telp_pegawai" maxlength="20"></label>
    <label>Alamat<input name="alamat_pegawai" maxlength="255"></label>
    <label>Tanggal Masuk<input type="date" name="tgl_masuk" value="<?= h(date('Y-m-d')) ?>"></label>
    <label>Shift Kerja<select name="shift_kerja"><option>Pagi</option><option>Siang</option><option>Malam</option></select></label>
    <label>Jabatan<select name="id_jabatan" required><option value="">Pilih jabatan</option><?php foreach ($jobs as $job): ?><option value="<?= h($job['ID_Jabatan']) ?>"><?= h($job['Jabatan']) ?> — <?= h($job['Hak_Akses']) ?></option><?php endforeach; ?></select></label>
    <div class="form-actions"><button class="primary-btn" type="submit">Simpan Pegawai</button></div>
  </form>
</section>

<section class="panel">
  <div class="panel-head"><div><h3>Daftar Pengguna</h3><p><?= count($rows) ?> akun terdaftar.</p></div></div>
  <div class="table-wrap">
    <table>
      <thead><tr><th>Jenis</th><th>ID</th><th>Nama</th><th>Peran</th><th>Hak Akses</th></tr></thead>
      <tbody>
      <?php foreach ($rows as $row): ?>
        <tr><td><?= h($row['Jenis_Pengguna']) ?></td><td><?= h($row['ID_Pengguna']) ?></td><td><?= h($row['Nama']) ?></td><td><?= h($row['Peran']) ?></td><td><?= h($row['Hak_Akses']) ?></td></tr>
      <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</section>

<?php require 'includes/footer.php'; ?>
