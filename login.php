
<?php
require 'config/database.php';
require 'config/app.php';

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    verify_csrf();

    $username = trim($_POST['username'] ?? '');
    $password = (string) ($_POST['password'] ?? '');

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

    <style>
        .password-wrapper {
    position: relative;
    width: 100%;
    display: flex;
    align-items: center;
}

.password-wrapper input {
    width: 100%;
    box-sizing: border-box;
    padding-right: 45px;
}

.toggle-password {
    position: absolute !important;
    top: 50% !important;
    right: 12px !important;
    left: auto !important;
    transform: translateY(-50%) !important;

    width: 24px !important;
    height: 24px !important;
    padding: 0 !important;
    margin: 0 !important;

    display: flex;
    align-items: center;
    justify-content: center;

    border: none !important;
    background: transparent !important;
    box-shadow: none !important;
    color: #999;
    cursor: pointer;
}

.toggle-password:hover {
    background: transparent !important;
}

.toggle-password svg {
    width: 20px;
    height: 20px;
}

.toggle-password.active {
    color: #28a745;
}
    </style>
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
        <input
            id="username"
            name="username"
            autocomplete="username"
            required
            autofocus
        >

        <label for="password">Password</label>

        <div class="password-wrapper">
            <input
                id="password"
                type="password"
                name="password"
                autocomplete="current-password"
                required
            >

            <button
                type="button"
                id="togglePassword"
                class="toggle-password"
                aria-label="Lihat password"
                aria-pressed="false"
            >
                <svg
                    id="eyeIcon"
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="currentColor"
                    stroke-width="2"
                    stroke-linecap="round"
                    stroke-linejoin="round"
                >
                    <path d="M2 12s3.6-7 10-7 10 7 10 7-3.6 7-10 7-10-7-10-7z"/>
                    <circle cx="12" cy="12" r="3"/>
                </svg>
            </button>
        </div>

        <button type="submit">Masuk</button>
    </form>

    <script>
        const passwordInput = document.getElementById('password');
        const togglePassword = document.getElementById('togglePassword');
        const eyeIcon = document.getElementById('eyeIcon');

        togglePassword.addEventListener('click', function () {
            const isHidden = passwordInput.type === 'password';

            passwordInput.type = isHidden ? 'text' : 'password';

            togglePassword.classList.toggle('active', isHidden);

            togglePassword.setAttribute(
                'aria-label',
                isHidden ? 'Sembunyikan password' : 'Lihat password'
            );

            togglePassword.setAttribute(
                'aria-pressed',
                String(isHidden)
            );

            eyeIcon.innerHTML = isHidden
                ? `
                    <path d="M2 12s3.6-7 10-7 10 7 10 7-3.6 7-10 7-10-7-10-7z"/>
                    <circle cx="12" cy="12" r="3"/>
                `
                : `
                    <path d="M3 3l18 18"/>
                    <path d="M10.6 10.6a2 2 0 002.8 2.8"/>
                    <path d="M9.9 5.2A11 11 0 0112 5c6.4 0 10 7 10 7a13 13 0 01-3 3.8"/>
                    <path d="M6.2 6.2C3.5 8 2 12 2 12s3.6 7 10 7a10 10 0 004-.8"/>
                `;
        });
    </script>
</body>
</html