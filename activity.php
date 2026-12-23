<?php
require 'config/database.php';
require 'config/app.php';

require_permission('activity');

$rows = $pdo->query('SELECT * FROM Log_Aktivitas ORDER BY Waktu_Aktivitas DESC LIMIT 300')->fetchAll();

require 'includes/header.php';
?>

<h2>Audit Aktivitas</h2>

<section class="panel">
  <div class="table-wrap">
    <table>
      <thead>
        <tr>
          <th>Waktu</th>
          <th>Jenis</th>
          <th>ID</th>
          <th>Aktivitas</th>
          <th>Detail</th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($rows as $r): ?>
          <tr>
            <td><?= h($r['Waktu_Aktivitas']) ?></td>
            <td><?= h($r['Jenis_Pengguna']) ?></td>
            <td><?= h($r['ID_Pengguna']) ?></td>
            <td><?= h($r['Aktivitas']) ?></td>
            <td><?= h($r['Detail_Aktivitas']) ?></td>
          </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</section>

<?php require 'includes/footer.php'; ?>