// lib/features/cart/shipping_addresses_page.dart
import 'package:flutter/material.dart';
import '../../widgets/app_bottom_nav.dart';
import '../home/home_page.dart';
import '../home/kategori_page.dart';
import '../favorite/favorite_page.dart';
import '../profile/profile_page.dart';
import 'add_shipping_address_page.dart';
import '../cart/cart_page.dart';

class ShippingAddressesPage extends StatelessWidget {
  const ShippingAddressesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Alamat Penerima"),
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
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddShippingAddressPage()),
              );
            },
            icon: const Icon(Icons.add, color: Colors.black),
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
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: 3,
            itemBuilder: (context, index) {
              return _buildAddressItem(context, index);
            },
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 2,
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

  Widget _buildAddressItem(BuildContext context, int index) {
    // ✅ Pastikan semua value di-cast ke tipe yang benar
    final addresses = [
      {
        "name": "Jane Doe",
        "address": "3 Newbridge Court\nChino Hills, CA 91709, United States",
        "isDefault": true,
      },
      {
        "name": "John Doe",
        "address": "3 Newbridge Court\nChino Hills, CA 91709, United States",
        "isDefault": false,
      },
      {
        "name": "John Doe",
        "address": "51 Riverside\nChino Hills, CA 91709, United States",
        "isDefault": false,
      },
    ];

    // ✅ Cast ke String & bool
    final name = addresses[index]["name"] as String;
    final address = addresses[index]["address"] as String;
    final isDefault = addresses[index]["isDefault"] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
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
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name, // ✅ udah string
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(address), // ✅ udah string
                  ],
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text("Edit", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Checkbox(
                value: isDefault, // ✅ udah bool
                onChanged: (value) {},
              ),
              Text("Use as the shipping address"),
            ],
          ),
        ],
      ),
    );
  }
}