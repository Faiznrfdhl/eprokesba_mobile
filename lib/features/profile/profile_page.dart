// lib/features/profile/profile_page.dart
import 'package:flutter/material.dart';
import '../../widgets/app_bottom_nav.dart';
import '../home/home_page.dart';
import '../home/kategori_page.dart';
import '../../features/cart/cart_page.dart';
import '../../features/favorite/favorite_page.dart';
import '../checkout/shipping_addresses_page.dart';
import 'edit_profile_page.dart';
import 'order_list_page.dart';
import 'settings_page.dart';
import 'chat_admin_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Helper: Tombol status pesanan — dibuat di dalam build() biar punya akses ke context
    Widget buildOrderStatus(String label, IconData icon, String status) {
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => OrderListPage(status: status)),
          );
        },
        child: Container(
          width: 60,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Color(0xFF2E9A5C), width: 1),
          ),
          child: Column(
            children: [
              Icon(icon, color: Color(0xFF2E9A5C), size: 24),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2E9A5C),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.message_outlined, color: Colors.black),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2E9A5C), // hijau tua
              Color(0xFFFFF7C0), // kuning lembut
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- HEADER ---
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0xFF2E9A5C),
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: const AssetImage("assets/images/profile.jpg"),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Matilda Green",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              "matildagreen@gmail.com",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const EditProfilePage()),
                          );
                        },
                        child: Text(
                          "Edit Profil",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),

                // --- BANNER ---
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 16),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Belanja lebih banyak, dan dapatkan diskon!",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 14),
                    ],
                  ),
                ),

                // --- PESANAN SAYA (Container Putih Nyatu) ---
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Pesanan Saya",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.black,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => OrderListPage(status: "Semua")),
                              );
                            },
                            child: Row(
                              children: [
                                Text(
                                  "Lihat Riwayat",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const Icon(Icons.arrow_forward_ios, size: 16),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          buildOrderStatus("Dikemas", Icons.inventory_outlined, "Dikemas"),
                          buildOrderStatus("Dikirim", Icons.local_shipping_outlined, "Dikirim"),
                          buildOrderStatus("Selesai", Icons.check_circle_outline, "Selesai"),
                          buildOrderStatus("Dibatalkan", Icons.cancel_outlined, "Dibatalkan"),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // --- LIST ITEMS ---
                _buildProfileItem(
                  context,
                  title: "Alamat Saya",
                  subtitle: "3 alamat tersedia",
                  icon: Icons.location_on_outlined,
                ),
                const Divider(height: 1, thickness: 1, indent: 16, endIndent: 16),
                _buildProfileItem(
                  context,
                  title: "Pengaturan",
                  subtitle: "Notifikasi, Password",
                  icon: Icons.settings_outlined,
                ),
                const Divider(height: 1, thickness: 1, indent: 16, endIndent: 16),
                _buildProfileItem(
                  context,
                  title: "Bantuan",
                  subtitle: "Chat Admin",
                  icon: Icons.support_agent_outlined,
                ),
                const Divider(height: 1, thickness: 1, indent: 16, endIndent: 16),
                _buildProfileItem(
                  context,
                  title: "Keluar dari akun",
                  icon: Icons.logout_outlined,
                  isLast: true,
                ),

                const SizedBox(height: 80), // jaga jarak dari bottom bar
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 4,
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

  // ✅ _buildProfileItem tetap di luar — karena butuh `context` sebagai argumen
  Widget _buildProfileItem(BuildContext context, {
    required String title,
    String? subtitle,
    required IconData icon,
    bool isLast = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.black, size: 20),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(fontSize: 14)) : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {
        if (title == "Alamat Saya") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ShippingAddressesPage()),
          );
        } else if (title == "Pengaturan") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SettingsPage()),
          );
        } else if (title == "Bantuan") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ChatAdminPage()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("$title diklik")),
          );
        }
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      visualDensity: VisualDensity.compact,
    );
  }
}