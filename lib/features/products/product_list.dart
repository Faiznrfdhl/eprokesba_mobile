import 'package:flutter/material.dart';
import '/../widgets/app_bottom_nav.dart';
import 'detail_product.dart';

class ProductList extends StatelessWidget {
  final String initialCategory;

  const ProductList({
    super.key,
    required this.initialCategory,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Produk: $initialCategory"),
        backgroundColor: const Color(0xFF1B8A3B),
      ),

      bottomNavigationBar: AppBottomNav(
        currentIndex: 0,
        onTap: (index) {
          print("BottomNav tapped index: $index");
        },
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text("Produk 1"),
            subtitle: const Text("Rp 50.000"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const DetailProduct(),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
