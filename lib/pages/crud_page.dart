import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Halaman Utama List Data (CRUD)
class ManageDataPage extends StatelessWidget {
  final String title;
  final String collectionName; // 'makanan', 'pakaian_tari', atau 'rumah_adat'

  const ManageDataPage({
    super.key,
    required this.title,
    required this.collectionName,
  });

  // Fungsi Hapus
  void _deleteData(String docId, BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Konfirmasi Hapus"),
        content: const Text("Yakin ingin menghapus data ini secara permanen?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection(collectionName)
                  .doc(docId)
                  .delete();
              if (context.mounted) {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Data berhasil dihapus")),
                );
              }
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF0077B6),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF0077B6),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          // Ke Halaman Form (Mode Tambah)
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  FormEntryPage(collectionName: collectionName),
            ),
          );
        },
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream:
            FirebaseFirestore.instance.collection(collectionName).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.folder_open, size: 60, color: Colors.grey),
                  const SizedBox(height: 10),
                  Text("Belum ada data di $title"),
                ],
              ),
            );
          }

          final data = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: data.length,
            itemBuilder: (context, index) {
              var item = data[index];
              var itemData = item.data() as Map<String, dynamic>;

              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    // --- UPDATE: Menggunakan Image.network ---
                    child: Image.network(
                      itemData['gambar'] ?? '',
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      // Loading builder (saat gambar sedang dimuat)
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          width: 60,
                          height: 60,
                          color: Colors.grey[200],
                          child: const Center(
                              child: CircularProgressIndicator(strokeWidth: 2)),
                        );
                      },
                      // Error builder (jika link salah/broken)
                      errorBuilder: (ctx, err, stack) => Container(
                        width: 60,
                        height: 60,
                        color: Colors.grey[300],
                        child:
                            const Icon(Icons.broken_image, color: Colors.grey),
                      ),
                    ),
                  ),
                  title: Text(
                    itemData['nama'] ?? 'Tanpa Nama',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    itemData['deskripsi'] ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: () {
                          // Ke Halaman Form (Mode Edit)
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FormEntryPage(
                                collectionName: collectionName,
                                docId: item.id,
                                initialData: itemData,
                              ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteData(item.id, context),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// Halaman Form (Input/Edit Data)
class FormEntryPage extends StatefulWidget {
  final String collectionName;
  final String? docId;
  final Map<String, dynamic>? initialData;

  const FormEntryPage({
    super.key,
    required this.collectionName,
    this.docId,
    this.initialData,
  });

  @override
  State<FormEntryPage> createState() => _FormEntryPageState();
}

class _FormEntryPageState extends State<FormEntryPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _gambarController = TextEditingController();
  final _deskripsiController = TextEditingController();

  // Khusus Pakaian & Tari
  final _asalController = TextEditingController();
  final _maknaController = TextEditingController();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Jika Edit, isi form dengan data lama
    if (widget.initialData != null) {
      _namaController.text = widget.initialData!['nama'] ?? '';
      _gambarController.text = widget.initialData!['gambar'] ?? '';
      _deskripsiController.text = widget.initialData!['deskripsi'] ?? '';

      if (widget.initialData!.containsKey('asal')) {
        _asalController.text = widget.initialData!['asal'];
      }
      if (widget.initialData!.containsKey('makna')) {
        _maknaController.text = widget.initialData!['makna'];
      }
    }
  }

  Future<void> _saveData() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Data dasar
    Map<String, dynamic> data = {
      'nama': _namaController.text,
      'gambar': _gambarController.text,
      'deskripsi': _deskripsiController.text,
    };

    // Tambahan field jika Pakaian Tari
    if (widget.collectionName == 'pakaian_tari') {
      data['asal'] = _asalController.text;
      data['makna'] = _maknaController.text;
    }

    try {
      if (widget.docId == null) {
        // Tambah Baru
        await FirebaseFirestore.instance
            .collection(widget.collectionName)
            .add(data);
      } else {
        // Update
        await FirebaseFirestore.instance
            .collection(widget.collectionName)
            .doc(widget.docId)
            .update(data);
      }
      if (mounted) Navigator.pop(context); // Kembali ke list
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menyimpan: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isPakaianTari = widget.collectionName == 'pakaian_tari';

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.docId == null ? 'Tambah Data' : 'Edit Data'),
        backgroundColor: const Color(0xFF0077B6),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField(_namaController, 'Nama Item', Icons.label),
              const SizedBox(height: 15),
              _buildTextField(_gambarController, 'URL Gambar (https://...)',
                  Icons.link), // Update Label
              const SizedBox(height: 5),
              const Text(
                'Info: Masukkan Link URL Gambar (bukan path local). Contoh: https://example.com/foto.jpg',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 15),
              if (isPakaianTari) ...[
                _buildTextField(_asalController, 'Asal Daerah', Icons.map),
                const SizedBox(height: 15),
                _buildTextField(
                    _maknaController, 'Makna Filosofis', Icons.lightbulb),
                const SizedBox(height: 15),
              ],
              _buildTextField(
                  _deskripsiController, 'Deskripsi Lengkap', Icons.description,
                  maxLines: 5),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _saveData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0077B6),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(color: Colors.white))
                      : const Text('SIMPAN',
                          style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String label, IconData icon,
      {int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: (val) =>
          val == null || val.isEmpty ? '$label tidak boleh kosong' : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
