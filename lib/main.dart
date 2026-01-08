import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// pages
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';
import 'pages/admin_page.dart'; // tambahkan ini
import 'pages/info_bangka_page.dart';
import 'pages/makanan_page.dart';
import 'pages/pakaian_tari_page.dart';
import 'pages/rumah_tradisi_page.dart';
import 'pages/chat_ai_page.dart';
import 'pages/form_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Informasi Mengenai Bangka Belitung',

      theme: ThemeData(
        primaryColor: const Color(0xFF0077B6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0077B6),
        ),
        useMaterial3: true,
      ),

      home: const LoginPage(),

      routes: {
        '/home': (context) => const HomePage(),
        '/admin': (context) => const AdminPage(), // tambahkan route admin
        '/register': (context) => const RegisterPage(),
        '/info': (context) => const InfoBangkaPage(),
        '/makanan': (context) => const MakananPage(),
        '/pakaian': (context) => const PakaianTariPage(),
        '/rumah': (context) => const RumahTradisiPage(),
        '/chat-ai': (context) => const ChatPage(),
        '/form': (context) => const SaranPage(),
      },
    );
  }
}
