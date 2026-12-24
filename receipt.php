<?php
require 'config/database.php';
require 'config/app.php';

require_permission('receipt');

$no = $_GET['no'] ?? '';

$s = $pdo->prepare(
    'SELECT * FROM v_bukti_transaksi WHERE No_Transaksi = ?'
);
$s->execute([$no]);
$rows = $s->fetchAll();

if (!$rows) {
    exit('Transaksi tidak ditemukan.');
}

$first = $rows[0];

$total = (float) $first['Total_Bayar'];
$diterima = (float) $first['Jumlah_Diterima'];
$kembali = (float) $first['Uang_Kembalian'];
$metode = strtoupper((string) $first['Metode_Pembayaran']);
?>

<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Bukti Transaksi - <?= h($no) ?></title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    padding: 30px;
    background: #eef2f4;
    font-family: Arial, sans-serif;
    color: #222;
}

.receipt {
    width: 80mm;
    margin: auto;
    padding: 6mm;
    background: white;
    font-size: 12px;
}

.center {
    text-align: center;
}

.store-name {
    font-size: 21px;
    font-weight: 800;
    margin-bottom: 5px;
}

.subtitle {
    font-size: 11px;
    color: #555;
}

.divider {
    border-top: 1px dashed #333;
    margin: 12px 0;
}

.info {
    font-size: 11px;
    line-height: 1.8;
}

table {
    width: 100%;
    border-collapse: collapse;
    font-size: 11px;
}

td {
    padding: 5px 0;
    vertical-align: top;
}

.item-name {
    font-weight: bold;
}

.right {
    text-align: right;
}

.total-section {
    border-top: 1px dashed #333;
    margin-top: 10px;
    padding-top: 10px;
}

.total-row {
    display: flex;
    justify-content: space-between;
    margin: 7px 0;
}

.grand-total {
    font-size: 16px;
    font-weight: bold;
}

.thankyou {
    text-align: center;
    margin-top: 20px;
    font-size: 11px;
    line-height: 1.6;
}

.actions {
    text-align: center;
    margin: 20px auto;
}

.actions button {
    padding: 12px 25px;
    border: 0;
    border-radius: 8px;
    background: #285d70;
    color: white;
    font-weight: bold;
    cursor: pointer;
}

@media print {
    @page {
        size: 80mm auto;
        margin: 0;
    }

    body {
        padding: 0;
        margin: 0;
        background: white;
    }

    .receipt {
        width: 80mm;
        margin: 0;
        padding: 5mm;
    }

    .actions {
        display: none !important;
    }
}
</style>
</head>

<body>

<div class="receipt">

    <div class="center">
        <div class="receipt-snowflake">
            <i data-lucide="snowflake"></i>
        </div>

        <div class="store-name">FreezieMart</div>
        <div class="subtitle">Frozen Food & Grocery</div>
        <div class="subtitle">Terima kasih telah berbelanja!</div>
    </div>

    <div class="divider"></div>

    <div class="info">
        No. Transaksi : <?= h($no) ?><br>
        Tanggal : <?= h($first['Tgl_Transaksi']) ?><br>
        Jam : <?= h($first['Jam']) ?>
    </div>

    <div class="divider"></div>

    <table>
        <?php foreach ($rows as $r): ?>
        <tr>
            <td colspan="2" class="item-name">
                <?= h($r['Nama_Produk']) ?>
            </td>
        </tr>
        <tr>
            <td>
                <?= h($r['Qty']) ?> x
                Rp <?= number_format($r['Harga_Satuan'], 0, ',', '.') ?>
            </td>
            <td class="right">
                Rp <?= number_format($r['Subtotal_Item'], 0, ',', '.') ?>
            </td>
        </tr>
        <?php endforeach; ?>
    </table>

    <div class="total-section">

        <div class="total-row">
            <span>Total</span>
            <span>Rp <?= number_format($total, 0, ',', '.') ?></span>
        </div>

        <div class="total-row">
            <span>Metode</span>
            <span><?= h($first['Metode_Pembayaran']) ?></span>
        </div>

        <?php if ($metode === 'TUNAI'): ?>
        <div class="total-row">
            <span>Diterima</span>
            <span>Rp <?= number_format($diterima, 0, ',', '.') ?></span>
        </div>

        <div class="total-row">
            <span>Kembalian</span>
            <span>Rp <?= number_format($kembali, 0, ',', '.') ?></span>
        </div>
        <?php endif; ?>

        <div class="divider"></div>

        <div class="total-row grand-total">
            <span>TOTAL BAYAR</span>
            <span>Rp <?= number_format($total, 0, ',', '.') ?></span>
        </div>

    </div>

    <div class="divider"></div>

    <div class="thankyou">
        *** TERIMA KASIH ***<br>
        Selamat menikmati produk kami.<br>
        Simpan struk ini sebagai bukti transaksi.
    </div>

</div>

<div class="actions">
    <button onclick="window.print()">Cetak Struk</button>
    <button onclick="history.back()">Kembali</button>
</div>

<!-- Library ikon Lucide -->
<script src="https://unpkg.com/lucide@latest"></script>
<script>
    lucide.createIcons();
</script>

</body>
</html>
