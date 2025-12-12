// lib/notification_page.dart
import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notifikasi"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Container(
        color: Color(0xFFF5F5F5),
        child: ListView.builder(
          itemCount: 4,
          itemBuilder: (context, index) {
            final notifications = [
              {
                "title": "Pesanan Telah Sampai",
                "subtitle": "Periksa kemasan produk agar tidak terjadi kerusakan saat pengiriman.",
                "image": "assets/images/product.jpg",
              },
              {
                "title": "Pesanan Diperjalanan",
                "subtitle": "Chat antara penjual & pembeli",
                "image": "assets/images/product.jpg",
              },
              {
                "title": "Pesanan Sedang Dikemas",
                "subtitle": "Chat antara penjual & pembeli",
                "image": "assets/images/product.jpg",
              },
              {
                "title": "Pesanan Dibatalkan",
                "subtitle": "Chat antara penjual & pembeli",
                "image": "assets/images/product.jpg",
              },
            ];

            return ListTile(
              leading: Image.asset(
                notifications[index]["image"] as String,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
              title: Text(notifications[index]["title"] as String),
              subtitle: Text(notifications[index]["subtitle"] as String),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            );
          },
        ),
      ),
    );
  }
}