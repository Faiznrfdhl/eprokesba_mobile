// lib/features/chat/chat_page.dart
import 'package:flutter/material.dart';
import '../chat/chat_detail_page.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chat"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.store, color: Colors.white),
            ),
            title: const Text("Toko Skafasa"),
            subtitle: const Text("Chat antara penjual & pembeli"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ChatDetailPage(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}