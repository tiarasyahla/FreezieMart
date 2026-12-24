
<?php
require 'config/database.php';
require 'config/app.php';

header('Content-Type: application/json; charset=utf-8');

function qris_response(int $status, array $data): void
{
    http_response_code($status);
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit;
}

/**
 * Mengurangi stok pajang terlebih dahulu,
 * kemudian mengambil kekurangannya dari stok gudang.
 */
function deduct_qris_stock(
    PDO $pdo,
    string $code,
    int $qty,
    string $productName
): void {
    $remaining = $qty;

    // Ambil stok pajang.
    $stmt = $pdo->prepare(
        'SELECT ID_Lokasi_Pajang, Stok_di_Pajang
         FROM Stok_Pajang
         WHERE Kode_Produk = ?
           AND Stok_di_Pajang > 0
         ORDER BY Stok_di_Pajang DESC
         FOR UPDATE'
    );

    $stmt->execute([$code]);

    foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $stock) {
        if ($remaining <= 0) {
            break;
        }

        $take = min(
            $remaining,
            (int)$stock['Stok_di_Pajang']
        );

        $update = $pdo->prepare(
            'UPDATE Stok_Pajang
             SET Stok_di_Pajang = Stok_di_Pajang - ?
             WHERE Kode_Produk = ?
               AND ID_Lokasi_Pajang = ?
               AND Stok_di_Pajang >= ?'
        );

        $update->execute([
            $take,
            $code,
            $stock['ID_Lokasi_Pajang'],
            $take
        ]);

        if ($update->rowCount() !== 1) {
            throw new RuntimeException(
                'Stok pajang berubah. Silakan periksa stok.'
            );
        }

        $remaining -= $take;
    }

    // Jika stok pajang tidak cukup, ambil dari gudang.
    if ($remaining > 0) {
        $stmt = $pdo->prepare(
            'SELECT ID_Gudang, Stok_di_Gudang
             FROM Stok_Gudang
             WHERE Kode_Produk = ?
               AND Stok_di_Gudang > 0
             ORDER BY Stok_di_Gudang DESC
             FOR UPDATE'
        );

        $stmt->execute([$code]);

        foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $stock) {
            if ($remaining <= 0) {
                break;
            }

            $take = min(
                $remaining,
                (int)$stock['Stok_di_Gudang']
            );

            $update = $pdo->prepare(
                'UPDATE Stok_Gudang
                 SET Stok_di_Gudang = Stok_di_Gudang - ?
                 WHERE Kode_Produk = ?
                   AND ID_Gudang = ?
                   AND Stok_di_Gudang >= ?'
            );

            $update->execute([
                $take,
                $code,
                $stock['ID_Gudang'],
                $take
            ]);

            if ($update->rowCount() !== 1) {
                throw new RuntimeException(
                    'Stok gudang berubah. Silakan periksa stok.'
                );
            }

            $remaining -= $take;
        }
    }

    if ($remaining > 0) {
        throw new RuntimeException(
            'Stok ' . $productName .
            ' tidak mencukupi. Pembayaran belum dapat diselesaikan.'
        );
    }
}

// Pastikan request menggunakan POST.
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    qris_response(405, [
        'success' => false,
        'message' => 'Metode tidak diizinkan.'
    ]);
}

// Periksa login dan hak akses.
if (!logged_in() || !can('pos')) {
    qris_response(403, [
        'success' => false,
        'message' => 'Anda tidak memiliki akses POS.'
    ]);
}

// Periksa CSRF.
$csrf = (string)($_POST['csrf'] ?? '');

if (
    empty($_SESSION['csrf']) ||
    !hash_equals((string)$_SESSION['csrf'], $csrf)
) {
    qris_response(419, [
        'success' => false,
        'message' => 'Sesi formulir kedaluwarsa. Muat ulang halaman.'
    ]);
}

// Ambil nomor transaksi.
$transactionId = trim(
    (string)($_POST['transaction_id'] ?? '')
);

if ($transactionId === '') {
    qris_response(422, [
        'success' => false,
        'message' => 'Nomor transaksi tidak valid.'
    ]);
}

try {
    $pdo->beginTransaction();

    // Kunci transaksi dan pembayaran.
    $stmt = $pdo->prepare(
        'SELECT
            t.No_Transaksi,
            t.Total_Bayar,
            p.ID_Pembayaran,
            p.Status_Pembayaran,
            p.Metode_Pembayaran,
            p.Waktu_Kadaluarsa
         FROM Transaksi t
         INNER JOIN Pembayaran p
            ON p.ID_Pembayaran = t.ID_Pembayaran
         WHERE t.No_Transaksi = ?
         FOR UPDATE'
    );

    $stmt->execute([$transactionId]);

    $transaction = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$transaction) {
        throw new RuntimeException(
            'Transaksi tidak ditemukan.'
        );
    }

    // Pastikan metode pembayaran QRIS.
    if ($transaction['Metode_Pembayaran'] !== 'QRIS') {
        throw new RuntimeException(
            'Transaksi ini bukan pembayaran QRIS.'
        );
    }

    // Pastikan belum pernah diverifikasi.
    if ($transaction['Status_Pembayaran'] !== 'MENUNGGU_VERIFIKASI') {
        throw new RuntimeException(
            'Pembayaran sudah diverifikasi atau tidak lagi menunggu.'
        );
    }

    // Pastikan waktu QRIS sudah selesai menggunakan jam database.
    $timeCheck = $pdo->prepare(
        'SELECT Waktu_Kadaluarsa <= NOW()
         FROM Pembayaran
         WHERE ID_Pembayaran = ?'
    );

    $timeCheck->execute([
        $transaction['ID_Pembayaran']
    ]);

    if ((int)$timeCheck->fetchColumn() !== 1) {
        throw new RuntimeException(
            'Timer belum selesai. Tunggu sampai 10 detik.'
        );
    }

    // Ambil detail produk transaksi.
    $detail = $pdo->prepare(
        'SELECT
            d.Kode_Produk,
            d.Qty,
            pr.Nama_Produk
         FROM Detail_Transaksi d
         INNER JOIN Produk pr
            ON pr.Kode_Produk = d.Kode_Produk
         WHERE d.No_Transaksi = ?'
    );

    $detail->execute([$transactionId]);

    $items = $detail->fetchAll(PDO::FETCH_ASSOC);

    if (!$items) {
        throw new RuntimeException(
            'Detail transaksi tidak ditemukan.'
        );
    }

    // Kurangi stok setelah pembayaran diverifikasi.
    foreach ($items as $item) {
        deduct_qris_stock(
            $pdo,
            $item['Kode_Produk'],
            (int)$item['Qty'],
            $item['Nama_Produk']
        );
    }

    // Ubah status pembayaran menjadi berhasil.
    $update = $pdo->prepare(
        'UPDATE Pembayaran
         SET Status_Pembayaran = ?,
             Jumlah_Diterima = ?,
             Uang_Kembalian = 0
         WHERE ID_Pembayaran = ?
           AND Status_Pembayaran = ?'
    );

    $update->execute([
        'BERHASIL',
        $transaction['Total_Bayar'],
        $transaction['ID_Pembayaran'],
        'MENUNGGU_VERIFIKASI'
    ]);

    if ($update->rowCount() !== 1) {
        throw new RuntimeException(
            'Pembayaran sudah diproses sebelumnya.'
        );
    }

    // Catat aktivitas.
    log_activity(
        $pdo,
        'VERIFIKASI_QRIS',
        'Pembayaran QRIS transaksi ' .
        $transactionId .
        ' berhasil diverifikasi.'
    );

    // Simpan perubahan database.
    $pdo->commit();

    qris_response(200, [
        'success' => true,
        'message' => 'Pembayaran QRIS berhasil diverifikasi.',
        'transaction_id' => $transactionId,
        'change' => 0
    ]);

} catch (Throwable $e) {

    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }

    $message = $e instanceof PDOException
        ? 'Verifikasi gagal. Periksa database.'
        : $e->getMessage();

    error_log(
        'FreezieMart QRIS: ' . $e->getMessage()
    );

    qris_response(422, [
        'success' => false,
        'message' => $message
    ]);
}
