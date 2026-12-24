<?php
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}

function h($value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

function logged_in(): bool
{
    return isset($_SESSION['user']) && is_array($_SESSION['user']);
}

function require_login(): void
{
    if (!logged_in()) {
        header('Location: login.php');
        exit;
    }
}

function role(): string
{
    return strtoupper(trim((string) ($_SESSION['user']['role'] ?? '')));
}

/**
 * Hak akses aplikasi berdasarkan jenis akun dan jabatan.
 * Akun yang berasal dari tabel Admin selalu mendapat role ADMIN,
 * terlepas dari isi Role_Admin (Super Admin, Admin Operasional, dll.).
 */

function can(string $permission): bool
{
    $currentRole = role();

    $permissions = [
        'ADMIN' => [
            'dashboard', 'products', 'inventory', 'purchases_read',
            'transactions', 'reports_sales', 'users', 'activity',
            'expiry', 'stock'
        ],

        'KASIR' => [
            'dashboard', 'products', 'pos', 'transactions',
            'receipt', 'reports_sales'
        ],

        'GUDANG' => [
            'dashboard', 'products', 'inventory', 'purchases_read',
            'expiry', 'stock'
        ],

        'STAF PENGADAAN' => [
            'dashboard', 'products', 'purchases_read', 'inventory'
        ],
    ];

    return in_array($permission, $permissions[$currentRole] ?? [], true);
}

function require_permission(string $permission): void
{
    require_login();

    if (!can($permission)) {
        http_response_code(403);
        exit('403 - Anda tidak memiliki hak akses untuk halaman ini.');
    }
}

function csrf_token(): string
{
    if (empty($_SESSION['csrf'])) {
        $_SESSION['csrf'] = bin2hex(random_bytes(32));
    }
    return $_SESSION['csrf'];
}

function verify_csrf(): void
{
    $submitted = (string) ($_POST['csrf'] ?? '');
    $stored = (string) ($_SESSION['csrf'] ?? '');

    if ($stored === '' || !hash_equals($stored, $submitted)) {
        http_response_code(419);
        exit('Token form tidak valid. Muat ulang halaman dan coba kembali.');
    }
}

function log_activity(PDO $pdo, string $activity, string $detail = ''): void
{
    if (!logged_in()) {
        return;
    }

    $user = $_SESSION['user'];
    $statement = $pdo->prepare(
        'INSERT INTO Log_Aktivitas (Jenis_Pengguna, ID_Pengguna, Aktivitas, Detail_Aktivitas)
         VALUES (?, ?, ?, ?)'
    );
    $statement->execute([
        $user['jenis'] ?? 'PEGAWAI',
        $user['id'] ?? '',
        $activity,
        $detail,
    ]);
}
