import 'package:flutter/material.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/sorular/sorular/biyoloji.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/sorular/sorular/matematik.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/sorular/sorular/felsefe.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/sorular/sorular/din.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/sorular/sorular/Tarih.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/sorular/sorular/edebiyat.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/sorular/sorular/fizik.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/sorular/sorular/kimya.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/sorular/sorular/Turkce.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/sorular/sorular/cografya.dart';

import 'sonucEkrani.dart';
import 'cevaplar.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/sorular/sorular.dart';

class TestEkrani extends StatefulWidget {
  final String dersAdi;

  const TestEkrani({super.key, required this.dersAdi});

  @override
  State<TestEkrani> createState() => _TestEkraniState();
}

class _TestEkraniState extends State<TestEkrani> {
  int index = 0;
  int dogruSayisi = 0;
  late List<testSorulari> sorular;

  @override
  void initState() {
    super.initState();
    sorular = _getDersSorulari(widget.dersAdi);
  }

  List<testSorulari> _getDersSorulari(String dersAdi) {
    switch (dersAdi) {
      case "Biyoloji":
        return biyolojiSorular;
      case "Matematik":
        return matematikSorular;
      case "Felsefe":
        return felsefeSorular;
      case "Din Kültürü":
        return dinSorular;
      case "Tarih":
        return tarihSorular;
      case "Edebiyat":
        return edebiyatSorular;
      case "Fizik":
        return fizikSorular;
      case "Kimya":
        return kimyaSorular;
      case "Türkçe":
        return turkceSorular;
      case "Coğrafya":
        return cografyaSorular;
      default:
        return [];
    }
  }

  void cevabiSec(String secilen) {
    final dogruCevap = sorular[index].cevap[0];
    if (secilen == dogruCevap) {
      dogruSayisi++;
    }

    setState(() {
      index++;
    });

    if (index >= sorular.length) {
      Future.delayed(Duration(milliseconds: 300), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => SonucEkrani(
              toplamSoru: sorular.length,
              dogruSayisi: dogruSayisi,
            ),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (index >= sorular.length) return const SizedBox();

    final soru = sorular[index];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.dersAdi),
        backgroundColor: Colors.blue,
      ),
      //backgroundColor: Colors.blue[50],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Soru ${index + 1}/${sorular.length}',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            Text(
              soru.soru,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ...soru.cevap.map((secenek) {
              return CevapWidget(
                cevapYazisi: secenek,
                onTap: () => cevabiSec(secenek),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
