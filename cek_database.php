
<?php

require_once __DIR__ . '/config/database.php';

echo "<h2>Koneksi Database FreezieMart</h2>";

try {
    echo "<p style='color:green'>Koneksi database BERHASIL!</p>";

    $dbName = $pdo->query("SELECT DATABASE()")->fetchColumn();

    echo "<p>Database aktif: " . htmlspecialchars($dbName) . "</p>";

    $tables = $pdo->query("SHOW TABLES")->fetchAll(PDO::FETCH_COLUMN);

    echo "<h3>Daftar tabel:</h3>";

    echo "<ol>";
    foreach ($tables as $table) {
        echo "<li>" . htmlspecialchars($table) . "</li>";
    }
    echo "</ol>";

    echo "<p>Total tabel: " . count($tables) . "</p>";

} catch (PDOException $e) {
    echo "<p style='color:red'>Database error:</p>";
    echo htmlspecialchars($e->getMessage());
}
