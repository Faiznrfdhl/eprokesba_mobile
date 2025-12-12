import 'package:flutter/material.dart';
import '../../widgets/app_bottom_nav.dart';
import '../home/home_page.dart';
import '../../features/cart/cart_page.dart';
import '../../features/favorite/favorite_page.dart';
import '../../features/profile/profile_page.dart';
import '../../features/products/product_list.dart'; // ← Pastikan path ini bener

class KategoriPage extends StatelessWidget {
  const KategoriPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF03731F), // Hijau tua (diperjelas dari kode sebelumnya)
              Color(0xFFFFF7C0), // Kuning muda
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.arrow_back, size: 28),
                      ),
                      Text(
                        "Kategori",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          // Bisa diisi nanti: navigasi ke search page
                        },
                        icon: Icon(Icons.search, size: 28),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Banner Utama
                Container(
                  width: double.infinity,
                  height: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: const DecorationImage(
                      image: AssetImage("assets/images/banner.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "SKAFASA",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Produk Unggulan Poltekkes Kesuma Bangsa",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // List Kategori — ✅ Sudah diklik
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      _buildCategoryItem(
                        title: "Terbaru",
                        imagePath: "assets/images/terbaru.jpg",
                        onTap: () => _navigateToProductList(context, "Terbaru"),
                      ),
                      const SizedBox(height: 16),
                      _buildCategoryItem(
                        title: "Produk Terlaris",
                        imagePath: "assets/images/terlaris.jpg",
                        onTap: () => _navigateToProductList(context, "Terlaris"),
                      ),
                      const SizedBox(height: 16),
                      _buildCategoryItem(
                        title: "Peralatan Lab",
                        imagePath: "assets/images/lab.jpg",
                        onTap: () => _navigateToProductList(context, "Peralatan"),
                      ),
                      const SizedBox(height: 16),
                      _buildCategoryItem(
                        title: "Skafasa",
                        imagePath: "assets/images/skafasa.jpg",
                        onTap: () => _navigateToProductList(context, "Skafasa"),
                      ),
                      const SizedBox(height: 16),
                      // Tombol "Lihat Semua"
                      ElevatedButton(
                        onPressed: () => _navigateToProductList(context, "Semua"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white.withOpacity(0.3),
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        ),
                        child: const Text("Lihat Semua"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 1,
        onTap: (index) {
          switch (index) {
            case 0: Navigator.pushReplacement(context, _noAnimation(const HomePage())); break;
            case 1: Navigator.pushReplacement(context, _noAnimation(const KategoriPage())); break;
            case 2: Navigator.pushReplacement(context, _noAnimation(const CartPage())); break;
            case 3: Navigator.pushReplacement(context, _noAnimation(const FavoritePage())); break;
            case 4: Navigator.pushReplacement(context, _noAnimation(const ProfilePage())); break;
          }
        },
      ),
    );
  }

  // ✅ Helper: navigasi ke halaman produk
  void _navigateToProductList(BuildContext context, String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductList(initialCategory: category),
      ),
    );
  }

  // ✅ Helper: tanpa animasi transisi
  PageRouteBuilder _noAnimation(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionDuration: Duration.zero,
      transitionsBuilder: (_, __, ___, child) => child,
    );
  }

  // ✅ Item kategori yang bisa diklik
  Widget _buildCategoryItem({
    required String title,
    required String imagePath,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  height: double.infinity,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}