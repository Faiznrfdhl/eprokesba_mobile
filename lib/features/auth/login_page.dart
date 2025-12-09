import 'package:flutter/material.dart';
import '/widgets/background.dart';
import '/widgets/custom_input.dart';
import 'register_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ✅ Background full screen (pakai widget lama kamu)
          const AppBackground(
            child: SizedBox.expand(), // ini yang bikin background ngisi penuh layar
          ),

          // ✅ Konten di atas background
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
                  const CustomInput(label: "Email", showCheck: true),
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

                  // Tombol Masuk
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
                      onPressed: () {},
                      child: const Text(
                        "Masuk",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),

                  Center(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const RegisterPage()),
                        );
                      },
                      child: const Text(
                        "Belum punya akun? Daftar disini",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Center(child: Text("Atau login lewat Google")),

                  const SizedBox(height: 16),

                  Center(
                    child: Image.asset(
                      "lib/assets/images/google-logo.png",
                      width: 60,
                    ),
                  ),

                  // ✅ Jaga jarak bawah agar tidak nempel ke edge
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}