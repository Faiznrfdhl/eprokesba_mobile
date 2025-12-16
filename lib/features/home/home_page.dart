// lib/features/home/home_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'kategori_page.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../features/chat/chat_page.dart';
import '../../features/notification/notification_page.dart';
import '../../features/cart/cart_page.dart';
import '../../features/favorite/favorite_page.dart';
import '../../features/profile/profile_page.dart';
import '../products/product_detail_page.dart';
import '../../services/api_service.dart'; // pastikan path benar

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> _products = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  Future<void> _fetchProducts() async {
    final products = await ApiService.getProducts();

    print('✅ Jumlah produk dari API: ${products.length}');
    if (products.isNotEmpty) {
      print('✅ Contoh produk: ${products[0]}');
    }

    setState(() {
      _products = products;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF03731F), // hijau tua
              Color(0xFFFFF7C0), // kuning muda
            ],
          ),
        ),
        child: SafeArea(
          child: _isLoading
              ? Center(child: CircularProgressIndicator(color: Colors.white))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header: Selamat datang
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                "Selamat datang pembeli tersayang...",
                                style: TextStyle(fontSize: 12, color: Colors.white),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Row(
                              children: [
                                InkWell(
                                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationPage())),
                                  borderRadius: BorderRadius.circular(20),
                                  child: Padding(padding: EdgeInsets.all(4), child: Icon(Icons.notifications_outlined, color: Colors.black, size: 30)),
                                ),
                                SizedBox(width: 8),
                                InkWell(
                                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatPage())),
                                  borderRadius: BorderRadius.circular(12),
                                  child: Padding(padding: EdgeInsets.all(4), child: Icon(Icons.chat_bubble_outline, color: Colors.black, size: 20)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Welcome Section
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Produk Unggulan", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white)),
                            const SizedBox(height: 4),
                            Text("Mahasiswa, SKAFASA", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white)),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const KategoriPage())),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white.withOpacity(0.3),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                                elevation: 0,
                              ),
                              child: const Text("Lihat Produk"),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // ✅ PROMO SECTION
                      _buildProductGridSection(
                        title: "Promo yang sedang Berlangsung!",
                        products: _products.length > 4 ? _products.sublist(0, 4) : _products,
                        totalSlots: 4,
                      ),
                      const SizedBox(height: 24),

                      // ✅ PRODUK PILIHAN
                      _buildProductGridSection(
                        title: "Produk Pilihan dari Mahasiswa",
                        products: _products.length > 4 ? _products.sublist(4) : [],
                        totalSlots: 4,
                      ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0: Navigator.pushReplacement(context, PageRouteBuilder(pageBuilder: (_, __, ___) => const HomePage(), transitionDuration: Duration.zero, transitionsBuilder: (_, __, ___, child) => child)); break;
            case 1: Navigator.pushReplacement(context, PageRouteBuilder(pageBuilder: (_, __, ___) => const KategoriPage(), transitionDuration: Duration.zero, transitionsBuilder: (_, __, ___, child) => child)); break;
            case 2: Navigator.pushReplacement(context, PageRouteBuilder(pageBuilder: (_, __, ___) => const CartPage(), transitionDuration: Duration.zero, transitionsBuilder: (_, __, ___, child) => child)); break;
            case 3: Navigator.pushReplacement(context, PageRouteBuilder(pageBuilder: (_, __, ___) => const FavoritePage(), transitionDuration: Duration.zero, transitionsBuilder: (_, __, ___, child) => child)); break;
            case 4: Navigator.pushReplacement(context, PageRouteBuilder(pageBuilder: (_, __, ___) => const ProfilePage(), transitionDuration: Duration.zero, transitionsBuilder: (_, __, ___, child) => child)); break;
          }
        },
      ),
    );
  }

  Widget _buildProductGridSection({
    required String title,
    required List<dynamic> products,
    required int totalSlots,
  }) {
    List<dynamic> padded = List<dynamic>.from(products);
    while (padded.length < totalSlots) {
      padded.add(null);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min, // ✅ penting biar gak ilang
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: title == "Produk Pilihan dari Mahasiswa" ? 16 : 20,
              fontWeight: FontWeight.bold,
              color: title == "Produk Pilihan dari Mahasiswa" ? Colors.black : Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.9, // ✅ sedikit lebih besar biar gak ilang
              children: padded.map((p) => p == null ? _buildEmptyProductCard() : _buildProductCardFromData(p)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Versi aman: tanpa image dulu (biar pasti muncul)
  Widget _buildProductCardFromData(dynamic p) {
  final nama = (p['nama_produk'] ?? 'Tanpa Nama').toString();
  final hargaRaw = p['harga_produk'] ?? 0;
  final hargaDouble = double.tryParse(hargaRaw.toString()) ?? 0.0;
  final harga = NumberFormat("#,##0", "id_ID").format(hargaDouble.toInt());

  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductDetailPage(product: p),
        ),
      );
    },
    child: Container(
      margin: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFE0E0E0), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag, size: 32, color: Color(0xFF1B8A3B)),
            SizedBox(height: 4),
            Text(
              nama,
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4),
            Text(
              'Rp $harga',
              style: TextStyle(color: Color(0xFF1B8A3B), fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    ),
  );
}

  Widget _buildEmptyProductCard() {
    return Container(
      margin: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFE0E0E0), width: 1),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline, color: Colors.grey[500], size: 32),
            SizedBox(height: 4),
            Text('Kosong', style: TextStyle(color: Colors.grey, fontSize: 10)),
          ],
        ),
      ),
    );
  }
}