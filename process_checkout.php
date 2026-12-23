<?php
require 'config/database.php';
require 'config/app.php';

header('Content-Type: application/json; charset=utf-8');

function json_response(int $status, array $data): never {
    http_response_code($status);
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_response(405, ['success'=>false,'message'=>'Metode tidak diizinkan.']);
if (!logged_in() || !can('pos')) json_response(403, ['success'=>false,'message'=>'Anda tidak memiliki akses POS.']);

$csrf = (string)($_POST['csrf'] ?? '');
if (empty($_SESSION['csrf']) || !hash_equals((string)$_SESSION['csrf'], $csrf)) {
    json_response(419, ['success'=>false,'message'=>'Sesi formulir kedaluwarsa. Muat ulang halaman.']);
}

$payload = json_decode((string)($_POST['cart'] ?? ''), true);
$method = strtoupper(trim((string)($_POST['payment'] ?? '')));
$customerId = trim((string)($_POST['customer'] ?? ''));
$received = (float)($_POST['received'] ?? 0);
$allowedMethods = ['TUNAI','QRIS','TRANSFER','DEBIT'];
if (!is_array($payload) || !$payload || !in_array($method, $allowedMethods, true)) {
    json_response(422, ['success'=>false,'message'=>'Data keranjang atau metode pembayaran tidak valid.']);
}

$user = $_SESSION['user'];
if (($user['jenis'] ?? '') !== 'PEGAWAI') {
    json_response(422, ['success'=>false,'message'=>'Akun admin tidak memiliki identitas pegawai untuk dicatat sebagai kasir. Silakan gunakan akun pegawai/kasir.']);
}
$employeeId = (string)$user['id'];

try {
    $pdo->beginTransaction();

    // Ambil ulang harga dan stok dari database; jangan percaya nilai dari browser.
    $getProduct = $pdo->prepare('SELECT Kode_Produk, Nama_Produk, Harga_Jual FROM Produk WHERE Kode_Produk = ? FOR UPDATE');
    $items = [];
    $subtotal = 0.0;
    foreach ($payload as $line) {
        $code = trim((string)($line['code'] ?? ''));
        $qty = filter_var($line['qty'] ?? null, FILTER_VALIDATE_INT);
        if ($code === '' || $qty === false || $qty < 1 || $qty > 999) throw new RuntimeException('Jumlah atau kode produk tidak valid.');
        $getProduct->execute([$code]);
        $product = $getProduct->fetch();
        if (!$product) throw new RuntimeException('Salah satu produk tidak ditemukan: '.$code);
        $price = (float)$product['Harga_Jual'];
        $lineTotal = $price * $qty;
        $subtotal += $lineTotal;
        $items[] = ['code'=>$code,'name'=>$product['Nama_Produk'],'qty'=>$qty,'price'=>$price,'subtotal'=>$lineTotal];
    }

    if ($customerId !== '') {
        $checkCustomer = $pdo->prepare('SELECT ID_Pelanggan FROM Pelanggan WHERE ID_Pelanggan = ?');
        $checkCustomer->execute([$customerId]);
        if (!$checkCustomer->fetch()) throw new RuntimeException('Data pelanggan tidak ditemukan.');
    } else { $customerId = null; }

    $total = round($subtotal, 2);
    if ($method === 'TUNAI' && $received < $total) throw new RuntimeException('Uang yang diterima masih kurang dari total pembayaran.');
    if ($method !== 'TUNAI') $received = $total;

    // Kunci dan kurangi stok pajang terlebih dahulu, lalu stok gudang.
    foreach ($items as $item) {
        $remaining = $item['qty'];
        $q = $pdo->prepare('SELECT ID_Lokasi_Pajang, Stok_di_Pajang FROM Stok_Pajang WHERE Kode_Produk = ? AND Stok_di_Pajang > 0 ORDER BY Stok_di_Pajang DESC FOR UPDATE');
        $q->execute([$item['code']]);
        foreach ($q->fetchAll() as $stock) {
            if ($remaining <= 0) break;
            $take = min($remaining, (int)$stock['Stok_di_Pajang']);
            $u = $pdo->prepare('UPDATE Stok_Pajang SET Stok_di_Pajang = Stok_di_Pajang - ? WHERE Kode_Produk = ? AND ID_Lokasi_Pajang = ? AND Stok_di_Pajang >= ?');
            $u->execute([$take, $item['code'], $stock['ID_Lokasi_Pajang'], $take]);
            if ($u->rowCount() !== 1) throw new RuntimeException('Stok pajang berubah. Silakan ulangi checkout.');
            $remaining -= $take;
        }
        if ($remaining > 0) {
            $q = $pdo->prepare('SELECT ID_Gudang, Stok_di_Gudang FROM Stok_Gudang WHERE Kode_Produk = ? AND Stok_di_Gudang > 0 ORDER BY Stok_di_Gudang DESC FOR UPDATE');
            $q->execute([$item['code']]);
            foreach ($q->fetchAll() as $stock) {
                if ($remaining <= 0) break;
                $take = min($remaining, (int)$stock['Stok_di_Gudang']);
                $u = $pdo->prepare('UPDATE Stok_Gudang SET Stok_di_Gudang = Stok_di_Gudang - ? WHERE Kode_Produk = ? AND ID_Gudang = ? AND Stok_di_Gudang >= ?');
                $u->execute([$take, $item['code'], $stock['ID_Gudang'], $take]);
                if ($u->rowCount() !== 1) throw new RuntimeException('Stok gudang berubah. Silakan ulangi checkout.');
                $remaining -= $take;
            }
        }
        if ($remaining > 0) throw new RuntimeException('Stok '.$item['name'].' tidak mencukupi. Checkout dibatalkan.');
    }

    // Kode unik pendek sesuai panjang ID transaksi/pembayaran pada rancangan FreezieMart.
    $makeId = function(string $prefix, string $table, string $column) use ($pdo): string {
        for ($i=0; $i<20; $i++) {
            $id = $prefix . strtoupper(bin2hex(random_bytes(2))) . random_int(0,9);
            $s = $pdo->prepare("SELECT 1 FROM `$table` WHERE `$column` = ?");
            $s->execute([$id]);
            if (!$s->fetchColumn()) return $id;
        }
        throw new RuntimeException('Tidak dapat membuat nomor transaksi unik.');
    };
    $paymentId = $makeId('P', 'Pembayaran', 'ID_Pembayaran');
    $transactionId = $makeId('T', 'Transaksi', 'No_Transaksi');
    $change = max(0, $received - $total);

    $pay = $pdo->prepare('INSERT INTO Pembayaran (ID_Pembayaran, Metode_Pembayaran, Jumlah_Diterima, Uang_Kembalian, Status_Pembayaran) VALUES (?, ?, ?, ?, ?)');
    $pay->execute([$paymentId, $method, $received, $change, 'BERHASIL']);

    $sale = $pdo->prepare('INSERT INTO Transaksi (No_Transaksi, Tgl_Transaksi, Jam, ID_Pegawai, ID_Pelanggan, Total_Belanja, Diskon_Persen, Diskon_Rp, Total_Bayar, ID_Pembayaran) VALUES (?, CURDATE(), CURTIME(), ?, ?, ?, 0, 0, ?, ?)');
    $sale->execute([$transactionId, $employeeId, $customerId, $subtotal, $total, $paymentId]);

    $detail = $pdo->prepare('INSERT INTO Detail_Transaksi (No_Transaksi, Kode_Produk, Qty, Harga_Satuan, Subtotal_Item) VALUES (?, ?, ?, ?, ?)');
    foreach ($items as $item) $detail->execute([$transactionId, $item['code'], $item['qty'], $item['price'], $item['subtotal']]);

    log_activity($pdo, 'TRANSAKSI_POS', 'Transaksi '.$transactionId.'; total Rp '.number_format($total,0,',','.'));
    $pdo->commit();
    json_response(200, ['success'=>true,'message'=>'Pembayaran berhasil dan transaksi tersimpan.','transaction_id'=>$transactionId,'change'=>$change]);
} catch (Throwable $e) {
    if ($pdo->inTransaction()) $pdo->rollBack();
    $message = $e instanceof PDOException ? 'Transaksi gagal disimpan. Periksa struktur tabel dan relasi database.' : $e->getMessage();
    error_log('FreezieMart checkout: '.$e->getMessage());
    json_response(422, ['success'=>false,'message'=>$message]);
}
