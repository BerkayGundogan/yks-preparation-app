import 'package:flutter/material.dart';
import 'package:flutter_application_2/oyunlar/dort_islem.dart';
import 'package:flutter_application_2/oyunlar/renk_oyunu.dart';
import 'oyun_model.dart';
import 'package:flutter_application_2/oyunlar/test_oyunu/oyunMenüsü.dart';

class Oyunlaranasayfa extends StatelessWidget {
  Oyunlaranasayfa({super.key});

  final List<Oyun> oyunlar = [
    Oyun(
      isim: "Dört İşlem Oyunu",
      ikon: Icons.add,
      sayfa: DortIslemOyunu(),
    ),
    Oyun(
      isim: "Renk Oyunu",
      ikon: Icons.color_lens,
      sayfa: RenkOyunu(),
    ),
    Oyun(
      isim: "Test Oyunu",
      ikon: Icons.question_mark,
      sayfa: OyunMenusu(),
    )
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Oyunlar",
            style: TextStyle(fontSize: 24),
          ),
          Icon(
            Icons.sports_esports,
            size: 40,
          )
        ],
      )),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: oyunlar.map((oyun) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (_) => oyun.sayfa));
              },
              child: SizedBox(
                width: 200,
                height: 200,
                child: Card(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(oyun.ikon, size: 80),
                      Text(oyun.isim, style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
