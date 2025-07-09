import 'package:flutter/material.dart';
import 'package:flutter_application_2/cudi/siniflar/dersler.dart';
import 'package:flutter_application_2/cudi/ekranlar/not_ekrani.dart';

class girisEkrani extends StatelessWidget {
  const girisEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = theme.cardColor;
    final textColor = theme.textTheme.bodyMedium?.color ?? Colors.black;

    final List<Ders> dersler = [
      Ders(id: 1, dersler: 'Matematik', ikon: Icons.calculate, renk: Colors.red),
      Ders(id: 2, dersler: 'Fizik', ikon: Icons.science, renk: Colors.orange),
      Ders(id: 3, dersler: 'Kimya', ikon: Icons.biotech, renk: Colors.green),
      Ders(id: 4, dersler: 'Biyoloji', ikon: Icons.eco, renk: Colors.teal),
      Ders(id: 5, dersler: 'Edebiyat', ikon: Icons.menu_book, renk: Colors.purple),
      Ders(id: 6, dersler: 'Tarih', ikon: Icons.history_edu, renk: Colors.brown),
      Ders(id: 7, dersler: 'Coğrafya', ikon: Icons.public, renk: Colors.blue),
      Ders(id: 8, dersler: 'Felsefe', ikon: Icons.psychology, renk: Colors.indigo),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Not Defteri',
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
                      builder: (context) => NotEkrani(
                        dersAdi: ders.dersler,
                        dersId: ders.id,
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
                              ders.dersler,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 6),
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
