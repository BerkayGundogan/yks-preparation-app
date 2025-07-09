import 'package:flutter/material.dart';
import 'dersler.dart';
import 'test.dart';

class OyunMenusu extends StatelessWidget {
  OyunMenusu({super.key});

  final List<Dersler> dersler = [
    Dersler(ders: 'Türkçe', ikon: Icons.language),
    Dersler(ders: 'Matematik', ikon: Icons.calculate),
    Dersler(ders: 'Fizik', ikon: Icons.science),
    Dersler(ders: 'Kimya', ikon: Icons.bubble_chart),
    Dersler(ders: 'Biyoloji', ikon: Icons.biotech),
    Dersler(ders: 'Felsefe', ikon: Icons.psychology),
    Dersler(ders: 'Din Kültürü', ikon: Icons.self_improvement),
    Dersler(ders: 'Edebiyat', ikon: Icons.book),
    Dersler(ders: 'Coğrafya', ikon: Icons.public),
    Dersler(ders: 'Tarih', ikon: Icons.history_edu)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ders Seçimi'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: List.generate(dersler.length, (index) {
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TestEkrani(
                      dersAdi: dersler[index].ders,
                    ),
                  ),
                );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(dersler[index].ikon, size: 40, color: Colors.white),
                  const SizedBox(height: 10),
                  Text(
                    dersler[index].ders,
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                  )
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
