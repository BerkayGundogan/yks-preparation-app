import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(ChatPage());
}

class ChatPage extends StatefulWidget {
  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  bool _isLoading = false;
  List<Map<String, String>> _mesajlar = [];

  Future<void> _sendMessage() async {
    final String apiKey = '8d28d2e1da4691796a082d2c5d69530fc3a149a4cc1d517c6a528dd0094a2655';
    final String apiUrl = 'https://api.together.xyz/v1/chat/completions';
    final String kullaniciMesaji = _controller.text.trim();

    if (kullaniciMesaji.isEmpty) return;

    setState(() {
      _isLoading = true;
      _mesajlar.add({'role': 'user', 'content': kullaniciMesaji});
      _controller.clear();
    });

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': 'meta-llama/Meta-Llama-3.1-8B-Instruct-Turbo',
          'messages': [
            {'role': 'user', 'content': kullaniciMesaji}
          ],
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final String content = data['choices'][0]['message']['content'];
        setState(() {
          _mesajlar.add({'role': 'bot', 'content': content});
        });
      } else {
        setState(() {
          _mesajlar.add({'role': 'bot', 'content': 'Hata: ${response.statusCode}'});
        });
      }
    } catch (e) {
      setState(() {
        _mesajlar.add({'role': 'bot', 'content': 'Bir hata oluştu: $e'});
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text('Yapay Zeka Yardımcın'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              reverse: true,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: _mesajlar.map((mesaj) {
                    bool isUser = mesaj['role'] == 'user';
                    return Align(
                      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                      child: Card(
                        color: isUser ? Colors.blueGrey[200] : Colors.white54,
                        child: Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(mesaj['content'] ?? '',
                              style: TextStyle(fontSize: 16)),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          if (_isLoading) CircularProgressIndicator(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: "AI'a soru sorun",
                  border: OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: _isLoading ? null : _sendMessage,
                    icon: Icon(Icons.send),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
