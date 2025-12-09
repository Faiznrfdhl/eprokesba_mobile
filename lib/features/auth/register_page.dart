import 'package:flutter/material.dart';
import '/widgets/background.dart';
import '/widgets/custom_input.dart';
import 'login_page.dart';
class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Daftar",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 30),
                const CustomInput(label: "Name", showCheck: true),
                const CustomInput(label: "Email"),
                const CustomInput(label: "Password", obscure: true),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("Sudah punya akun?"),
                    const SizedBox(width: 4),
                    InkWell(
                      onTap: () {
                        Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const LoginPage()));
                      },
                      child: Text(
                        "→",
                        style: TextStyle(
                          color: Colors.green.shade800,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Daftar",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                const Center(child: Text("Atau login lewat Google")),

                const SizedBox(height: 16),

                Center(
                  child: Image.asset(
                    "lib/assets/images/google-logo.png",
                    width: 60,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
