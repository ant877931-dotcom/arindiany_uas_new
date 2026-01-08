import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapsPage extends StatelessWidget {
  MapsPage({super.key});

  // daftar lokasi (tidak const agar lebih aman bila ada tipe non-const)
  final List<Map<String, dynamic>> locations = [
    {
      "name": "Polman Babel",
      "address": "Sungailiat",
      "latLng": LatLng(-1.8521653799913487, 106.13144166703823),
    },
    {
      "name": "Pantai Pasir Padi",
      "address": "Pangkal Pinang",
      "latLng": LatLng(-2.1028681314419577, 106.17513666569134),
    },
    {
      "name": "Pantai Jambosag",
      "address": "Sungailiat",
      "latLng": LatLng(-1.798892680136363, 106.11998837258953),
    },
  ];

  void _showPlaceInfo(BuildContext context, String name, String address) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(name),
        content: Text('Alamat: $address'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final center = LatLng(-1.87, 106.15);

    return Scaffold(
      appBar: AppBar(title: const Text('Peta Lokasi')),
      body: FlutterMap(
        // gunakan properti sesuai versi flutter_map 4.x (center & zoom)
        options: MapOptions(
          center: center,
          zoom: 12,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            // userAgentPackageName: 'com.example.flutter_map_app',
          ),

          // MarkerLayer menerima daftar Marker
          MarkerLayer(
            markers: locations.map((place) {
              final LatLng point = place['latLng'] as LatLng;
              final String name = place['name'] as String;
              final String address = place['address'] as String;

              return Marker(
                point: point,
                width: 120,
                height: 120,
                // Ganti 'builder' dengan 'child'
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _showPlaceInfo(
                      context, name, address), // Gunakan context dari build
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.location_on,
                          color: Colors.red, size: 40),
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.85),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          name,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
