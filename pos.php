<?php
require 'config/database.php';
require 'config/app.php';

require_permission('pos');

$rows = $pdo->query('SELECT * FROM v_katalog_produk ORDER BY Nama_Produk')->fetchAll();
$customer = $pdo->query('SELECT ID_Pelanggan, Nama_Pelanggan FROM Pelanggan ORDER BY Nama_Pelanggan')->fetchAll();

require 'includes/header.php';
?>

<!-- Page Heading -->
<div class="page-heading">
  <div>
    <div class="eyebrow">POINT OF SALE</div>
    <h1>Kasir / Penjualan</h1>
    <p>Pilih produk untuk menyiapkan keranjang transaksi pelanggan.</p>
  </div>
  <span class="pill">● POS siap digunakan</span>
</div>

<!-- POS Layout -->
<div class="pos-layout">

  <!-- Katalog Produk -->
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
        $img  = 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=400&h=300&fit=crop';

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
          <strong>Rp <?= number_format((float) $r['Harga_Jual'], 0, ',', '.') ?></strong>
        </button>
      <?php endforeach; ?>
    </div>
  </section>

  <!-- Keranjang Belanja -->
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
        <option value="TRANSFER">Transfer</option>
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

<!-- Styles khusus halaman POS -->
<style>
  .pos-layout {
    display: grid;
    grid-template-columns: minmax(0, 1.65fr) minmax(290px, .85fr);
    gap: 16px;
    align-items: start;
  }

  /* Product Grid */
  .pos-products {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 11px;
  }

  .pos-product {
    position: relative;
    text-align: left;
    border: 1px solid var(--line);
    background: #fff;
    border-radius: 11px;
    padding: 8px;
    cursor: pointer;
    color: var(--ink);
    min-width: 0;
  }

  .pos-product:hover {
    border-color: var(--slate);
    box-shadow: 0 5px 15px #447f981c;
  }

  .pos-product img {
    width: 100%;
    height: 105px;
    object-fit: cover;
    border-radius: 7px;
    background: var(--ice);
  }

  .pos-product b,
  .pos-product small,
  .pos-product strong {
    display: block;
    margin: 6px 2px 0;
  }

  .pos-product b {
    font-size: 10px;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }

  .pos-product small {
    font-size: 9px;
    color: var(--muted);
  }

  .pos-product strong {
    font-size: 11px;
    color: var(--turquoise);
  }

  .pos-stock {
    position: absolute;
    top: 14px;
    right: 13px;
    background: #fff;
    padding: 4px 6px;
    border-radius: 6px;
    font-size: 8px;
    color: #438f7d;
    font-weight: 800;
  }

  /* Cart Panel */
  .cart-panel {
    background: #fff;
    border: 1px solid var(--line);
    border-radius: 14px;
    box-shadow: var(--shadow);
    position: sticky;
    top: 92px;
    overflow: hidden;
  }

  .cart-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 17px;
    border-bottom: 1px solid var(--line);
  }

  .cart-head h3 {
    font: 800 14px Manrope;
    margin: 0;
  }

  .cart-head small {
    font-size: 10px;
    color: var(--muted);
  }

  .text-button {
    border: 0;
    background: none;
    color: #c17e78;
    font-size: 10px;
    font-weight: 700;
    cursor: pointer;
  }

  .customer-select {
    padding: 13px 16px;
    background: #f7fafb;
  }

  .customer-select label,
  .payment-label {
    display: block;
    font-size: 9px;
    font-weight: 800;
    color: #84969e;
    margin-bottom: 6px;
  }

  .customer-select select,
  .cart-summary select {
    width: 100%;
    border: 1px solid var(--line);
    border-radius: 8px;
    padding: 9px;
    background: #fff;
    color: var(--ink);
    font-size: 10px;
  }

  /* Cart Items */
  .cart-items {
    padding: 10px 15px;
    max-height: 300px;
    overflow: auto;
    min-height: 110px;
  }

  .cart-line {
    display: flex;
    align-items: center;
    gap: 8px;
    padding: 10px 0;
    border-bottom: 1px solid #edf2f4;
  }

  .cart-line > div {
    flex: 1;
    min-width: 0;
  }

  .cart-line b {
    font-size: 10px;
    display: block;
  }

  .cart-line small {
    font-size: 9px;
    color: var(--muted);
  }

  .qty-controls {
    display: flex;
    align-items: center;
    gap: 7px;
  }

  .qty-controls button {
    border: 1px solid var(--line);
    background: #f6fafb;
    color: var(--turquoise);
    border-radius: 6px;
    width: 23px;
    height: 23px;
    display: grid;
    place-items: center;
    cursor: pointer;
  }

  .qty-controls svg {
    width: 12px;
  }

  .qty-controls span {
    font-size: 10px;
    font-weight: 700;
  }

  /* Cart Summary */
  .cart-summary {
    padding: 15px;
    border-top: 1px solid var(--line);
  }

  .cart-summary > div {
    display: flex;
    justify-content: space-between;
    margin-bottom: 10px;
    font-size: 10px;
    color: #80929a;
  }

  .cart-summary > div b {
    color: var(--ink);
  }

  .cart-summary .grand-total {
    border-top: 1px dashed var(--platinum);
    padding-top: 13px;
    margin-top: 12px;
    font-size: 12px;
    font-weight: 800;
    color: var(--ink);
  }

  .grand-total b {
    font: 800 18px Manrope !important;
    color: var(--turquoise) !important;
  }

  .payment-label {
    margin-top: 15px;
  }

  .checkout-btn {
    width: 100%;
    justify-content: center;
    margin-top: 12px;
  }

  .checkout-btn:disabled {
    opacity: .45;
    cursor: not-allowed;
  }

  .checkout-note {
    display: block;
    color: #9aabb3;
    font-size: 9px;
    line-height: 1.5;
    margin-top: 10px;
  }

  /* Responsive */
  @media (max-width: 1050px) {
    .pos-layout {
      grid-template-columns: 1fr;
    }
    .cart-panel {
      position: static;
    }
    .pos-products {
      grid-template-columns: repeat(3, 1fr);
    }
  }

  @media (max-width: 560px) {
    .pos-products {
      grid-template-columns: repeat(2, 1fr);
    }
  }
</style>

<!-- Script Keranjang POS -->
<script>
  // ===== CUSTOM POPUP FREeZIEMART =====
const modalStyle = document.createElement('style');
modalStyle.textContent = `
.fm-modal-overlay {
    position: fixed;
    inset: 0;
    background: rgba(25, 40, 55, .55);
    backdrop-filter: blur(4px);
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 99999;
    padding: 20px;
}

.fm-modal {
    background: #fff;
    width: 100%;
    max-width: 400px;
    border-radius: 18px;
    padding: 28px;
    text-align: center;
    box-shadow: 0 20px 60px rgba(0,0,0,.2);
    animation: fmShow .2s ease;
}

.fm-modal h3 {
    color: #40566f;
    margin: 0 0 12px;
    font-size: 21px;
}

.fm-modal p {
    color: #64748b;
    line-height: 1.6;
    white-space: pre-line;
    margin-bottom: 24px;
}

.fm-modal-actions {
    display: flex;
    justify-content: center;
    gap: 10px;
}

.fm-modal-actions button {
    border: none;
    border-radius: 10px;
    padding: 12px 22px;
    cursor: pointer;
    font-weight: 600;
}

.fm-btn-cancel {
    background: #e8eef2;
    color: #40566f;
}

.fm-btn-confirm {
    background: #40b8b2;
    color: white;
}

@keyframes fmShow {
    from { opacity: 0; transform: scale(.94); }
    to { opacity: 1; transform: scale(1); }
}
`;
document.head.appendChild(modalStyle);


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

  const money = n => 'Rp ' + Number(n).toLocaleString('id-ID');
  let cart = {};
  const csrfToken = <?= json_encode(csrf_token()) ?>;
  const list = document.getElementById('cartItems');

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
          <b>${item.name}</b>
          <small>${money(item.price)} · ${money(item.price * item.qty)}</small>
        </div>
        <div class="qty-controls">
          <button type="button" onclick="changeQty('${item.code}', -1)">−</button>
          <span>${item.qty}</span>
          <button type="button" onclick="changeQty('${item.code}', 1)">+</button>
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

  const paymentSelect = document.getElementById('payment');
  const cashWrap = document.getElementById('cashReceivedWrap');
  const cashInput = document.getElementById('cashReceived');
  function updateCashChange() {
    const total = Object.values(cart).reduce((a, x) => a + x.price * x.qty, 0);
    const cash = Number(cashInput?.value || 0);
    document.getElementById('cashChange').textContent = 'Kembalian: ' + money(Math.max(0, cash-total));
  }
  paymentSelect.addEventListener('change', () => {
    cashWrap.style.display = paymentSelect.value === 'TUNAI' ? '' : 'none';
    if (paymentSelect.value !== 'TUNAI') cashInput.value = '';
    updateCashChange();
  });
  cashInput.addEventListener('input', updateCashChange);

  document.getElementById('checkout').onclick = async () => {
    const entries = Object.values(cart);
    if (!entries.length) return;
    const total = entries.reduce((a, x) => a + x.price*x.qty, 0);
    const received = paymentSelect.value === 'TUNAI' ? Number(cashInput.value || 0) : total;
    if (paymentSelect.value === 'TUNAI' && received < total) {
      await showPopup(
        'Uang diterima belum mencukupi total pembayaran.',
        false,
        'Pembayaran Kurang'
      );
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
    button.textContent = 'Memproses...';
    const body = new FormData();
    body.append('csrf', csrfToken);
    body.append('cart', JSON.stringify(entries.map(x => ({code:x.code, qty:x.qty}))));
    body.append('customer', document.getElementById('customer').value);
    body.append('payment', paymentSelect.value);
    body.append('received', String(received));
    try {
      const response = await fetch('process_checkout.php', {method:'POST', body, headers:{'X-Requested-With':'XMLHttpRequest'}});
      const result = await response.json();
      if (!response.ok || !result.success) throw new Error(result.message || 'Checkout gagal.');
      await showPopup(
        'Pembayaran berhasil!\nNo. transaksi: ' +
        result.transaction_id +
        '\nKembalian: ' + money(result.change),
        false,
        'Transaksi Berhasil'
      );
      window.location.href = 'receipt.php?no=' + encodeURIComponent(result.transaction_id);
    } catch (error) {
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