import 'package:flutter/material.dart';
import 'yapilacaklar_listesi.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yapılacaklar Listesi',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const YapilacaklarListesi(),
    );
  }
}
