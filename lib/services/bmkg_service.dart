import 'dart:convert';
import 'package:http/http.dart' as http;

class BMKGService {
  static const String _gempaUrl = "https://data.bmkg.go.id/DataMKG/TEWS/autogempa.json";

  Future<Map<String, dynamic>?> getGempaTerkini() async {
    try {
      final response = await http.get(Uri.parse(_gempaUrl));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return jsonData['Infogempa']['gempa'];
      }
    } catch (e) {
      print("Error getGempa: $e");
    }
    return null;
  }
}