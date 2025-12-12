import 'package:flutter/material.dart';
import '/../widgets/app_bottom_nav.dart';

class DetailProduct extends StatelessWidget {
  const DetailProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Produk"),
        backgroundColor: const Color(0xFF1B8A3B),
      ),

      // 👉 FIX DI SINI
      bottomNavigationBar: AppBottomNav(
        currentIndex: 0,
        onTap: (index) {
          print("BottomNav tapped index: $index");
        },
      ),

      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text("Detail produk tampil di sini."),
      ),
    );
  }
}
