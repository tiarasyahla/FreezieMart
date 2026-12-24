<?php
require 'config/database.php';
require 'config/app.php';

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
          <option value="<?= h($c['ID_Pelanggan']) ?>">
            <?= h($c['Nama_Pelanggan']) ?>
          </option>
        <?php endforeach; ?>
      </select>
    </div>

    <div class="cart-items" id="cartItems">
      <div class="empty-state">
        Keranjang masih kosong.<br>Pilih produk di sebelah kiri.
      </div>
    </div>

    <div class="cart-summary">
      <div>
        <span>Subtotal</span>
        <b id="subtotal">Rp 0</b>
      </div>
      <div>
        <span>Diskon</span>
        <b>Rp 0</b>
      </div>
      <div class="grand-total">
        <span>Total Bayar</span>
        <b id="total">Rp 0</b>
      </div>

      <label class="payment-label" for="payment">Metode pembayaran</label>
      <select id="payment">
        <option value="TUNAI">Tunai</option>
        <option value="QRIS">QRIS</option>
        <option value="DEBIT">Debit</option>
      </select>

      <div id="cashReceivedWrap" style="margin-top:10px">
        <label class="payment-label" for="cashReceived">Uang diterima</label>
        <input
          id="cashReceived"
          type="number"
          min="0"
          step="1"
          value="0"
          style="width:100%;border:1px solid var(--line);border-radius:8px;padding:10px"
        >
        <small id="cashChange" style="display:block;color:var(--muted);margin-top:5px">
          Kembalian: Rp 0
        </small>
      </div>

      <button type="button" class="primary-btn checkout-btn" id="checkout" disabled>
        Proses Pembayaran <i data-lucide="arrow-right"></i>
      </button>

      <small class="checkout-note">
        Transaksi akan disimpan ke database dan stok diperbarui setelah pembayaran berhasil.
      </small>
    </div>
  </aside>
</div>

<style>
.pos-layout {
  display:grid;
  grid-template-columns:minmax(0,1.65fr) minmax(290px,.85fr);
  gap:16px;
  align-items:start;
}

.pos-products {
  display:grid;
  grid-template-columns:repeat(3,minmax(0,1fr));
  gap:11px;
}

.pos-product {
  position:relative;
  text-align:left;
  border:1px solid var(--line);
  background:#fff;
  border-radius:11px;
  padding:8px;
  cursor:pointer;
  color:var(--ink);
  min-width:0;
}

.pos-product:hover {
  border-color:var(--slate);
  box-shadow:0 5px 15px #447f981c;
}

.pos-product img {
  width:100%;
  height:105px;
  object-fit:cover;
  border-radius:7px;
  background:var(--ice);
}

.pos-product b,
.pos-product small,
.pos-product strong {
  display:block;
  margin:6px 2px 0;
}

.pos-product b {
  font-size:10px;
  white-space:nowrap;
  overflow:hidden;
  text-overflow:ellipsis;
}

.pos-product small {
  font-size:9px;
  color:var(--muted);
}

.pos-product strong {
  font-size:11px;
  color:var(--turquoise);
}

.pos-stock {
  position:absolute;
  top:14px;
  right:13px;
  background:#fff;
  padding:4px 6px;
  border-radius:6px;
  font-size:8px;
  color:#438f7d;
  font-weight:800;
}

.cart-panel {
  background:#fff;
  border:1px solid var(--line);
  border-radius:14px;
  box-shadow:var(--shadow);
  position:sticky;
  top:92px;
  overflow:hidden;
}

.cart-head {
  display:flex;
  align-items:center;
  justify-content:space-between;
  padding:17px;
  border-bottom:1px solid var(--line);
}

.cart-head h3 {
  font:800 14px Manrope;
  margin:0;
}

.cart-head small {
  font-size:10px;
  color:var(--muted);
}

.text-button {
  border:0;
  background:none;
  color:#c17e78;
  font-size:10px;
  font-weight:700;
  cursor:pointer;
}

.customer-select {
  padding:13px 16px;
  background:#f7fafb;
}

.customer-select label,
.payment-label {
  display:block;
  font-size:9px;
  font-weight:800;
  color:#84969e;
  margin-bottom:6px;
}

.customer-select select,
.cart-summary select {
  width:100%;
  border:1px solid var(--line);
  border-radius:8px;
  padding:9px;
  background:#fff;
  color:var(--ink);
  font-size:10px;
}

.cart-items {
  padding:10px 15px;
  max-height:300px;
  overflow:auto;
  min-height:110px;
}

.cart-line {
  display:flex;
  align-items:center;
  gap:8px;
  padding:10px 0;
  border-bottom:1px solid #edf2f4;
}

.cart-line > div {
  flex:1;
  min-width:0;
}

.cart-line b {
  font-size:10px;
  display:block;
}

.cart-line small {
  font-size:9px;
  color:var(--muted);
}

.qty-controls {
  display:flex;
  align-items:center;
  gap:7px;
}

.qty-controls button {
  border:1px solid var(--line);
  background:#f6fafb;
  color:var(--turquoise);
  border-radius:6px;
  width:23px;
  height:23px;
  display:grid;
  place-items:center;
  cursor:pointer;
}

.qty-controls svg {
  width:12px;
}

.qty-controls span {
  font-size:10px;
  font-weight:700;
}

.cart-summary {
  padding:15px;
  border-top:1px solid var(--line);
}

.cart-summary > div {
  display:flex;
  justify-content:space-between;
  margin-bottom:10px;
  font-size:10px;
  color:#80929a;
}

.cart-summary > div b {
  color:var(--ink);
}

.cart-summary .grand-total {
  border-top:1px dashed var(--platinum);
  padding-top:13px;
  margin-top:12px;
  font-size:12px;
  font-weight:800;
  color:var(--ink);
}

.grand-total b {
  font:800 18px Manrope !important;
  color:var(--turquoise) !important;
}

.payment-label {
  margin-top:15px;
}

.checkout-btn {
  width:100%;
  justify-content:center;
  margin-top:12px;
}

.checkout-btn:disabled {
  opacity:.45;
  cursor:not-allowed;
}

.checkout-note {
  display:block;
  color:#9aabb3;
  font-size:9px;
  line-height:1.5;
  margin-top:10px;
}

/* Popup */
.fm-modal-overlay {
  position:fixed;
  inset:0;
  background:rgba(25,40,55,.55);
  backdrop-filter:blur(4px);
  display:flex;
  align-items:center;
  justify-content:center;
  z-index:99999;
  padding:20px;
}

.fm-modal {
  background:#fff;
  width:100%;
  max-width:400px;
  border-radius:18px;
  padding:28px;
  text-align:center;
  box-shadow:0 20px 60px rgba(0,0,0,.2);
  animation:fmShow .2s ease;
}

.fm-modal h3 {
  color:#40566f;
  margin:0 0 12px;
  font-size:21px;
}

.fm-modal p {
  color:#64748b;
  line-height:1.6;
  white-space:pre-line;
  margin-bottom:24px;
}

.fm-modal-actions {
  display:flex;
  justify-content:center;
  gap:10px;
}

.fm-modal-actions button {
  border:none;
  border-radius:10px;
  padding:12px 22px;
  cursor:pointer;
  font-weight:600;
}

.fm-btn-cancel {
  background:#e8eef2;
  color:#40566f;
}

.fm-btn-confirm {
  background:#40b8b2;
  color:white;
}

@keyframes fmShow {
  from {opacity:0;transform:scale(.94)}
  to {opacity:1;transform:scale(1)}
}

/* QRIS */
.qris-modal {
  background:#fff;
  width:100%;
  max-width:390px;
  border-radius:18px;
  padding:25px;
  text-align:center;
  box-shadow:0 20px 60px rgba(0,0,0,.2);
}

.qris-modal h3 {
  margin:0 0 8px;
  color:#40566f;
}

.qris-modal p {
  color:#64748b;
  font-size:12px;
  line-height:1.5;
}

.qris-code-box {
  display:flex;
  justify-content:center;
  align-items:center;
  margin:18px auto;
  padding:12px;
  width:220px;
  min-height:220px;
  border:1px solid #e5edf0;
  border-radius:12px;
  background:#fff;
}

.qris-code-box img {
  max-width:100%;
}

.qris-timer {
  font-size:32px;
  font-weight:800;
  color:#239b91;
  margin:12px 0;
  font-variant-numeric:tabular-nums;
}

.qris-code-text {
  font-size:10px;
  color:#82939b;
  overflow-wrap:anywhere;
  margin:10px 0;
}

.qris-verify {
  width:100%;
  border:0;
  border-radius:10px;
  padding:13px;
  background:#239b91;
  color:#fff;
  font-weight:700;
  cursor:pointer;
}

.qris-verify:disabled {
  opacity:.45;
  cursor:not-allowed;
}

.qris-status {
  font-size:11px;
  color:#82939b;
  margin-bottom:12px;
}

@media (max-width:1050px) {
  .pos-layout {
    grid-template-columns:1fr;
  }

  .cart-panel {
    position:static;
  }

  .pos-products {
    grid-template-columns:repeat(3,1fr);
  }
}

@media (max-width:560px) {
  .pos-products {
    grid-template-columns:repeat(2,1fr);
  }
}
</style>

<!-- Library untuk membuat QR code dari kode unik transaksi -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>

<script>
const money = n => 'Rp ' + Number(n).toLocaleString('id-ID');
const csrfToken = <?= json_encode(csrf_token()) ?>;

let cart = {};

const list = document.getElementById('cartItems');
const paymentSelect = document.getElementById('payment');
const cashWrap = document.getElementById('cashReceivedWrap');
const cashInput = document.getElementById('cashReceived');
const checkoutButton = document.getElementById('checkout');

function escapeHtml(value) {
  return String(value).replace(/[&<>"']/g, char => ({
    '&': '&amp;',
    '<': '&lt;',
    '>': '&gt;',
    '"': '&quot;',
    "'": '&#039;'
  })[char]);
}

function showPopup(
  message,
  confirmMode = false,
  title = 'FreezieMart',
  confirmText = 'Ya, Simpan',
  cancelText = 'Batal'
) {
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

function renderCart() {
  const entries = Object.values(cart);
  const qty = entries.reduce((acc, item) => acc + item.qty, 0);
  const sum = entries.reduce((acc, item) => acc + item.price * item.qty, 0);

  document.getElementById('cartCount').textContent = qty + ' item';
  document.getElementById('subtotal').textContent = money(sum);
  document.getElementById('total').textContent = money(sum);

  updateCashChange();
  checkoutButton.disabled = !entries.length;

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
        <button type="button" onclick="changeQty('${escapeHtml(item.code)}', -1)">−</button>
        <span>${item.qty}</span>
        <button type="button" onclick="changeQty('${escapeHtml(item.code)}', 1)">+</button>
      </div>
    </div>
  `).join('');
}

function changeQty(code, delta) {
  if (!cart[code]) return;

  cart[code].qty += delta;

  if (cart[code].qty <= 0) {
    delete cart[code];
  }

  renderCart();
}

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

document.getElementById('posSearch').addEventListener('input', e => {
  const query = e.target.value.toLowerCase();

  document.querySelectorAll('.pos-product').forEach(btn => {
    btn.style.display = btn.innerText.toLowerCase().includes(query) ? '' : 'none';
  });
});

function updateCashChange() {
  const total = Object.values(cart).reduce(
    (sum, item) => sum + item.price * item.qty,
    0
  );

  const cash = Number(cashInput.value || 0);

  document.getElementById('cashChange').textContent =
    'Kembalian: ' + money(Math.max(0, cash - total));
}

paymentSelect.addEventListener('change', () => {
  cashWrap.style.display = paymentSelect.value === 'TUNAI' ? '' : 'none';

  if (paymentSelect.value !== 'TUNAI') {
    cashInput.value = '';
  }

  updateCashChange();
});

cashInput.addEventListener('input', updateCashChange);

/**
 * Menampilkan QRIS dan timer.
 * Tombol verifikasi baru aktif setelah waktu dari server selesai.
 */
function showQrisModal(result) {
  return new Promise(resolve => {
    const overlay = document.createElement('div');
    overlay.className = 'fm-modal-overlay';

    const modal = document.createElement('div');
    modal.className = 'qris-modal';

    modal.innerHTML = `
      <h3>Pembayaran QRIS</h3>
      <p>Silakan lakukan simulasi pembayaran dengan kode QR berikut.</p>

      <div class="qris-code-box">
        <div id="qrisImage"></div>
      </div>

      <div class="qris-timer" id="qrisTimer">00:10</div>
      <div class="qris-status" id="qrisStatus">Menunggu waktu pembayaran...</div>

      <div class="qris-code-text">
        Kode unik: ${escapeHtml(result.qris_code)}
      </div>

      <p>Total pembayaran: <b>${money(result.total)}</b></p>
      <p>No. transaksi: <b>${escapeHtml(result.transaction_id)}</b></p>

      <button type="button" class="qris-verify" id="verifyQrisButton" disabled>
        Tunggu 10 detik...
      </button>
    `;

    overlay.appendChild(modal);
    document.body.appendChild(overlay);

    const qrContainer = modal.querySelector('#qrisImage');

    if (typeof QRCode !== 'undefined') {
      new QRCode(qrContainer, {
        text: result.qris_code,
        width: 190,
        height: 190,
        correctLevel: QRCode.CorrectLevel.H
      });
    } else {
      qrContainer.textContent = result.qris_code;
      qrContainer.style.overflowWrap = 'anywhere';
    }

    const timerElement = modal.querySelector('#qrisTimer');
    const statusElement = modal.querySelector('#qrisStatus');
    const verifyButton = modal.querySelector('#verifyQrisButton');

    let verifying = false;
    let timer = null;

function updateTimer() {

    function updateTimer() {
      const remaining = Math.max(
        0,
        Math.ceil(Number(result.expires_at) - Date.now() / 1000)
      );

      timerElement.textContent = '00:' + String(remaining).padStart(2, '0');

      if (remaining <= 0) {
        clearInterval(timer);

        timerElement.textContent = '00:00';
        statusElement.textContent = 'Waktu selesai. Silakan verifikasi pembayaran.';
        verifyButton.disabled = false;
        verifyButton.textContent = 'Verifikasi Pembayaran';
      }
    }

    updateTimer();
    timer = setInterval(updateTimer, 250);

    verifyButton.addEventListener('click', async () => {
      if (verifying || verifyButton.disabled) return;

      verifying = true;
      verifyButton.disabled = true;
      verifyButton.textContent = 'Memverifikasi...';
      statusElement.textContent = 'Sedang memeriksa pembayaran...';

      const body = new FormData();
      body.append('csrf', csrfToken);
      body.append('transaction_id', result.transaction_id);

      try {
        const response = await fetch('verify_qris.php', {
          method: 'POST',
          body,
          headers: {
            'X-Requested-With': 'XMLHttpRequest'
          }
        });

        const data = await response.json();

        if (!response.ok || !data.success) {
          throw new Error(data.message || 'Verifikasi pembayaran gagal.');
        }

        clearInterval(timer);
        overlay.remove();
        resolve(data);

      } catch (error) {
        verifying = false;
        verifyButton.disabled = false;
        verifyButton.textContent = 'Coba Verifikasi Lagi';
        statusElement.textContent = error.message;
      }
    });
  });
}

checkoutButton.addEventListener('click', async () => {
  const entries = Object.values(cart);

  if (!entries.length) return;

  const total = entries.reduce(
    (sum, item) => sum + item.price * item.qty,
    0
  );

  const method = paymentSelect.value;
  const received = method === 'TUNAI'
    ? Number(cashInput.value || 0)
    : total;

  if (method === 'TUNAI' && received < total) {
    await showPopup(
      'Uang diterima belum mencukupi total pembayaran.',
      false,
      'Pembayaran Kurang'
    );
    return;
  }

  let confirmed = false;

  if (method === 'DEBIT') {
    confirmed = await showPopup(
      'Pastikan pembayaran debit pelanggan sudah selesai melalui mesin EDC.\n\nTotal: ' + money(total),
      true,
      'Pembayaran Debit',
      'Selesai',
      'Batal'
    );
  } else if (method === 'QRIS') {
    confirmed = await showPopup(
      'Buat QRIS simulasi untuk transaksi sebesar ' + money(total) + '?',
      true,
      'Konfirmasi QRIS',
      'Buat QRIS',
      'Batal'
    );
  } else {
    confirmed = await showPopup(
      'Simpan transaksi sebesar ' + money(total) + '?',
      true,
      'Konfirmasi Transaksi',
      'Ya, Bayar',
      'Batal'
    );
  }

  if (!confirmed) return;

  checkoutButton.disabled = true;
  checkoutButton.textContent = 'Memproses...';

  const body = new FormData();
  body.append('csrf', csrfToken);
  body.append(
    'cart',
    JSON.stringify(entries.map(item => ({
      code: item.code,
      qty: item.qty
    })))
  );
  body.append('customer', document.getElementById('customer').value);
  body.append('payment', method);
  body.append('received', String(received));

  try {
    const response = await fetch('process_checkout.php', {
      method: 'POST',
      body,
      headers: {
        'X-Requested-With': 'XMLHttpRequest'
      }
    });

    const responseText = await response.text();

let result;

try {
    result = JSON.parse(responseText);
} catch (error) {
    console.error('PHP Response:', responseText);

    const cleanError = responseText
        .replace(/<br\s*\/?>/gi, '\n')
        .replace(/<[^>]*>/g, ' ')
        .replace(/&nbsp;/g, ' ')
        .replace(/&amp;/g, '&')
        .trim();

    throw new Error(
        'Error PHP: ' + cleanError.substring(0, 1000)
    );
}

if (!response.ok || !result.success) {
    throw new Error(result.message || 'Checkout gagal.');
}

// KHUSUS QRIS
if (method === 'QRIS') {
    // Tampilkan QR Code dan timer 10 detik.
    const verification = await showQrisModal(result);

    if (!verification || !verification.success) {
        throw new Error(
            verification?.message || 'Verifikasi QRIS gagal.'
        );
    }

    await showPopup(
        'Pembayaran QRIS berhasil diverifikasi!\n' +
        'No. transaksi: ' + result.transaction_id,
        false,
        'Transaksi Berhasil',
        'Lihat Struk'
    );

    window.location.href =
        'receipt.php?no=' + encodeURIComponent(result.transaction_id);

    return;
}

// KHUSUS TUNAI DAN DEBIT
await showPopup(
    'Pembayaran berhasil!\nNo. transaksi: ' +
    result.transaction_id +
    '\nKembalian: ' + money(result.change),
    false,
    'Transaksi Berhasil',
    'Lihat Struk'
);

window.location.href =
    'receipt.php?no=' + encodeURIComponent(result.transaction_id);

  } catch (error) {
    await showPopup(
      error.message || 'Terjadi kesalahan saat memproses transaksi.',
      false,
      'Transaksi Gagal'
    );

    checkoutButton.disabled = false;
    checkoutButton.innerHTML =
      'Proses Pembayaran <i data-lucide="arrow-right"></i>';

    if (window.lucide) {
      window.lucide.createIcons();
    }
  }
});
</script>

<?php require 'includes/footer.php'; ?>