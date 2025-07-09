import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';

class RenkOyunu extends StatefulWidget {
  const RenkOyunu({super.key});

  @override
  State<RenkOyunu> createState() => _RenkOyunuState();
}

class _RenkOyunuState extends State<RenkOyunu> {
  bool oyunBasladi = false;
  bool oyunBitti = false;

  final List<String> kelimeler = ['Kırmızı', 'Mavi', 'Yeşil', 'Sarı'];
  final List<Color> renkler = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
  ];

  int puan = 0;
  String gosterilecekKelime = 'Kırmızı';
  Color gosterilecekRenk = Colors.red;
  Timer? oyunSuresi;
  int kalanSaniye = 30;

  void yeniSoru() {
    if (!oyunBasladi || oyunBitti) return;
    final rnd = Random();
    gosterilecekKelime = kelimeler[rnd.nextInt(kelimeler.length)];
    gosterilecekRenk = renkler[rnd.nextInt(renkler.length)];
    setState(() {});
  }

  void cevapKontrol(Color secilenRenk) {
    if (!oyunBasladi || oyunBitti) return;
    if (secilenRenk == gosterilecekRenk) {
      setState(() {
        puan++;
      });
      yeniSoru();
    } else {
      bitir();
    }
  }

  void baslatTimer() {
    oyunSuresi = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => kalanSaniye--);
      if (kalanSaniye <= 0) {
        bitir();
      }
    });
  }

  void bitir() {
    oyunBitti = true;
    oyunSuresi?.cancel();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        contentPadding: const EdgeInsets.all(16),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Oyun Bitti",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "Toplam Puan: $puan",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() {
                      oyunBasladi = true;
                      oyunBitti = false;
                      puan = 0;
                      kalanSaniye = 30;
                      yeniSoru();
                      baslatTimer();
                    });
                  },
                  child: const Text("Yeniden Başla"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  child: const Text("Ana Sayfa"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    oyunSuresi?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Renk Oyunu')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (!oyunBasladi) ...[
              const Center(
                child: Text(
                  'Renk Oyunu: Yazının rengini doğru seç!\nYanlış seçim veya süre bitince oyun sona erer.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      oyunBasladi = true;
                      oyunBitti = false;
                      puan = 0;
                      kalanSaniye = 30;
                      yeniSoru();
                      baslatTimer();
                    });
                  },
                  child: const Text("Oyunu Başlat"),
                ),
              ),
            ] else ...[
              Center(
                child: Text(
                  'Süre: $kalanSaniye saniye',
                  style: const TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  gosterilecekKelime,
                  style: TextStyle(fontSize: 40, color: gosterilecekRenk),
                ),
              ),
              const SizedBox(height: 20),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: renkler.sublist(0, 2).map((renk) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: renk,
                          ),
                          onPressed: () => cevapKontrol(renk),
                          child: const SizedBox(width: 60, height: 40),
                        ),
                      );
                    }).toList(),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: renkler.sublist(2, 4).map((renk) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: renk,
                          ),
                          onPressed: () => cevapKontrol(renk),
                          child: const SizedBox(width: 60, height: 40),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Center(
                child: Text(
                  'Puan: $puan',
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
