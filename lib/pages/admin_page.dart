import 'package:flutter/material.dart';
import 'login_page.dart';
import 'crud_page.dart'; // Pastikan import ini ada

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Admin'),
        backgroundColor: const Color(0xFF0077B6),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // Hilangkan tombol back
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selamat Datang, Admin!',
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0077B6)),
            ),
            const Text(
              'Silakan pilih data yang ingin dikelola:',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),

            // Menu 1: Makanan
            _buildAdminMenu(
              context,
              'Kelola Makanan Khas',
              'Tambah, Edit, Hapus Data Makanan',
              Icons.restaurant_menu,
              Colors.orange,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ManageDataPage(
                    title: 'Manajemen Makanan',
                    collectionName: 'makanan', // Nama koleksi di Firebase
                  ),
                ),
              ),
            ),

            // Menu 2: Pakaian & Tari
            _buildAdminMenu(
              context,
              'Kelola Pakaian & Tari',
              'Manajemen budaya Pakaian & Tarian',
              Icons.accessibility_new,
              Colors.purple,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ManageDataPage(
                    title: 'Manajemen Pakaian & Tari',
                    collectionName: 'pakaian_tari', // Nama koleksi di Firebase
                  ),
                ),
              ),
            ),

            // Menu 3: Rumah Adat
            _buildAdminMenu(
              context,
              'Kelola Rumah Adat',
              'Manajemen informasi Rumah Adat',
              Icons.home_work,
              Colors.brown,
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ManageDataPage(
                    title: 'Manajemen Rumah Adat',
                    collectionName: 'rumah_adat', // Nama koleksi di Firebase
                  ),
                ),
              ),
            ),

            const Spacer(),

            // Tombol Logout
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text('Logout',
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminMenu(BuildContext context, String title, String subtitle,
      IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 30),
        ),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        subtitle: Text(subtitle),
        trailing:
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}
