// lib/features/products/product_detail_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../widgets/app_bottom_nav.dart';
import '../home/home_page.dart';
import '../home/kategori_page.dart';
import '../../features/cart/cart_page.dart';
import '../../features/favorite/favorite_page.dart';
import '../profile/profile_page.dart';

class ProductDetailPage extends StatelessWidget {
  final Map<String, dynamic> product; // 👈 terima data dari HomePage

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    // Ambil data dari product
    final nama = product['nama_produk']?.toString() ?? 'Produk Tanpa Nama';
    final hargaRaw = product['harga_produk'] ?? 0;
    final harga = NumberFormat("#,##0", "id_ID")
    // NumberFormat("#,##0.00", "id_ID").format(hargaDouble)
    // misal: Rp 45.500,50
      .format(double.tryParse(hargaRaw.toString())?.toInt() ?? 0);    final deskripsi = product['deskripsi']?.toString() ?? 'Belum ada deskripsi.';
    final namaPenjual = product['nama_penjual']?.toString() ?? 'Toko';
    final terjual = '13'; // 🚧 dummy dulu — nanti dari transaksi

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Produk"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Share logic nanti
            },
            icon: const Icon(Icons.share, color: Colors.black),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFD8F5E0),
              Color(0xFFFFF7C0),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar (masih placeholder dulu)
                SizedBox(
                  height: 300,
                  child: PageView(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.grey[200],
                        ),
                        child: const Center(child: Icon(Icons.image, size: 64, color: Colors.grey)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    Text(
                      "$terjual kali dijual",
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        // Favorite logic nanti
                      },
                      icon: const Icon(Icons.favorite_border, color: Colors.black),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  nama,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      "Rp $harga",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1B8A3B)),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        // Review logic nanti
                      },
                      child: const Text("Lihat review"),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Deskripsi
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Deskripsi", style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(deskripsi, textAlign: TextAlign.justify),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Info Toko
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.grey[300],
                        child: Icon(Icons.store, color: Colors.grey[600]),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(namaPenjual, style: TextStyle(fontWeight: FontWeight.bold)),
                            const Text("Poltekkes Kesuma Bangsa"),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // Chat logic nanti
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF1B8A3B),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        child: const Text("Chat Toko"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // Tombol Aksi
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          // Masukkan ke keranjang
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("$nama ditambahkan ke keranjang")),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          side: BorderSide(color: Colors.grey),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text("Masukkan ke tas"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          // Checkout langsung
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Order $nama dikonfirmasi")),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF1B8A3B),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text("Order Sekarang"),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 1,
        onTap: (index) {
          final routes = [
            const HomePage(),
            const KategoriPage(),
            const CartPage(),
            const FavoritePage(),
            const ProfilePage(),
          ];
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (_, __, ___) => routes[index],
              transitionDuration: Duration.zero,
              transitionsBuilder: (_, __, ___, child) => child,
            ),
          );
        },
      ),
    );
  }
}