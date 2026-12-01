checkDiscount(subtotal) {
  if (subtotal >= 100000) {
    return subtotal * 10 ~/ 100;
  } else if (subtotal >= 75000) {
    return subtotal * 5 ~/ 100;
  } else {
    return 0;
  }
}

hitungSubtotal(Map<String, int> daftarHarga, Map<String, int> daftarBelanjaan) {
  var subtotal = 0;

  for (var barang in daftarBelanjaan.keys) {
    if (daftarHarga.containsKey(barang)) {
      subtotal += daftarHarga[barang]! * daftarBelanjaan[barang]!;
    }
  }

  return subtotal;
}

void main() {
  var daftarHarga = <String, int>{
    'Keyboard': 150000,
    'Mouse': 80000,
    'Flashdisk': 45000,
    'Headset': 120000,
    'Pulpen': 3000,
    'Buku Tulis': 8000,
  };

  var daftarBelanjaan = <String, int>{
    'Keyboard': 1,
    'Mouse': 2,
    'Flashdisk': 3,
    'Headset': 1,
    'Pulpen': 10,
    'Buku Tulis': 5,
  };

  var subtotal = hitungSubtotal(daftarHarga, daftarBelanjaan);
  var diskon = checkDiscount(subtotal);

  print('Subtotal: Rp. $subtotal');
  print('Diskon: Rp. $diskon');
  print('Harga setelah diskon: Rp. ${subtotal - diskon}');
}