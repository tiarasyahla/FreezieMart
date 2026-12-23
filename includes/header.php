<?php
require_once __DIR__ . '/../config/app.php';

$page = basename($_SERVER['PHP_SELF'] ?? '');

$pageTitles = [
    'dashboard.php'    => 'Dashboard',
    'pos.php'          => 'Kasir / POS',
    'products.php'     => 'Katalog Produk',
    'inventory.php'    => 'Persediaan',
    'purchases.php'    => 'Pembelian',
    'transactions.php' => 'Transaksi',
    'reports.php'      => 'Laporan',
    'users.php'        => 'Pengguna',
    'activity.php'     => 'Aktivitas',
    'receipt.php'      => 'Bukti Transaksi',
];

$pageTitle = $pageTitles[$page] ?? ucfirst(pathinfo($page, PATHINFO_FILENAME));

$nav = [
    ['dashboard.php',    'grid-2x2',               'Dashboard',      'dashboard'],
    ['pos.php',          'shopping-cart',          'Kasir / POS',    'pos'],
    ['products.php',     'package',                'Katalog Produk', 'products'],
    ['inventory.php',    'warehouse',              'Persediaan',     'inventory'],
    ['purchases.php',    'truck',                  'Pembelian',      'purchases_read'],
    ['transactions.php', 'receipt-text',           'Transaksi',      'transactions'],
    ['reports.php',      'chart-no-axes-combined', 'Laporan',        'reports_sales'],
    ['users.php',        'users',                  'Pengguna',       'users'],
    ['activity.php',     'history',                'Aktivitas',      'activity'],
];

// Data Pengguna
$user     = $_SESSION['user'] ?? [];
$userName = trim((string) ($user['nama'] ?? $user['nama_pegawai'] ?? 'Pengguna'));
$userRole = trim((string) ($user['role_label'] ?? $user['jabatan'] ?? role()));
$userInitial = function_exists('mb_substr')
    ? mb_strtoupper(mb_substr($userName, 0, 1, 'UTF-8'), 'UTF-8')
    : strtoupper(substr($userName, 0, 1));

// Notifikasi Kedaluwarsa
$notifications = [];
if (isset($pdo) && $pdo instanceof PDO) {
    try {
        $notifications = $pdo->query("
            SELECT Nama_Produk, Tgl_Kedaluwarsa, Sisa_Hari
            FROM v_monitor_kedaluwarsa
            WHERE Sisa_Hari <= 30
            ORDER BY Tgl_Kedaluwarsa ASC
            LIMIT 5
        ")->fetchAll(PDO::FETCH_ASSOC);
    } catch (Throwable $e) {
        $notifications = [];
    }
}
?>
<!doctype html>
<html lang="id">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
  <meta name="theme-color" content="#447F98">
  <title><?= h($pageTitle) ?> | FreezieMart</title>

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Manrope:wght@500;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="assets/css/style.css">

  <script src="https://unpkg.com/lucide@latest"></script>
</head>
<body>

  <!-- Backdrop Mobile -->
  <div class="sidebar-backdrop" data-sidebar-close></div>

  <!-- Sidebar -->
  <aside class="sidebar" id="appSidebar" aria-label="Navigasi utama">
    <div class="sidebar-head">
      <a class="brand" href="dashboard.php">
        <span class="brand-mark">
          <i data-lucide="snowflake"></i>
        </span>
        <span>
          Freezie<span>Mart</span>
          <small>FROZEN FOOD POS</small>
        </span>
      </a>
      <button class="sidebar-close icon-btn" type="button" aria-label="Tutup menu" data-sidebar-close>
        <i data-lucide="x"></i>
      </button>
    </div>

    <div class="store-chip">
      <span class="online-dot"></span>
      <span>
        <b>FreezieMart Store</b>
        <small>Operasional toko</small>
      </span>
      <i data-lucide="chevron-down"></i>
    </div>

    <div class="nav-label">MENU UTAMA</div>

    <nav>
      <?php foreach ($nav as [$url, $ico, $label, $perm]): ?>
        <?php if (can($perm)): ?>
          <a
            class="nav-link <?= $page === $url ? 'active' : '' ?>"
            href="<?= h($url) ?>"
            <?= $page === $url ? 'aria-current="page"' : '' ?>
          >
            <i data-lucide="<?= h($ico) ?>"></i>
            <span><?= h($label) ?></span>
          </a>
        <?php endif; ?>
      <?php endforeach; ?>
    </nav>

    <div class="sidebar-bottom">
      <div class="help-card">
        <span class="help-icon">
          <i data-lucide="headset"></i>
        </span>
        <b>Butuh bantuan?</b>
        <small>Hubungi administrator toko.</small>
      </div>

      <a class="nav-link logout-link" href="logout.php">
        <i data-lucide="log-out"></i>
        <span>Keluar</span>
      </a>
    </div>
  </aside>

  <!-- Main Content -->
  <main class="main">
    <header class="topbar">
      <div class="topbar-left">
        <button
          class="mobile-menu-btn icon-btn"
          type="button"
          aria-label="Buka menu"
          aria-expanded="false"
          aria-controls="appSidebar"
          data-sidebar-toggle
        >
          <i data-lucide="menu"></i>
        </button>

        <div class="crumb">
          <span class="crumb-home">Workspace</span>
          <i data-lucide="chevron-right"></i>
          <b><?= h($pageTitle) ?></b>
        </div>
      </div>

      <div class="top-actions">
        <span class="top-date">
          <i data-lucide="calendar-days"></i>
          <span><?= h(date('d M Y')) ?></span>
        </span>

        <!-- Dropdown Notifikasi -->
        <div class="dropdown-wrap">
          <button
            class="icon-btn dropdown-trigger"
            type="button"
            aria-label="Buka notifikasi"
            aria-expanded="false"
            aria-controls="notificationDropdown"
            data-dropdown-toggle="notificationDropdown"
          >
            <i data-lucide="bell"></i>
            <?php if (count($notifications)): ?>
              <span class="notification-dot"></span>
            <?php endif; ?>
          </button>

          <section class="dropdown-panel notification-dropdown" id="notificationDropdown" hidden>
            <div class="dropdown-heading">
              <b>Notifikasi Persediaan</b>
              <small><?= count($notifications) ?> perlu diperiksa</small>
            </div>

            <?php if ($notifications): ?>
              <?php foreach ($notifications as $notice): ?>
                <div class="notification-item">
                  <span class="notice-icon">
                    <i data-lucide="alert-triangle"></i>
                  </span>
                  <span>
                    <b><?= h($notice['Nama_Produk'] ?? 'Produk') ?></b>
                    <small>
                      <?= (int) ($notice['Sisa_Hari'] ?? 0) < 0 ? 'Sudah melewati' : 'Kedaluwarsa dalam ' . (int) $notice['Sisa_Hari'] . ' hari' ?>
                      · <?= h($notice['Tgl_Kedaluwarsa'] ?? '') ?>
                    </small>
                  </span>
                </div>
              <?php endforeach; ?>
            <?php else: ?>
              <div class="dropdown-empty">
                <i data-lucide="check-circle-2"></i>
                <span>Tidak ada peringatan kedaluwarsa dalam 30 hari.</span>
              </div>
            <?php endif; ?>

            <?php if (can('inventory')): ?>
              <a class="dropdown-footer" href="inventory.php">
                Lihat persediaan <i data-lucide="arrow-up-right"></i>
              </a>
            <?php endif; ?>
          </section>
        </div>

        <!-- Dropdown Profil -->
        <div class="dropdown-wrap">
          <button
            class="user-menu dropdown-trigger"
            type="button"
            aria-expanded="false"
            aria-controls="profileDropdown"
            data-dropdown-toggle="profileDropdown"
          >
            <span class="avatar"><?= h($userInitial ?: 'U') ?></span>
            <span class="user-identity">
              <b><?= h($userName) ?></b>
              <small><?= h($userRole) ?></small>
            </span>
            <i data-lucide="chevron-down" class="profile-chevron"></i>
          </button>

          <section class="dropdown-panel profile-dropdown" id="profileDropdown" hidden>
            <div class="profile-summary">
              <span class="avatar"><?= h($userInitial ?: 'U') ?></span>
              <span>
                <b><?= h($userName) ?></b>
                <small><?= h($userRole) ?></small>
              </span>
            </div>

            <div class="dropdown-divider"></div>

            <?php if (can('users')): ?>
              <a class="profile-option" href="users.php">
                <i data-lucide="users"></i> Manajemen pengguna
              </a>
            <?php endif; ?>

            <a class="profile-option profile-logout" href="logout.php">
              <i data-lucide="log-out"></i> Keluar dari akun
            </a>
          </section>
        </div>
      </div>
    </header>

    <div class="page-content">