<?php
require 'config/database.php';
require 'config/app.php';

require_permission('products');

$q = trim($_GET['q'] ?? '');
$rows = [];

if ($q !== '') {
    $s = $pdo->prepare('CALL sp_cari_produk(?)');
    $s->execute([$q]);
    $rows = $s->fetchAll();
    $s->closeCursor();
} else {
    $rows = $pdo->query('SELECT * FROM v_katalog_produk ORDER BY Nama_Produk')->fetchAll();
}

function product_image($r) {
    $s = strtolower(($r['Nama_Produk'] ?? '') . ' ' . ($r['Nama_Kategori'] ?? ''));

    $images = [
        'nugget'  => 'https://images.unsplash.com/photo-1562967914-608f82629710?w=640&h=420&fit=crop',
        'sosis'   => 'https://images.unsplash.com/photo-1544025162-d76694265947?w=640&h=420&fit=crop',
        'seafood' => 'https://images.unsplash.com/photo-1559737558-2f5a35f4523b?w=640&h=420&fit=crop',
        'ikan'    => 'https://images.unsplash.com/photo-1510130387422-82bed34b37e1?w=640&h=420&fit=crop',
        'suki'    => 'https://images.unsplash.com/photo-1563245372-f21724e3856d?w=640&h=420&fit=crop',
        'ayam'    => 'https://images.unsplash.com/photo-1604503468506-a8da13d82791?w=640&h=420&fit=crop',
    ];

    foreach ($images as $key => $url) {
        if (str_contains($s, $key)) {
            return $url;
        }
    }

    return 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=640&h=420&fit=crop';
}

require 'includes/header.php';
?>

<!-- Page Heading -->
<div class="page-heading">
  <div>
    <div class="eyebrow">MASTER DATA</div>
    <h1>Katalog Produk</h1>
    <p>Temukan dan pantau produk frozen food yang tersedia di toko.</p>
  </div>
  <a class="primary-btn" href="pos.php">
    <i data-lucide="shopping-cart"></i> Buka Kasir
  </a>
</div>

<!-- Katalog Panel -->
<section class="panel">
  <form class="catalog-tools" method="get">
    <label class="searchbox">
      <i data-lucide="search"></i>
      <input
        type="search"
        name="q"
        value="<?= h($q) ?>"
        placeholder="Cari nama produk, merek, varian, kategori..."
      >
    </label>
    <button class="soft-btn" type="submit">
      <i data-lucide="search"></i> Cari Produk
    </button>
    <?php if ($q !== ''): ?>
      <a class="soft-btn" href="products.php">Reset</a>
    <?php endif; ?>
  </form>

  <div class="panel-head">
    <div>
      <h3>Semua Produk</h3>
      <p><?= count($rows) ?> produk ditemukan</p>
    </div>
    <span class="pill">Katalog aktif</span>
  </div>

  <?php if ($rows): ?>
    <div class="catalog-grid">
      <?php foreach ($rows as $r): ?>
        <?php
        $stock = (int) $r['Total_Stok'];
        $img   = product_image($r);
        ?>
        <article class="product-card">
          <div class="product-photo">
            <img loading="lazy" src="<?= h($img) ?>" alt="<?= h($r['Nama_Produk']) ?>">
            <span class="stock-badge"><?= $stock ?> stok</span>
          </div>

          <div class="product-info">
            <div class="product-category"><?= h($r['Nama_Kategori'] ?? 'Frozen Food') ?></div>
            <h3><?= h($r['Nama_Produk']) ?></h3>
            <div class="product-meta"><?= h($r['Merek'] ?? '') ?> <?= h($r['Varian'] ?? '') ?></div>

            <div class="product-price-row">
              <span class="product-price">
                Rp <?= number_format((float) $r['Harga_Jual'], 0, ',', '.') ?>
              </span>
              <a
                class="add-product"
                href="pos.php?produk=<?= urlencode($r['Kode_Produk']) ?>"
                title="Tambah ke transaksi"
              >
                <i data-lucide="plus"></i>
              </a>
            </div>
          </div>
        </article>
      <?php endforeach; ?>
    </div>
  <?php else: ?>
    <div class="empty-state">Produk tidak ditemukan. Coba kata kunci lain.</div>
  <?php endif; ?>
</section>

<?php require 'includes/footer.php'; ?>