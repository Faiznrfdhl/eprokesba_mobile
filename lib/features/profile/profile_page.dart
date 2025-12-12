// lib/features/profile/profile_page.dart
import 'package:flutter/material.dart';
import '../../widgets/app_bottom_nav.dart';
import '../home/home_page.dart';
import '../home/kategori_page.dart';
import '../../features/cart/cart_page.dart';
import '../../features/favorite/favorite_page.dart';
import 'edit_profile_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Saya"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF03731F),
              Color(0xFFFFF7C0),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header: Avatar + Nama + Email
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFFD8F5E0).withOpacity(0.3), // hijau muda transparan
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage("assets/images/profile.jpg"),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "User Pembeli",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "user@gmail.com",
                            style: TextStyle(fontSize: 14),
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
                      child: Text("Edit Profil", style: TextStyle(color: Colors.black)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // List Item
              _buildProfileItem(
                context,
                title: "Pesanan Saya",
                subtitle: "Sudah ada 12 pesanan",
                icon: Icons.shopping_cart_outlined,
              ),
              const Divider(height: 1, thickness: 1, indent: 16, endIndent: 16),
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
      bottomNavigationBar: AppBottomNav(
        currentIndex: 4,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, __, ___) => const HomePage(),
                  transitionDuration: Duration.zero,
                  transitionsBuilder: (_, __, ___, child) => child,
                ),
              );
              break;
            case 1:
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, __, ___) => const KategoriPage(),
                  transitionDuration: Duration.zero,
                  transitionsBuilder: (_, __, ___, child) => child,
                ),
              );
              break;
            case 2:
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, __, ___) => const CartPage(),
                  transitionDuration: Duration.zero,
                  transitionsBuilder: (_, __, ___, child) => child,
                ),
              );
              break;
            case 3:
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, __, ___) => const FavoritePage(),
                  transitionDuration: Duration.zero,
                  transitionsBuilder: (_, __, ___, child) => child,
                ),
              );
              break;
            case 4:
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, __, ___) => const ProfilePage(),
                  transitionDuration: Duration.zero,
                  transitionsBuilder: (_, __, ___, child) => child,
                ),
              );
              break;
          }
        },
      ),    
    );
  }

  Widget _buildProfileItem(BuildContext context,{
    required String title,
    String? subtitle,
    required IconData icon,
    bool isLast = false,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$title clicked")),
        );
      },
      contentPadding: EdgeInsets.symmetric(horizontal: 16),
      visualDensity: VisualDensity.compact,
    );
  }
}