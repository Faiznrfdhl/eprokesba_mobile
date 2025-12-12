// lib/main_shell.dart
import 'package:flutter/material.dart';
import 'features/home/home_page.dart';
import 'features/home/kategori_page.dart';
import 'features/cart/cart_page.dart';
import 'features/favorite/favorite_page.dart';
import 'features/profile/profile_page.dart';
import 'widgets/app_bottom_nav.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const KategoriPage(),
    const CartPage(),
    const FavoritePage(),
    const ProfilePage(),
  ];

  void _onTap(int index) {
    if (_currentIndex != index) {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _onTap,
      ),
    );
  }
}