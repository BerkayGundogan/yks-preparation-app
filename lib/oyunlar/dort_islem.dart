import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';

class DortIslemOyunu extends StatefulWidget {
  const DortIslemOyunu({super.key});

  @override
  State<DortIslemOyunu> createState() => _DortIslemOyunuState();
}

class _DortIslemOyunuState extends State<DortIslemOyunu> {
  bool oyunBasladi = false;
  bool oyunBitti = false;

  int sayi1 = 0;
  int sayi2 = 0;
  String islem = '+';
  int dogruCevap = 0;
  List<int> secenekler = [];

  int puan = 0;
  Timer? oyunSuresi;
  int kalanSaniye = 30;

  void yeniSoru() {
    if (!oyunBasladi || oyunBitti) return;
    final rnd = Random();
    sayi1 = rnd.nextInt(10) + 1;
    sayi2 = rnd.nextInt(10) + 1;
    final islemler = ['+', '-', '×', '÷'];
    islem = islemler[rnd.nextInt(4)];

    switch (islem) {
      case '+':
        dogruCevap = sayi1 + sayi2;
        break;
      case '-':
        dogruCevap = sayi1 - sayi2;
        break;
      case '×':
        dogruCevap = sayi1 * sayi2;
        break;
      case '÷':
        sayi1 = sayi1 * sayi2;
        dogruCevap = (sayi1 / sayi2).round();
        break;
    }

    secenekler = List.generate(
      4,
      (_) => dogruCevap + rnd.nextInt(5) - 2,
    ).toSet().toList();
    if (!secenekler.contains(dogruCevap)) secenekler[0] = dogruCevap;
    secenekler.shuffle();

    setState(() {});
  }

  void cevapKontrol(int secilen) {
    if (!oyunBasladi || oyunBitti) return;
    if (secilen == dogruCevap) {
      setState(() => puan++);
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
      appBar: AppBar(title: const Text('4 İşlem Oyunu')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (!oyunBasladi) ...[
              const Center(
                child: Text(
                  '4 İşlem Oyunu: Doğru sonucu seç!\nYanlış seçim veya süre bitince oyun sona erer.',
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
                  '$sayi1 $islem $sayi2',
                  style: const TextStyle(fontSize: 36),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 10,
                  children: secenekler.map((secenek) {
                    return ElevatedButton(
                      onPressed: () => cevapKontrol(secenek),
                      child: Text('$secenek'),
                    );
                  }).toList(),
                ),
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
