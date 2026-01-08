import 'package:flutter/material.dart';

class FormTiketPage extends StatefulWidget {
  const FormTiketPage({super.key});

  @override
  State<FormTiketPage> createState() => _FormTiketPageState();
}

class _FormTiketPageState extends State<FormTiketPage> {
  
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _jumlahController = TextEditingController();
  final TextEditingController _hargaController = TextEditingController();
  
  void _kirimForm() {
    String nama = _namaController.text.trim();
    String jumlahStr = _jumlahController.text.trim();
    String hargaStr = _hargaController.text.trim();
  
   
    if (nama.isEmpty || jumlahStr.isEmpty || hargaStr.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua kolom wajib diisi!'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }
     int? total=hitungTotalDariString(jumlahStr,hargaStr);
     if(total==null){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua kolom wajib diisi!'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
     }
 
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: Colors.teal.shade50,
          title: const Text(
            'Data Terkirim',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          content: Text(
            'Nama: $nama\nJumlah: $jumlahStr\nHarga: $hargaStr\nTotal: $total',
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              
                _namaController.clear();
                _jumlahController.clear();
                _hargaController.clear();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Tiket'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _jumlahController,
                decoration: const InputDecoration(
                  labelText: 'jumlah',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _hargaController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'harga tiket',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _kirimForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Kirim',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
int? hitungTotalDariString(String jumlahStr, String hargaStr){
  try{
    int jumlah = int.parse(jumlahStr);
    int harga = int.parse(hargaStr);
    return jumlah*harga;
  }catch(e){
    return null;
  }
}