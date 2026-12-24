<?php
require 'config/database.php';
require 'config/app.php';

/* =========================================================
   VERIFIKASI QRIS - DIGABUNG DI pos.php
   ========================================================= */
function pos_qris_response(int $status, array $data): void
{
    http_response_code($status);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit;
}

/**
 * Mengurangi stok pajang terlebih dahulu, lalu stok gudang.
 * Dipanggil saat pembayaran QRIS berhasil diverifikasi.
 */
function pos_deduct_qris_stock(PDO $pdo, string $code, int $qty, string $productName): void
{
    $remaining = $qty;

    $stmt = $pdo->prepare(
        'SELECT ID_Lokasi_Pajang, Stok_di_Pajang
         FROM Stok_Pajang
         WHERE Kode_Produk = ? AND Stok_di_Pajang > 0
         ORDER BY Stok_di_Pajang DESC
         FOR UPDATE'
    );
    $stmt->execute([$code]);

    foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $stock) {
        if ($remaining <= 0) {
            break;
        }

        $take = min($remaining, (int)$stock['Stok_di_Pajang']);
        $update = $pdo->prepare(
            'UPDATE Stok_Pajang
             SET Stok_di_Pajang = Stok_di_Pajang - ?
             WHERE Kode_Produk = ?
               AND ID_Lokasi_Pajang = ?
               AND Stok_di_Pajang >= ?'
        );
        $update->execute([$take, $code, $stock['ID_Lokasi_Pajang'], $take]);

        if ($update->rowCount() !== 1) {
            throw new RuntimeException('Stok pajang berubah. Silakan periksa stok.');
        }

        $remaining -= $take;
    }

    if ($remaining > 0) {
        $stmt = $pdo->prepare(
            'SELECT ID_Gudang, Stok_di_Gudang
             FROM Stok_Gudang
             WHERE Kode_Produk = ? AND Stok_di_Gudang > 0
             ORDER BY Stok_di_Gudang DESC
             FOR UPDATE'
        );
        $stmt->execute([$code]);

        foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $stock) {
            if ($remaining <= 0) {
                break;
            }

            $take = min($remaining, (int)$stock['Stok_di_Gudang']);
            $update = $pdo->prepare(
                'UPDATE Stok_Gudang
                 SET Stok_di_Gudang = Stok_di_Gudang - ?
                 WHERE Kode_Produk = ?
                   AND ID_Gudang = ?
                   AND Stok_di_Gudang >= ?'
            );
            $update->execute([$take, $code, $stock['ID_Gudang'], $take]);

            if ($update->rowCount() !== 1) {
                throw new RuntimeException('Stok gudang berubah. Silakan periksa stok.');
            }

            $remaining -= $take;
        }
    }

    if ($remaining > 0) {
        throw new RuntimeException(
            'Stok ' . $productName . ' tidak mencukupi. Pembayaran belum dapat diselesaikan.'
        );
    }
}

/* Tangani request AJAX verifikasi sebelum HTML halaman POS dimuat. */
if (
    $_SERVER['REQUEST_METHOD'] === 'POST' &&
    ($_POST['action'] ?? '') === 'verify_qris'
) {
    if (!logged_in() || !can('pos')) {
        pos_qris_response(403, [
            'success' => false,
            'message' => 'Anda tidak memiliki akses POS.'
        ]);
    }

    $csrf = (string)($_POST['csrf'] ?? '');
    if (
        empty($_SESSION['csrf']) ||
        !hash_equals((string)$_SESSION['csrf'], $csrf)
    ) {
        pos_qris_response(419, [
            'success' => false,
            'message' => 'Sesi formulir kedaluwarsa. Muat ulang halaman.'
        ]);
    }

    $transactionId = trim((string)($_POST['transaction_id'] ?? ''));
    if ($transactionId === '') {
        pos_qris_response(422, [
            'success' => false,
            'message' => 'Nomor transaksi QRIS tidak valid.'
        ]);
    }

    try {
        $pdo->beginTransaction();

        $stmt = $pdo->prepare(
            'SELECT
                t.No_Transaksi,
                t.Total_Bayar,
                p.ID_Pembayaran,
                p.Metode_Pembayaran,
                p.Status_Pembayaran,
                p.Waktu_Kadaluarsa
             FROM Transaksi t
             INNER JOIN Pembayaran p ON p.ID_Pembayaran = t.ID_Pembayaran
             WHERE t.No_Transaksi = ?
             FOR UPDATE'
        );
        $stmt->execute([$transactionId]);
        $payment = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$payment) {
            throw new RuntimeException('Transaksi QRIS tidak ditemukan.');
        }

        if ($payment['Metode_Pembayaran'] !== 'QRIS') {
            throw new RuntimeException('Transaksi ini bukan pembayaran QRIS.');
        }

        if ($payment['Status_Pembayaran'] !== 'MENUNGGU_VERIFIKASI') {
            throw new RuntimeException('Pembayaran QRIS sudah diproses atau tidak lagi menunggu.');
        }

        /* Gunakan jam MySQL yang sama dengan pembuatan waktu kedaluwarsa. */
        $timeCheck = $pdo->prepare(
            'SELECT Waktu_Kadaluarsa IS NOT NULL AND Waktu_Kadaluarsa <= NOW()
             FROM Pembayaran
             WHERE ID_Pembayaran = ?'
        );
        $timeCheck->execute([$payment['ID_Pembayaran']]);

        if ((int)$timeCheck->fetchColumn() !== 1) {
            throw new RuntimeException('Simulasi pembayaran belum selesai. Silakan tunggu.');
        }

        $detail = $pdo->prepare(
            'SELECT d.Kode_Produk, d.Qty, pr.Nama_Produk
             FROM Detail_Transaksi d
             INNER JOIN Produk pr ON pr.Kode_Produk = d.Kode_Produk
             WHERE d.No_Transaksi = ?'
        );
        $detail->execute([$transactionId]);
        $items = $detail->fetchAll(PDO::FETCH_ASSOC);

        if (!$items) {
            throw new RuntimeException('Detail transaksi tidak ditemukan.');
        }

        foreach ($items as $item) {
            pos_deduct_qris_stock(
                $pdo,
                (string)$item['Kode_Produk'],
                (int)$item['Qty'],
                (string)$item['Nama_Produk']
            );
        }

        $update = $pdo->prepare(
            "UPDATE Pembayaran
             SET Status_Pembayaran = 'BERHASIL',
                 Jumlah_Diterima = ?,
                 Uang_Kembalian = 0
             WHERE ID_Pembayaran = ?
               AND Status_Pembayaran = 'MENUNGGU_VERIFIKASI'"
        );
        $update->execute([
            (float)$payment['Total_Bayar'],
            $payment['ID_Pembayaran']
        ]);

        if ($update->rowCount() !== 1) {
            throw new RuntimeException('Status pembayaran QRIS gagal diperbarui.');
        }

        log_activity(
            $pdo,
            'VERIFIKASI_QRIS',
            'Pembayaran QRIS transaksi ' . $transactionId . ' berhasil.'
        );

        $pdo->commit();

        pos_qris_response(200, [
            'success' => true,
            'message' => 'Pembayaran QRIS berhasil diverifikasi.',
            'transaction_id' => $transactionId
        ]);
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }

        error_log('FreezieMart QRIS verification: ' . $e->getMessage());

        pos_qris_response(422, [
            'success' => false,
            'message' => $e instanceof PDOException
                ? 'Verifikasi QRIS gagal karena masalah database.'
                : $e->getMessage()
        ]);
    }
}

/* Halaman POS biasa */
require_permission('pos');

$rows = $pdo->query('SELECT * FROM v_katalog_produk ORDER BY Nama_Produk')->fetchAll();
$customer = $pdo->query('SELECT ID_Pelanggan, Nama_Pelanggan FROM Pelanggan ORDER BY Nama_Pelanggan')->fetchAll();

require 'includes/header.php';
?>

<div class="page-heading">
  <div>
    <div class="eyebrow">POINT OF SALE</div>
    <h1>Kasir / Penjualan</h1>
    <p>Pilih produk untuk menyiapkan keranjang transaksi pelanggan.</p>
  </div>
  <span class="pill">● POS siap digunakan</span>
</div>

<div class="pos-layout">
  <section class="panel">
    <div class="catalog-tools">
      <label class="searchbox">
        <i data-lucide="search"></i>
        <input id="posSearch" placeholder="Cari produk atau kategori...">
      </label>
      <span class="pill"><?= count($rows) ?> produk</span>
    </div>

    <div class="pos-products" id="posProducts">
      <?php foreach ($rows as $r): ?>
        <?php
        $name = strtolower(($r['Nama_Produk'] ?? '') . ' ' . ($r['Nama_Kategori'] ?? ''));
        $img = 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=400&h=300&fit=crop';

        if (str_contains($name, 'nugget')) {
            $img = 'https://images.unsplash.com/photo-1562967914-608f82629710?w=400&h=300&fit=crop';
        } elseif (str_contains($name, 'seafood') || str_contains($name, 'ikan')) {
            $img = 'https://images.unsplash.com/photo-1559737558-2f5a35f4523b?w=400&h=300&fit=crop';
        } elseif (str_contains($name, 'sosis')) {
            $img = 'https://images.unsplash.com/photo-1544025162-d76694265947?w=400&h=300&fit=crop';
        }
        ?>
        <button
          type="button"
          class="pos-product"
          data-code="<?= h($r['Kode_Produk']) ?>"
          data-name="<?= h($r['Nama_Produk']) ?>"
          data-price="<?= h($r['Harga_Jual']) ?>"
          data-stock="<?= h($r['Total_Stok']) ?>"
        >
          <img src="<?= h($img) ?>" alt="<?= h($r['Nama_Produk']) ?>">
          <span class="pos-stock"><?= h($r['Total_Stok']) ?> tersedia</span>
          <b><?= h($r['Nama_Produk']) ?></b>
          <small><?= h($r['Nama_Kategori'] ?? 'Frozen Food') ?></small>
          <strong>Rp <?= number_format((float)$r['Harga_Jual'], 0, ',', '.') ?></strong>
        </button>
      <?php endforeach; ?>
    </div>
  </section>

  <aside class="cart-panel">
    <div class="cart-head">
      <div>
        <h3>Keranjang Belanja</h3>
        <small id="cartCount">0 item</small>
      </div>
      <button type="button" class="text-button" id="clearCart">Kosongkan</button>
    </div>

    <div class="customer-select">
      <label for="customer">Pelanggan</label>
      <select id="customer">
        <option value="">Pelanggan umum</option>
        <?php foreach ($customer as $c): ?>
          <option value="<?= h($c['ID_Pelanggan']) ?>"><?= h($c['Nama_Pelanggan']) ?></option>
        <?php endforeach; ?>
      </select>
    </div>

    <div class="cart-items" id="cartItems">
      <div class="empty-state">Keranjang masih kosong.<br>Pilih produk di sebelah kiri.</div>
    </div>

    <div class="cart-summary">
      <div><span>Subtotal</span><b id="subtotal">Rp 0</b></div>
      <div><span>Diskon</span><b>Rp 0</b></div>
      <div class="grand-total"><span>Total Bayar</span><b id="total">Rp 0</b></div>

      <label class="payment-label" for="payment">Metode pembayaran</label>
      <select id="payment">
        <option value="TUNAI">Tunai</option>
        <option value="QRIS">QRIS</option>
        <option value="DEBIT">Debit</option>
      </select>

      <div id="cashReceivedWrap" style="margin-top:10px">
        <label class="payment-label" for="cashReceived">Uang diterima</label>
        <input id="cashReceived" type="number" min="0" step="1" value="0" style="width:100%;border:1px solid var(--line);border-radius:8px;padding:10px">
        <small id="cashChange" style="display:block;color:var(--muted);margin-top:5px">Kembalian: Rp 0</small>
      </div>

      <button type="button" class="primary-btn checkout-btn" id="checkout" disabled>
        Proses Pembayaran <i data-lucide="arrow-right"></i>
      </button>
      <small class="checkout-note">Transaksi akan disimpan ke database dan stok diperbarui setelah pembayaran berhasil.</small>
    </div>
  </aside>
</div>

<style>
.pos-layout{display:grid;grid-template-columns:minmax(0,1.65fr) minmax(290px,.85fr);gap:16px;align-items:start}
.pos-products{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:11px}
.pos-product{position:relative;text-align:left;border:1px solid var(--line);background:#fff;border-radius:11px;padding:8px;cursor:pointer;color:var(--ink);min-width:0}
.pos-product:hover{border-color:var(--slate);box-shadow:0 5px 15px #447f981c}
.pos-product img{width:100%;height:105px;object-fit:cover;border-radius:7px;background:var(--ice)}
.pos-product b,.pos-product small,.pos-product strong{display:block;margin:6px 2px 0}
.pos-product b{font-size:10px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.pos-product small{font-size:9px;color:var(--muted)}
.pos-product strong{font-size:11px;color:var(--turquoise)}
.pos-stock{position:absolute;top:14px;right:13px;background:#fff;padding:4px 6px;border-radius:6px;font-size:8px;color:#438f7d;font-weight:800}
.cart-panel{background:#fff;border:1px solid var(--line);border-radius:14px;box-shadow:var(--shadow);position:sticky;top:92px;overflow:hidden}
.cart-head{display:flex;align-items:center;justify-content:space-between;padding:17px;border-bottom:1px solid var(--line)}
.cart-head h3{font:800 14px Manrope;margin:0}
.cart-head small{font-size:10px;color:var(--muted)}
.text-button{border:0;background:none;color:#c17e78;font-size:10px;font-weight:700;cursor:pointer}
.customer-select{padding:13px 16px;background:#f7fafb}
.customer-select label,.payment-label{display:block;font-size:9px;font-weight:800;color:#84969e;margin-bottom:6px}
.customer-select select,.cart-summary select{width:100%;border:1px solid var(--line);border-radius:8px;padding:9px;background:#fff;color:var(--ink);font-size:10px}
.cart-items{padding:10px 15px;max-height:300px;overflow:auto;min-height:110px}
.cart-line{display:flex;align-items:center;gap:8px;padding:10px 0;border-bottom:1px solid #edf2f4}
.cart-line>div{flex:1;min-width:0}
.cart-line b{font-size:10px;display:block}
.cart-line small{font-size:9px;color:var(--muted)}
.qty-controls{display:flex;align-items:center;gap:7px}
.qty-controls button{border:1px solid var(--line);background:#f6fafb;color:var(--turquoise);border-radius:6px;width:23px;height:23px;display:grid;place-items:center;cursor:pointer}
.qty-controls svg{width:12px}
.qty-controls span{font-size:10px;font-weight:700}
.cart-summary{padding:15px;border-top:1px solid var(--line)}
.cart-summary>div{display:flex;justify-content:space-between;margin-bottom:10px;font-size:10px;color:#80929a}
.cart-summary>div b{color:var(--ink)}
.cart-summary .grand-total{border-top:1px dashed var(--platinum);padding-top:13px;margin-top:12px;font-size:12px;font-weight:800;color:var(--ink)}
.grand-total b{font:800 18px Manrope!important;color:var(--turquoise)!important}
.payment-label{margin-top:15px}
.checkout-btn{width:100%;justify-content:center;margin-top:12px}
.checkout-btn:disabled{opacity:.45;cursor:not-allowed}
.checkout-note{display:block;color:#9aabb3;font-size:9px;line-height:1.5;margin-top:10px}
@media(max-width:1050px){.pos-layout{grid-template-columns:1fr}.cart-panel{position:static}.pos-products{grid-template-columns:repeat(3,1fr)}}
@media(max-width:560px){.pos-products{grid-template-columns:repeat(2,1fr)}}

/* Popup umum */
.fm-modal-overlay{position:fixed;inset:0;background:rgba(25,40,55,.55);backdrop-filter:blur(4px);display:flex;align-items:center;justify-content:center;z-index:99999;padding:20px}
.fm-modal{background:#fff;width:100%;max-width:400px;border-radius:18px;padding:28px;text-align:center;box-shadow:0 20px 60px rgba(0,0,0,.2);animation:fmShow .2s ease}
.fm-modal h3{color:#40566f;margin:0 0 12px;font-size:21px}
.fm-modal p{color:#64748b;line-height:1.6;white-space:pre-line;margin:12px 0 24px}
.fm-modal-actions{display:flex;justify-content:center;gap:10px}
.fm-modal-actions button{border:0;border-radius:10px;padding:12px 22px;cursor:pointer;font-weight:600}
.fm-btn-cancel{background:#e8eef2;color:#40566f}
.fm-btn-confirm{background:#40b8b2;color:white}
@keyframes fmShow{from{opacity:0;transform:scale(.94)}to{opacity:1;transform:scale(1)}}

/* Modal QRIS */
.qris-box{width:100%;max-width:390px;background:#fff;border-radius:18px;padding:25px;text-align:center;box-shadow:0 20px 60px rgba(0,0,0,.2)}
.qris-box h3{margin:0 0 8px;color:#40566f;font-size:21px}
.qris-box p{color:#64748b;font-size:13px;line-height:1.5;margin:8px 0}
.qris-amount{font-size:23px;font-weight:800;color:#269d99;margin:12px 0}
.qris-code-box{display:flex;justify-content:center;align-items:center;min-height:230px;margin:15px auto;padding:12px;border:1px solid #e5edf0;border-radius:12px;width:230px;background:#fff}
#qrisCode canvas,#qrisCode img{display:block;margin:auto;max-width:100%;height:auto}
.qris-status{font-size:12px;color:#269d99;font-weight:700;margin-top:12px}
#cashReceivedWrap[hidden]{display:none !important}
</style>

<script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>
<script>
const money = n => 'Rp ' + Number(n).toLocaleString('id-ID');
let cart = {};
const csrfToken = <?= json_encode(csrf_token()) ?>;
const list = document.getElementById('cartItems');

function showPopup(message, confirmMode = false, title = 'FreezieMart', confirmText = 'Ya, Simpan', cancelText = 'Batal') {
    return new Promise(resolve => {
        const overlay = document.createElement('div');
        overlay.className = 'fm-modal-overlay';
        const modal = document.createElement('div');
        modal.className = 'fm-modal';
        const heading = document.createElement('h3');
        heading.textContent = title;
        const content = document.createElement('p');
        content.textContent = message;
        const actions = document.createElement('div');
        actions.className = 'fm-modal-actions';

        function close(value) {
            overlay.remove();
            resolve(value);
        }

        if (confirmMode) {
            const cancel = document.createElement('button');
            cancel.className = 'fm-btn-cancel';
            cancel.textContent = cancelText;
            cancel.onclick = () => close(false);
            actions.appendChild(cancel);
        }

        const ok = document.createElement('button');
        ok.className = 'fm-btn-confirm';
        ok.textContent = confirmText;
        ok.onclick = () => close(true);
        actions.appendChild(ok);

        modal.append(heading, content, actions);
        overlay.appendChild(modal);
        document.body.appendChild(overlay);
    });
}

function showQrisModal(qrisCode, total) {
    return new Promise((resolve, reject) => {
        if (typeof QRCode === 'undefined') {
            reject(new Error('Library QR Code gagal dimuat. Periksa koneksi internet.'));
            return;
        }

        const overlay = document.createElement('div');
        overlay.className = 'fm-modal-overlay';

        const box = document.createElement('div');
        box.className = 'qris-box';
        box.innerHTML = `
            <h3>Pembayaran QRIS</h3>
            <p>Silakan pindai QR Code berikut untuk simulasi pembayaran.</p>
            <div class="qris-amount">${money(total)}</div>
            <div class="qris-code-box"><div id="qrisCode"></div></div>
            <div class="qris-status">Memproses pembayaran...</div>
            <p>Mohon tunggu hingga proses selesai.</p>
        `;

        overlay.appendChild(box);
        document.body.appendChild(overlay);

        try {
            new QRCode(box.querySelector('#qrisCode'), {
                text: String(qrisCode),
                width: 200,
                height: 200,
                colorDark: '#172b3a',
                colorLight: '#ffffff',
                correctLevel: QRCode.CorrectLevel.M
            });
        } catch (error) {
            overlay.remove();
            reject(new Error('QR Code tidak dapat dibuat.'));
            return;
        }

        resolve({
            close: () => overlay.remove()
        });
    });
}

function renderCart() {
    const entries = Object.values(cart);
    const qty = entries.reduce((acc, item) => acc + item.qty, 0);
    const sum = entries.reduce((acc, item) => acc + item.price * item.qty, 0);

    document.getElementById('cartCount').textContent = qty + ' item';
    document.getElementById('subtotal').textContent = money(sum);
    document.getElementById('total').textContent = money(sum);
    updateCashChange();
    document.getElementById('checkout').disabled = !entries.length;

    if (!entries.length) {
        list.innerHTML = '<div class="empty-state">Keranjang masih kosong.<br>Pilih produk di sebelah kiri.</div>';
        return;
    }

    list.innerHTML = entries.map(item => `
      <div class="cart-line">
        <div>
          <b>${escapeHtml(item.name)}</b>
          <small>${money(item.price)} · ${money(item.price * item.qty)}</small>
        </div>
        <div class="qty-controls">
          <button type="button" onclick="changeQty('${encodeURIComponent(item.code)}', -1)">−</button>
          <span>${item.qty}</span>
          <button type="button" onclick="changeQty('${encodeURIComponent(item.code)}', 1)">+</button>
        </div>
      </div>
    `).join('');
}

function escapeHtml(value) {
    return String(value).replace(/[&<>"']/g, char => ({
        '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#039;'
    }[char]));
}

function changeQty(encodedCode, delta) {
    const code = decodeURIComponent(encodedCode);
    if (!cart[code]) return;
    cart[code].qty += delta;
    if (cart[code].qty <= 0) delete cart[code];
    renderCart();
}
window.changeQty = changeQty;

document.querySelectorAll('.pos-product').forEach(btn => {
    btn.addEventListener('click', () => {
        const code = btn.dataset.code;
        const stock = Number(btn.dataset.stock);

        if (stock <= 0) {
            showPopup('Stok produk kosong.', false, 'Stok Habis');
            return;
        }

        if (!cart[code]) {
            cart[code] = {
                code,
                name: btn.dataset.name,
                price: Number(btn.dataset.price),
                qty: 0
            };
        }

        if (cart[code].qty >= stock) {
            showPopup('Jumlah melebihi stok tersedia.', false, 'Peringatan Stok');
            return;
        }

        cart[code].qty++;
        renderCart();
    });
});

document.getElementById('clearCart').onclick = () => {
    cart = {};
    renderCart();
};

document.getElementById('posSearch').addEventListener('input', event => {
    const query = event.target.value.toLowerCase();
    document.querySelectorAll('.pos-product').forEach(btn => {
        btn.style.display = btn.innerText.toLowerCase().includes(query) ? '' : 'none';
    });
});

const paymentSelect = document.getElementById('payment');
const cashWrap = document.getElementById('cashReceivedWrap');
const cashInput = document.getElementById('cashReceived');

function updateCashChange() {
    const total = Object.values(cart).reduce((sum, item) => sum + item.price * item.qty, 0);
    const cash = Number(cashInput.value || 0);
    document.getElementById('cashChange').textContent =
        'Kembalian: ' + money(Math.max(0, cash - total));
}

function updatePaymentFields() {
    const isCash = paymentSelect.value === 'TUNAI';

    cashWrap.hidden = !isCash;

    if (!isCash) {
        cashInput.value = '';
    }

    updateCashChange();
}

paymentSelect.addEventListener('change', updatePaymentFields);
cashInput.addEventListener('input', updateCashChange);
updatePaymentFields();

window.addEventListener('pageshow', function () {
    updatePaymentFields();
});

function wait(ms) {
    return new Promise(resolve => setTimeout(resolve, ms));
}

document.getElementById('checkout').onclick = async () => {
    const entries = Object.values(cart);
    if (!entries.length) return;

    const method = paymentSelect.value;
    const total = entries.reduce((sum, item) => sum + item.price * item.qty, 0);
    const received = method === 'TUNAI' ? Number(cashInput.value || 0) : total;

    if (method === 'TUNAI' && received < total) {
        await showPopup('Uang diterima belum mencukupi total pembayaran.', false, 'Pembayaran Kurang');
        return;
    }

    const confirmed = await showPopup(
        'Simpan transaksi sebesar ' + money(total) + '?',
        true,
        'Konfirmasi Transaksi'
    );
    if (!confirmed) return;

    const button = document.getElementById('checkout');
    button.disabled = true;
    button.textContent = method === 'QRIS' ? 'Menyiapkan QRIS...' : 'Memproses...';

    let qrisModal = null;

    try {
        const body = new FormData();
        body.append('csrf', csrfToken);
        body.append('cart', JSON.stringify(entries.map(item => ({code: item.code, qty: item.qty}))));
        body.append('customer', document.getElementById('customer').value);
        body.append('payment', method);
        body.append('received', String(received));

        const response = await fetch('process_checkout.php', {
            method: 'POST',
            body,
            headers: {'X-Requested-With': 'XMLHttpRequest'}
        });
        const result = await response.json();

        if (!response.ok || !result.success) {
            throw new Error(result.message || 'Checkout gagal.');
        }

        if (method === 'QRIS') {
            if (!result.qris_code) {
                throw new Error('Kode QRIS tidak diterima dari server.');
            }

            qrisModal = await showQrisModal(result.qris_code, result.total || total);

            /* QR ditampilkan selama 10 detik, tanpa timer terlihat. */
            await wait(10000);

            const verifyBody = new FormData();
            verifyBody.append('csrf', csrfToken);
            verifyBody.append('action', 'verify_qris');
            verifyBody.append('transaction_id', result.transaction_id);

            const verifyResponse = await fetch('pos.php', {
                method: 'POST',
                body: verifyBody,
                headers: {'X-Requested-With': 'XMLHttpRequest'}
            });
            const verification = await verifyResponse.json();

            if (!verifyResponse.ok || !verification.success) {
                throw new Error(verification.message || 'Verifikasi pembayaran QRIS gagal.');
            }

            if (qrisModal) qrisModal.close();
        }

        let successMessage = 'Pembayaran berhasil!\nNo. transaksi: ' + result.transaction_id;

        if (method === 'TUNAI') {
            successMessage += '\nKembalian: ' + money(result.change);
        } else if (method === 'QRIS') {
            successMessage = 'Pembayaran QRIS berhasil!\nNo. transaksi: ' + result.transaction_id;
        } else if (method === 'DEBIT') {
            successMessage = 'Pembayaran debit berhasil!\nNo. transaksi: ' + result.transaction_id;
        }

        await showPopup(successMessage, false, 'Transaksi Berhasil');
        window.location.href = 'receipt.php?no=' + encodeURIComponent(result.transaction_id);

    } catch (error) {
        if (qrisModal) qrisModal.close();
        await showPopup(
            error.message || 'Terjadi kesalahan saat memproses transaksi.',
            false,
            'Transaksi Gagal'
        );
        button.disabled = false;
        button.innerHTML = 'Proses Pembayaran <i data-lucide="arrow-right"></i>';
        if (window.lucide) window.lucide.createIcons();
    }
};
</script>

<?php require 'includes/footer.php'; ?>
