import 'package:flutter/material.dart';
import 'package:uas_arindiany/pages/bmkg_page.dart';
import 'package:uas_arindiany/pages/chat_ai_page.dart';
import 'package:uas_arindiany/pages/maps_page.dart';
// pastikan path benar

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Color(0xFF0083B0),
            ),
            child: Center(
              child: Text(
                'Kebudayaan Bangka Belitung',
                style: TextStyle(color: Colors.white, fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          // --- MENU EXISTING ---
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Beranda'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/home');
            },
          ),
          ListTile(
            leading: const Icon(Icons.fastfood, color: Colors.teal),
            title: const Text('Makanan Khas'),
            onTap: () {
              Navigator.pushNamed(context, '/makanan');
            },
          ),
          ListTile(
            leading: const Icon(Icons.people_alt, color: Colors.orange),
            title: const Text('Pakaian & Tari Tradisional'),
            onTap: () {
              Navigator.pushNamed(context, '/pakaian');
            },
          ),
          ListTile(
            leading: const Icon(Icons.house, color: Colors.blue),
            title: const Text('Rumah Tradisional'),
            onTap: () {
              Navigator.pushNamed(context, '/rumah');
            },
          ),

          const Divider(),

          // FORM SARAN
          ListTile(
            leading: const Icon(Icons.feedback, color: Colors.pink),
            title: const Text('Form Saran & Kritik'),
            onTap: () {
              Navigator.pushNamed(context, '/form');
            },
          ),

          // --- CHAT AI MENU ---
          ListTile(
            leading: const Icon(Icons.smart_toy, color: Colors.purple),
            title: const Text('Chat AI'),
            onTap: () {
              Navigator.pop(context); // tutup drawer
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ChatPage(),
                ),
              );
            },
          ),
          // --- MAPS MENU (Ikon diperbarui) ---
          ListTile(
            leading: const Icon(Icons.map, color: Colors.blue),
            title: const Text('Maps'),
            onTap: () {
              Navigator.pop(context); // tutup drawer
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MapsPage(),
                ),
              );
            },
          ),
          // --- BMKG MENU (Ikon diperbarui) ---
          ListTile(
            leading: const Icon(Icons.cloud, color: Colors.amber),
            title: const Text('BMKG'),
            onTap: () {
              Navigator.pop(context); // tutup drawer
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BMKGPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
