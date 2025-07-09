import 'dart:async';
import 'package:flutter/material.dart';

class kalanSure extends StatefulWidget {
  @override
  _KalanSureState createState() => _KalanSureState();
}

class _KalanSureState extends State<kalanSure> {
  late Timer _timer;
  late Duration _duration;

  final DateTime hedefTarih = DateTime(2025, 6, 21, 10, 0, 0);

  @override
  void initState() {
    super.initState();
    _duration = hedefTarih.difference(DateTime.now());
    startTimer();
  }

  double kalanSure(days){
    double kalan = (365-days)*100/365;
    return kalan;
  }

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      final now = DateTime.now();
      setState(() {
        _duration = hedefTarih.difference(now);
        if (_duration.isNegative) {
          _timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String twoDigits(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    var ekranbilgisi = MediaQuery.of(context);
    final double ekranGenislik = ekranbilgisi.size.width;
    final double ekranYukseklik = ekranbilgisi.size.height;
    final days = _duration.inDays;
    final hours = _duration.inHours % 24;
    final minutes = _duration.inMinutes % 60;
    final seconds = _duration.inSeconds % 60;
    double kalanZaman = kalanSure(days);

    return Scaffold(
      appBar: AppBar(title: Text('Geri Sayım')),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [const Text("TYT'ye KALAN SÜRE",style: TextStyle(fontSize: 40,color: Colors.blue),),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildTimeCard(days, 'Gün'),
                SizedBox(width: 8),
                buildTimeCard(hours, 'Saat'),
                SizedBox(width: 8),
                buildTimeCard(minutes, 'Dakika'),
                SizedBox(width: 8),
                buildTimeCard(seconds, 'Saniye'),


              ],

            ),
            Text("%${(kalanZaman).toStringAsFixed(2)}",style: TextStyle(fontSize: 20),),
            progressBar(ekranGenislik,kalanZaman),
            const Text("AYT'ye KALAN SÜRE",style: TextStyle(fontSize: 40,color: Colors.blue),),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildTimeCard(days+1, 'Gün'),
                SizedBox(width: 8),
                buildTimeCard(hours, 'Saat'),
                SizedBox(width: 8),
                buildTimeCard(minutes, 'Dakika'),
                SizedBox(width: 8),
                buildTimeCard(seconds, 'Saniye'),

              ],
            ),
            Text("%${(kalanZaman-100/365).toStringAsFixed(2)}",style: TextStyle(fontSize: 20),),
            progressBar(ekranGenislik,kalanZaman-100/365)


          ],
        ),
      ),
    );
  }

  Widget buildTimeCard(int value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            twoDigits(value),
            style: TextStyle(
              fontSize: 36,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(fontSize: 18),
        ),
      ],
    );
  }
}
//8d28d2e1da4691796a082d2c5d69530fc3a149a4cc1d517c6a528dd0094a2655
Widget progressBar(double ekranGenislik,double kalanZaman){
  return Row(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Container(
            width: ekranGenislik/(1.05),
            height: ekranGenislik/18,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(10),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: kalanZaman/100,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ),

      ]
  );
}