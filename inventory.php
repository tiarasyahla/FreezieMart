<?php
require 'config/database.php';
require 'config/app.php';

require_permission('inventory');

// Fungsi bantu untuk menampilkan tabel dinamis
function table($rows) {
    if (!$rows) {
        echo '<p>Belum ada data.</p>';
        return;
    }

    echo '<div class="table-wrap">';
    echo '<table>';

    // Header tabel
    echo '<thead><tr>';
    foreach (array_keys($rows[0]) as $k) {
        echo '<th>' . h($k) . '</th>';
    }
    echo '</tr></thead>';

    // Isi tabel
    echo '<tbody>';
    foreach ($rows as $r) {
        echo '<tr>';
        foreach ($r as $v) {
            echo '<td>' . h($v) . '</td>';
        }
        echo '</tr>';
    }
    echo '</tbody>';

    echo '</table>';
    echo '</div>';
}

// Ambil data persediaan
$loc = $pdo->query('SELECT * FROM v_lokasi_persediaan')->fetchAll();
$exp = $pdo->query('SELECT * FROM v_monitor_kedaluwarsa ORDER BY Sisa_Hari')->fetchAll();
$low = $pdo->query('SELECT * FROM v_peringatan_stok')->fetchAll();

require 'includes/header.php';
?>

<h2>Persediaan &amp; Lokasi</h2>

<section class="panel">
  <h3>Lokasi Persediaan</h3>
  <?php table($loc); ?>

  <h3>Stok Minimum</h3>
  <?php table($low); ?>

  <h3>Pemantauan Kedaluwarsa</h3>
  <?php table($exp); ?>
</section>

<?php require 'includes/footer.php'; ?>