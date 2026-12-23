<?php
require 'config/database.php';
require 'config/app.php';

require_login();

function scalar($pdo, $sql) {
    try {
        return $pdo->query($sql)->fetchColumn() ?: 0;
    } catch (Throwable $e) {
        return 0;
    }
}

// Ringkasan Statistik Hari Ini
$today    = scalar($pdo, "SELECT COALESCE(SUM(Total_Bayar), 0) FROM Transaksi WHERE Tgl_Transaksi = CURDATE()");
$orders   = scalar($pdo, "SELECT COUNT(*) FROM Transaksi WHERE Tgl_Transaksi = CURDATE()");
$items    = scalar($pdo, "SELECT COALESCE(SUM(dt.Qty), 0) FROM Detail_Transaksi dt JOIN Transaksi t ON t.No_Transaksi = dt.No_Transaksi WHERE t.Tgl_Transaksi = CURDATE()");
$products = scalar($pdo, "SELECT COUNT(*) FROM Produk");
$stock    = scalar($pdo, "SELECT COALESCE(SUM(Total_Stok), 0) FROM v_katalog_produk");
$profit   = scalar($pdo, "SELECT COALESCE(SUM(Laba_Kotor), 0) FROM v_analisis_keuntungan WHERE Tgl_Transaksi = CURDATE()");

// Data Tabel & Daftar
$best   = $pdo->query("
    SELECT * 
    FROM v_produk_terlaris 
    ORDER BY Total_Terjual DESC LIMIT 5
")->fetchAll();
$recent = $pdo->query("
    SELECT * 
    FROM v_ringkasan_pos 
    ORDER BY Tgl_Transaksi DESC, Jam DESC LIMIT 6
")->fetchAll();
$expiry = $pdo->query("
    SELECT *
    FROM v_monitor_kedaluwarsa
    WHERE Sisa_Hari <= 30
    ORDER BY Tgl_Kedaluwarsa ASC
    LIMIT 5
")->fetchAll();

// Data Grafik Penjualan 7 Hari Terakhir
$week = [];
for ($i = 6; $i >= 0; $i--) {
    $d = date('Y-m-d', strtotime("-$i days"));
    $s = $pdo->prepare('SELECT COALESCE(SUM(Total_Bayar), 0) FROM Transaksi WHERE Tgl_Transaksi = ?');
    $s->execute([$d]);
    $week[] = [
        'day'   => date('D', strtotime($d)),
        'value' => (float) $s->fetchColumn(),
    ];
}
$max = max(1, ...array_column($week, 'value'));

require 'includes/header.php';
?>

<!-- Page Heading -->
<div class="page-heading">
  <div>
    <div class="eyebrow">RINGKASAN TOKO</div>
    <h1>Dashboard</h1>
    <p>Selamat datang kembali, <?= h($_SESSION['user']['nama']) ?>. Berikut ringkasan operasional FreezieMart.</p>
  </div>
  <a class="primary-btn" href="pos.php">
    <i data-lucide="plus"></i> Transaksi Baru
  </a>
</div>

<!-- Stats Grid -->
<div class="stats-grid">
  <div class="stat-card">
    <div class="stat-top">
      <span class="stat-label">Penjualan Hari Ini</span>
      <span class="stat-icon"><i data-lucide="wallet"></i></span>
    </div>
    <div class="stat-value">Rp <?= number_format((float) $today, 0, ',', '.') ?></div>
    <div class="stat-foot">Total omzet pada hari ini</div>
  </div>

  <div class="stat-card">
    <div class="stat-top">
      <span class="stat-label">Transaksi Hari Ini</span>
      <span class="stat-icon"><i data-lucide="receipt"></i></span>
    </div>
    <div class="stat-value"><?= number_format((int) $orders, 0, ',', '.') ?></div>
    <div class="stat-foot">Transaksi berhasil tercatat</div>
  </div>

  <div class="stat-card">
    <div class="stat-top">
      <span class="stat-label">Produk Terjual</span>
      <span class="stat-icon"><i data-lucide="shopping-basket"></i></span>
    </div>
    <div class="stat-value"><?= number_format((int) $items, 0, ',', '.') ?></div>
    <div class="stat-foot">Total kuantitas hari ini</div>
  </div>

  <div class="stat-card">
    <div class="stat-top">
      <span class="stat-label">Estimasi Laba Kotor</span>
      <span class="stat-icon"><i data-lucide="trending-up"></i></span>
    </div>
    <div class="stat-value">Rp <?= number_format((float) $profit, 0, ',', '.') ?></div>
    <div class="stat-foot">Berdasarkan harga beli dan jual</div>
  </div>
</div>

<!-- Chart & Top Products -->
<div class="dashboard-grid">
  <section class="panel">
    <div class="panel-head">
      <div>
        <h3>Analitik Penjualan</h3>
        <p>Performa omzet selama 7 hari terakhir</p>
      </div>
      <span class="pill">7 hari</span>
    </div>

    <div class="chart-area">
      <?php foreach ($week as $w): ?>
        <?php $height = $w['value'] > 0 ? max(5, ($w['value'] / $max) * 78) : 3; ?>
        <div class="bar-col">
          <div class="bar" style="height: <?= $height ?>%">
            <span><?= number_format($w['value'] / 1000, 0) ?>k</span>
          </div>
          <div class="bar-day"><?= h($w['day']) ?></div>
        </div>
      <?php endforeach; ?>
    </div>

    <div class="quick-grid" style="margin-top: 17px;">
      <a class="quick-item" href="products.php">
        <span><i data-lucide="package"></i></span>
        <?= $products ?> Produk
      </a>
      <a class="quick-item" href="inventory.php">
        <span><i data-lucide="boxes"></i></span>
        <?= number_format((int) $stock) ?> Stok Unit
      </a>
      <a class="quick-item" href="reports.php">
        <span><i data-lucide="chart-no-axes-combined"></i></span>
        Lihat Laporan
      </a>
    </div>
  </section>

  <section class="panel">
    <div class="panel-head">
      <div>
        <h3>Produk Terlaris</h3>
        <p>Produk dengan penjualan tertinggi</p>
      </div>
      <a class="panel-link" href="reports.php">Lihat semua</a>
    </div>

    <?php if ($best): ?>
      <?php foreach ($best as $i => $b): ?>
        <div class="product-mini">
          <img
            src="<?= h($i % 2 ? 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=120&h=120&fit=crop' : 'https://images.unsplash.com/photo-1562802378-063ec186a863?w=120&h=120&fit=crop') ?>"
            alt="Produk frozen food"
          >
          <div>
            <b><?= h($b['Nama_Produk']) ?></b>
            <small><?= number_format((int) $b['Total_Terjual']) ?> unit terjual</small>
          </div>
          <strong>#<?= $i + 1 ?></strong>
        </div>
      <?php endforeach; ?>
    <?php else: ?>
      <div class="empty-state">Belum ada data penjualan produk.</div>
    <?php endif; ?>
  </section>
</div>

<!-- Recent Transactions & Expiry Alerts -->
<div class="dashboard-grid">
  <section class="panel">
    <div class="panel-head">
      <div>
        <h3>Transaksi Terbaru</h3>
        <p>Aktivitas penjualan terakhir</p>
      </div>
      <a class="panel-link" href="transactions.php">Semua transaksi</a>
    </div>

    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th>No. Transaksi</th>
            <th>Pelanggan</th>
            <th>Kasir</th>
            <th>Total</th>
            <th>Status</th>
          </tr>
        </thead>
        <tbody>
          <?php if ($recent): ?>
            <?php foreach ($recent as $r): ?>
              <tr>
                <td><b><?= h($r['No_Transaksi']) ?></b></td>
                <td><?= h($r['Nama_Pelanggan'] ?: 'Umum') ?></td>
                <td><?= h($r['Nama_Pegawai'] ?: '-') ?></td>
                <td>Rp <?= number_format((float) $r['Total_Bayar'], 0, ',', '.') ?></td>
                <td>
                  <span class="pill"><?= h($r['Status_Pembayaran'] ?: 'Tercatat') ?></span>
                </td>
              </tr>
            <?php endforeach; ?>
          <?php else: ?>
            <tr>
              <td colspan="5" class="muted">Belum ada transaksi yang tercatat.</td>
            </tr>
          <?php endif; ?>
        </tbody>
      </table>
    </div>
  </section>

  <section class="panel">
    <div class="panel-head">
      <div>
        <h3>Perhatian Kedaluwarsa</h3>
        <p>Produk yang perlu diperiksa</p>
      </div>
      <a class="panel-link" href="inventory.php">Persediaan</a>
    </div>

    <div class="alert-list">
      <?php if ($expiry): ?>
        <?php foreach ($expiry as $e): ?>
          <div class="alert-row">
            <i data-lucide="alert-triangle"></i>
            <div>
              <b><?= h($e['Nama_Produk']) ?></b>
              <small><?= h($e['Status_Kedaluwarsa']) ?> · <?= h($e['Tgl_Kedaluwarsa']) ?></small>
            </div>
          </div>
        <?php endforeach; ?>
      <?php else: ?>
        <div class="empty-state">Tidak ada produk yang mendekati kedaluwarsa.</div>
      <?php endif; ?>
    </div>
  </section>
</div>

<?php require 'includes/footer.php'; ?>