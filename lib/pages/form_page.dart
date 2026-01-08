import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SaranPage extends StatefulWidget {
  const SaranPage({super.key});

  @override
  State<SaranPage> createState() => _SaranPageState();
}

class _SaranPageState extends State<SaranPage> {
  final namaController = TextEditingController();
  final saranController = TextEditingController();
  final emailController = TextEditingController(); // Tambahan opsional: Email
  bool _isLoading = false;

  Future<void> simpanSaran() async {
    if (_isLoading) return;

    final nama = namaController.text.trim();
    final saran = saranController.text.trim();

    // Validasi sederhana
    if (nama.isEmpty || saran.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Nama dan Saran tidak boleh kosong."),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Simpan ke Firestore
      await FirebaseFirestore.instance.collection("saran").add({
        "nama": nama,
        "saran": saran,
        "email": emailController.text.trim(), // Opsional
        "tanggal": FieldValue
            .serverTimestamp(), // Gunakan server timestamp agar waktu konsisten
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Terima kasih! Saran berhasil dikirim."),
            backgroundColor: Colors.green,
          ),
        );

        // Bersihkan form
        namaController.clear();
        saranController.clear();
        emailController.clear();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Gagal mengirim saran: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menggunakan extend agar gradient memenuhi layar sampai status bar
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Kirim Saran & Kritik",
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 12,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.feedback_rounded,
                      size: 60,
                      color: Color(0xFF00B4DB),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Suara Anda Berarti",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0077B6),
                      ),
                    ),
                    const Text(
                      "Bantu kami menjadi lebih baik",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 25),

                    // Input Nama
                    _buildTextField(
                      controller: namaController,
                      label: "Nama Lengkap",
                      icon: Icons.person,
                      enabled: !_isLoading,
                    ),
                    const SizedBox(height: 15),

                    // Input Email (Opsional)
                    _buildTextField(
                      controller: emailController,
                      label: "Email (Opsional)",
                      icon: Icons.alternate_email,
                      enabled: !_isLoading,
                    ),
                    const SizedBox(height: 15),

                    // Input Saran
                    _buildTextField(
                      controller: saranController,
                      label: "Saran & Kritik",
                      icon: Icons.chat_bubble_outline,
                      maxLines: 5,
                      enabled: !_isLoading,
                    ),
                    const SizedBox(height: 25),

                    // Tombol Kirim
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : simpanSaran,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0077B6),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 5,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 3,
                                ),
                              )
                            : const Text(
                                "Kirim Sekarang",
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Helper Widget untuk TextField agar kode lebih rapi
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    required bool enabled,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF0083B0)),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF0083B0), width: 2),
        ),
      ),
    );
  }
}
