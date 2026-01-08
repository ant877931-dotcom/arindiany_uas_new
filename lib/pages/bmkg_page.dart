import 'package:flutter/material.dart';
import '../services/bmkg_service.dart';

class BMKGPage extends StatefulWidget {
  const BMKGPage({super.key});

  @override
  State<BMKGPage> createState() => _BMKGPageState();
}

class _BMKGPageState extends State<BMKGPage> {
  Map<String, dynamic>? dataGempa;

  @override
  void initState() {
    super.initState();
    fetchGempa();
  }

  void fetchGempa() async {
    final data = await BMKGService().getGempaTerkini();
    setState(() => dataGempa = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Tidak ada appBar transparan, tetap bisa ditambahkan jika mau
      body: Container(
        width: double.infinity,
        height: double.infinity, // pastikan full layar
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF00B4DB), // biru terang
              Color(0xFF0083B0), // biru gelap
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: dataGempa == null
            ? const Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                ),
              )
            : Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Tanggal: ${dataGempa!['Tanggal']}",
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    Text(
                      "Jam: ${dataGempa!['Jam']}",
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    Text(
                      "Magnitude: ${dataGempa!['Magnitude']}",
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    Text(
                      "Kedalaman: ${dataGempa!['Kedalaman']}",
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    Text(
                      "Wilayah: ${dataGempa!['Wilayah']}",
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
