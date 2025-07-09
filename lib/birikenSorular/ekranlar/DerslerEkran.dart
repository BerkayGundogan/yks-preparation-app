import 'package:flutter/material.dart';
import 'package:flutter_application_2/birikenSorular/siniflar/dersler.dart';
import 'package:flutter_application_2/birikenSorular/ekranlar/sorular.dart';

class derslerEkrani extends StatelessWidget {
  const derslerEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = theme.cardColor;
    final mainColor = theme.colorScheme.primary;
    final textColor = theme.textTheme.bodyMedium?.color ?? Colors.black;

    final List<Dersler> dersler = [
  Dersler(ders: 'Türkçe', ikon: Icons.language, renk: Colors.red),
  Dersler(ders: 'Matematik', ikon: Icons.calculate, renk: Colors.blue),
  Dersler(ders: 'Geometri', ikon: Icons.square_foot, renk: Colors.orange),
  Dersler(ders: 'Fizik', ikon: Icons.science, renk: Colors.green),
  Dersler(ders: 'Kimya', ikon: Icons.bubble_chart, renk: Colors.purple),
  Dersler(ders: 'Biyoloji', ikon: Icons.biotech, renk: Colors.teal),
  Dersler(ders: 'Tarih', ikon: Icons.history_edu, renk: Colors.brown),
  Dersler(ders: 'Coğrafya', ikon: Icons.public, renk: Colors.cyan),
  Dersler(ders: 'Felsefe', ikon: Icons.psychology, renk: Colors.indigo),
  Dersler(ders: 'Din Kültürü', ikon: Icons.self_improvement, renk: Colors.pink),
];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Biriken Sorular',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: theme.appBarTheme.foregroundColor,
          ),
        ),
        centerTitle: false,
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0.5,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.separated(
          itemCount: dersler.length,
          separatorBuilder: (context, index) => SizedBox(height: 12),
          itemBuilder: (context, index) {
            final ders = dersler[index];
            return Card(
              color: cardColor,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BirikenSorular(
                        dersAdi: ders.ders,
                        ikon: Icon(ders.ikon, color: Colors.grey, size: 40),
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                  child: Row(
                    children: [
                      Icon(ders.ikon, size: 32, color: ders.renk),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ders.ders,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 20, color: Colors.grey),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
