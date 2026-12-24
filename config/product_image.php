<?php
/**
 * Sumber gambar produk terpusat untuk katalog, POS, dan dashboard.
 */
function product_image(array $product): string
{
    $nama = trim((string) ($product['Nama_Produk'] ?? ''));
    if ($nama === '') {
        return 'https://placehold.co/640x420?text=Foto+Produk';
    }
    $keyword = urlencode($nama . ' frozen food product');
    return 'https://tse2.mm.bing.net/th?q=' . $keyword . '&w=640&h=420&c=7&rs=1&p=0';
}
