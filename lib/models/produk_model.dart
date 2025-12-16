class Produk {
  final int idProduk;
  final String namaProduk;
  final String? deskripsiProduk;
  final int hargaProduk;
  final int stokProduk;
  final int idPenjual;
  final String namaPenjual;
  final int idKategori;
  final String namaKategori;

  Produk({
    required this.idProduk,
    required this.namaProduk,
    this.deskripsiProduk,
    required this.hargaProduk,
    required this.stokProduk,
    required this.idPenjual,
    required this.namaPenjual,
    required this.idKategori,
    required this.namaKategori,
  });

  factory Produk.fromJson(Map<String, dynamic> json) {
    return Produk(
      idProduk: json['id_produk'],
      namaProduk: json['nama_produk'],
      deskripsiProduk: json['deskripsi_produk'],
      hargaProduk: json['harga_produk'],
      stokProduk: json['stok_produk'],
      idPenjual: json['id_penjual'],
      namaPenjual: json['nama_penjual'],
      idKategori: json['id_kategori'],
      namaKategori: json['nama_kategori'],
    );
  }
}