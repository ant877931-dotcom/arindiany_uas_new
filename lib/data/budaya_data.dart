class BudayaItem {
  final String kategori;
  final String nama;
  final String deskripsi;
  final String gambar;

  BudayaItem({
    required this.kategori,
    required this.nama,
    required this.deskripsi,
    required this.gambar,
  });
}

final List<BudayaItem> budayaData = [
  BudayaItem(
    kategori: 'Makanan Khas',
    nama: 'Lempah Kuning',
    deskripsi:
        'Lempah Kuning adalah masakan khas Bangka Belitung berupa sup ikan dengan kuah kuning yang terbuat dari bumbu rempah segar seperti kunyit, lengkuas, dan cabai.',
    gambar: 'assets/images/lempah_kuning.jpg',
  ),
  BudayaItem(
    kategori: 'Makanan Khas',
    nama: 'Mie Koba',
    deskripsi:
        'Mie Koba adalah mie khas daerah Koba, Bangka Tengah. Disajikan dengan kuah ikan tenggiri dan taburan bawang goreng.',
    gambar: 'assets/images/mie_koba.jpg',
  ),
  BudayaItem(
    kategori: 'Pakaian Adat',
    nama: 'Paksian',
    deskripsi:
        'Pakaian adat Paksian didominasi warna merah dan emas, dikenakan oleh pengantin wanita Bangka Belitung dalam acara pernikahan.',
    gambar: 'assets/images/pakaian_paksian.jpg',
  ),
  BudayaItem(
    kategori: 'Tarian Tradisional',
    nama: 'Tari Campak',
    deskripsi:
        'Tari Campak menggambarkan keceriaan dan keramahan masyarakat Bangka Belitung. Biasanya dibawakan oleh muda-mudi dalam pesta rakyat.',
    gambar: 'assets/images/tari_campak.jpg',
  ),
  BudayaItem(
    kategori: 'Rumah Adat',
    nama: 'Rumah Limas',
    deskripsi:
        'Rumah Limas khas Bangka Belitung memiliki bentuk panggung dengan atap limas, digunakan untuk acara adat dan upacara penting.',
    gambar: 'assets/images/rumah_limas.jpg',
  ),
];
