// lib/login_page.dart
import 'package:flutter/material.dart';
import '/widgets/background.dart';
import '/widgets/custom_input.dart';
import 'register_page.dart';
import '../home/home_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background full screen
          const AppBackground(child: SizedBox.expand()),

          // Konten
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    "Masuk",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 30),
                  const CustomInput(label: "Email", showCheck: false),
                  const CustomInput(label: "Password", obscure: true),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "Lupa password?",
                      style: TextStyle(
                        color: Colors.green.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ✅ Tombol Masuk → langsung ke HomePage
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 5,
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const HomePage()),
                        );
                      },
                      child: const Text(
                        "Masuk",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32), // ✅ jarak normal

                  Center(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const RegisterPage()),
                        );
                      },
                      child: const Text("Belum punya akun? Daftar disini"),
                    ),
                  ),
                  const SizedBox(height: 10),

                  const Center(
                    child: Text(
                      "Atau login lewat Google",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 16),

                  Center(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(16),
                        elevation: 2,
                      ),
                      child: Image.asset(
                        "lib/assets/images/google-logo.png",
                        width: 32,
                        height: 32,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20), // ✅ jarak akhir normal
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}