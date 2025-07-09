import 'package:flutter/material.dart';
import 'oyunMenüsü.dart';

class SonucEkrani extends StatelessWidget {
  final int toplamSoru;
  final int dogruSayisi;

  const SonucEkrani({
    super.key,
    required this.toplamSoru,
    required this.dogruSayisi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text('Sonuçlar'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Test Bitti!',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              'Doğru Sayısı: $dogruSayisi / $toplamSoru',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => OyunMenusu()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
              ),
              child: const Text('Ana Menüye Dön'),
            )
          ],
        ),
      ),
    );
  }
}
