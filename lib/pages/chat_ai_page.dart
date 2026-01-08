import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ChatPage extends StatefulWidget{
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage>{
  final TextEditingController _controller = TextEditingController();
  final List<Map<String,String>> _message =[];
  bool _isloading = false;
final String apiKey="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";
  
  // URL endpoint OpenRouter (sudah benar)
  final String apiUrl = "https://openrouter.ai/api/v1/chat/completions";

  Future<void> sendMessage(String text) async{
    if(text.isEmpty || _isloading) return;

    // Tambahkan pesan user ke daftar pesan
    setState(() {
      _message.add({"role":"user","content":text});
      _isloading = true;
    });

    _controller.clear();

    try{
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          // OpenRouter membutuhkan otorisasi Bearer
          "Authorization": "Bearer $apiKey", 
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "model":"mistralai/mistral-7b-instruct",
          "messages": _message, // Mengirim semua riwayat pesan
        }),
      );

      // Cek jika HTTP status code bukan 200 (OK)
      if (response.statusCode != 200) {
        throw Exception("Gagal terhubung ke AI. Status Code: ${response.statusCode}");
      }

      final data = jsonDecode(response.body);
      final reply = data["choices"][0]["message"]["content"];

      // Tambahkan balasan AI
      setState(() {
        _message.add({"role":"assistant","content":reply});
      });
      
    } catch (e) {
      // 1. Tampilkan Error di dalam chat bubble
      setState(() {
        _message.add({
          "role":"assistant",
          "content": "Terjadi Error dalam pengiriman pesan. Coba cek koneksi internet atau API Key Anda. Detail: $e",
        });
      });
    }
    
    // 2. Akhiri loading state
    setState(() {
      _isloading=false;
    });
  }

  // Desain
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chat AI"),
        backgroundColor: const Color(0xFF0083B0),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true, // Tampilkan pesan terbaru di bawah
              padding: const EdgeInsets.all(12),
              itemCount: _message.length,
              itemBuilder: (context, index){
         
                final msg = _message[_message.length - 1 - index]; 
                final isUser = msg["role"] == "user";
                
                return Align(
                  alignment: 
                    isUser? Alignment.centerRight:Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.8, // Batasi lebar pesan
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: 
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                    decoration: BoxDecoration(
                      color: isUser 
                          ? Colors.blue.shade600 // Warna user lebih cerah
                          : Colors.grey.shade700, // Warna AI agak gelap
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(12),
                        topRight: const Radius.circular(12),
                        bottomLeft: isUser 
                            ? const Radius.circular(12) 
                            : const Radius.circular(0),
                        bottomRight: isUser 
                            ? const Radius.circular(0) 
                            : const Radius.circular(12),
                      ),
                    ),
                    child: Text(
                      msg["content"]??'',
              
                      style: const TextStyle(fontSize: 16, color: Colors.white), 
                    ),
                  ),
                );

              },
            )
          ),

          // Loading indicator
          if(_isloading)
          const Padding(
            padding: EdgeInsets.all(8),
            child: CircularProgressIndicator(
              color: Color(0xFF0083B0),
            ),
          ),

          // Input field
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    enabled: !_isloading, // Nonaktifkan saat loading
                    decoration: InputDecoration(
                      hintText: "Tulis Pesan..",
                      border: const OutlineInputBorder(),
                      suffixIcon: _isloading 
                          ? const Padding(
                              padding: EdgeInsets.all(14.0),
                              child: Text('Mengirim...', style: TextStyle(color: Colors.grey)),
                            )
                          : null,
                    ),
                    onSubmitted: sendMessage,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFF0083B0)),
                  onPressed: _isloading 
                      ? null 
                      : ()=>sendMessage(_controller.text),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}