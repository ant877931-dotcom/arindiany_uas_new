import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'login_page.dart'; // pastikan import LoginPage

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // body full layar
      body: Stack(
        children: [
          // background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF00B4DB),
                  Color(0xFF0083B0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // konten utama
          Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 80),

                  const Text(
                    'Kebudayaan Bangka Belitung',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      'Menjelajahi Keindahan Alam & Budaya Negeri Serumpun Sebalai',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF0083B0),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/info');
                    },
                    icon: const Icon(Icons.explore),
                    label: const Text('Jelajahi Sekarang'),
                  ),

                  const SizedBox(height: 200),
                ],
              ),
            ),
          ),

          // Lottie di bawah
          Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              height: 200,
              child: Lottie.asset(
                'assets/lottie/water_flow.json',
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 Tombol Logout kanan bawah (biru)
          Positioned(
            bottom: 30,
            right: 20,
            child: FloatingActionButton.extended(
              backgroundColor: const Color(0xFF00B4DB), // biru laut cerah
              icon: const Icon(Icons.logout),
              label: const Text(
                'Logout',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginPage(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
