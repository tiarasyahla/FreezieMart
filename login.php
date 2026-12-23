<?php
require 'config/database.php';
require 'config/app.php';

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    verify_csrf();

    $username = trim($_POST['username'] ?? '');
    $password = (string) ($_POST['password'] ?? '');

    // Jenis_Akun dibuat eksplisit agar akun dari tabel Admin tidak keliru
    // dianggap sebagai pegawai hanya karena nilai Role_Admin berbeda-beda.
    $query = $pdo->prepare('
        SELECT
            ID_Admin AS id,
            Nama_Admin AS nama,
            Username_Admin AS username,
            Password_Admin AS pass,
            Role_Admin AS role_label,
            \'ADMIN\' AS jenis_akun
        FROM Admin
        WHERE Username_Admin = ?

        UNION ALL

        SELECT
            p.ID_Pegawai AS id,
            p.Nama_Pegawai AS nama,
            p.Username_Pegawai AS username,
            p.Password_Pegawai AS pass,
            COALESCE(j.Jabatan, \'Pegawai\') AS role_label,
            \'PEGAWAI\' AS jenis_akun
        FROM Pegawai p
        LEFT JOIN Jabatan j ON j.ID_Jabatan = p.ID_Jabatan
        WHERE p.Username_Pegawai = ?

        LIMIT 1
    ');
    $query->execute([$username, $username]);
    $account = $query->fetch();

    if ($account && password_verify($password, (string) $account['pass'])) {
        session_regenerate_id(true);

        $isAdmin = $account['jenis_akun'] === 'ADMIN';
        $role = $isAdmin
            ? 'ADMIN'
            : strtoupper(trim((string) $account['role_label']));

        $_SESSION['user'] = [
            'id' => $account['id'],
            'nama' => $account['nama'],
            'role' => $role,
            'role_label' => $account['role_label'],
            'jenis' => $account['jenis_akun'],
        ];

        log_activity($pdo, 'LOGIN', 'Login berhasil sebagai ' . $account['role_label']);
        header('Location: dashboard.php');
        exit;
    }

    $error = 'Username atau password tidak sesuai.';
}
?>
<!doctype html>
<html lang="id">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Login | FreezieMart</title>
  <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="login">
  <form class="login-card" method="post" autocomplete="on">
    <h1>FreezieMart</h1>
    <p>Sistem Manajemen Penjualan dan Persediaan</p>

    <?php if ($error): ?>
      <div class="alert"><?= h($error) ?></div>
    <?php endif; ?>

    <input type="hidden" name="csrf" value="<?= h(csrf_token()) ?>">
    <label for="username">Username</label>
    <input id="username" name="username" autocomplete="username" required autofocus>
    <label for="password">Password</label>
    <input id="password" type="password" name="password" autocomplete="current-password" required>
    <button type="submit">Masuk</button>
  </form>
</body>
</html>
