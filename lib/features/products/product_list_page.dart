// lib/features/products/product_list_page.dart
import 'package:flutter/material.dart';
import '../../widgets/app_bottom_nav.dart';
import '../home/home_page.dart';
import '../home/kategori_page.dart';
import '../../features/cart/cart_page.dart';
import '../../features/favorite/favorite_page.dart';
import './product_detail_page.dart'; // ✅ pastikan path benar
import '../profile/profile_page.dart';
import '../../services/api_service.dart'; // ✅ tambahin ini

class ProductListPage extends StatefulWidget {
  final String initialCategory;

  const ProductListPage({super.key, this.initialCategory = "Semua"});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  List<String> categories = ["Semua", "Terbaru", "Peralatan Lab", "Skafasa"];
  int selectedCategoryIndex = 0;
  bool showFilterModal = false;
  
  List<dynamic> _products = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    selectedCategoryIndex = categories.indexOf(widget.initialCategory);
    if (selectedCategoryIndex == -1) selectedCategoryIndex = 0;
    _fetchProducts();
  }

  Future<void> _fetchProducts() async {
    final products = await ApiService.getProducts();
    setState(() {
      _products = products;
      _isLoading = false;
    });
  }

  // Filter sederhana (by category name di field `nama_kategori`)
  List<dynamic> _getFilteredProducts() {
    final category = categories[selectedCategoryIndex];
    if (category == "Semua") return _products;
    if (category == "Terbaru") return _products.take(4).toList(); // dummy: 4 terbaru

    // Filter by nama_kategori (sesuaikan dengan backend)
    return _products.where((p) => 
      (p['nama_kategori']?.toString().toLowerCase() ?? '').contains(category.toLowerCase())
    ).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = _getFilteredProducts();

    return Scaffold(
      appBar: AppBar(
        title: Text("Catalog ${widget.initialCategory}"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        actions: [
          IconButton(
            onPressed: () => setState(() => showFilterModal = true),
            icon: const Icon(Icons.filter_alt_outlined, color: Colors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.black),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFD8F5E0), Color(0xFFFFF7C0)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ElevatedButton(
                        onPressed: () => setState(() => selectedCategoryIndex = index),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: selectedCategoryIndex == index
                              ? Color(0xFF1B8A3B)
                              : Colors.white,
                          foregroundColor: selectedCategoryIndex == index
                              ? Colors.white
                              : Colors.black,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          elevation: 0,
                        ),
                        child: Text(categories[index]),
                      ),
                    );
                  },
                ),
              ),
              if (showFilterModal)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    border: Border(top: BorderSide(color: Colors.grey[300]!)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text("Filter", style: TextStyle(fontWeight: FontWeight.bold)),
                          const Spacer(),
                          TextButton(onPressed: () => setState(() => showFilterModal = false), child: const Text("Tutup")),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text("Harga", style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(child: TextField(decoration: InputDecoration(hintText: "MIN", border: OutlineInputBorder()))),
                          const SizedBox(width: 8),
                          const Text("-"),
                          const SizedBox(width: 8),
                          Expanded(child: TextField(decoration: InputDecoration(hintText: "MAX", border: OutlineInputBorder()))),
                        ],
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: _isLoading
                    ? Center(child: CircularProgressIndicator())
                    : filteredProducts.isEmpty
                        ? Center(child: Text("Tidak ada produk di kategori ini"))
                        : GridView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: filteredProducts.length,
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.8,
                            ),
                            itemBuilder: (context, index) {
                              final p = filteredProducts[index];
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ProductDetailPage(product: p),
                                    ),
                                  );
                                },
                                child: Card(
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Stack(
                                        children: [
                                          Container(
                                            width: double.infinity,
                                            height: 120,
                                            color: Colors.grey[200],
                                            child: const Center(child: Icon(Icons.image, size: 32, color: Colors.grey)),
                                          ),
                                          Positioned(
                                            top: 8,
                                            right: 8,
                                            child: IconButton(
                                              onPressed: () {},
                                              icon: const Icon(Icons.favorite_border, color: Colors.grey),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              p['nama_produk'] ?? 'Produk',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(fontWeight: FontWeight.bold),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              'Rp ${(p['harga_produk'] ?? 0).toString()}',
                                              style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B8A3B)),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
              ),
            ],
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
          Navigator.pushReplacement(context, PageRouteBuilder(
            pageBuilder: (_, __, ___) => routes[index],
            transitionDuration: Duration.zero,
            transitionsBuilder: (_, __, ___, child) => child,
          ));
        },
      ),
    );
  }
}