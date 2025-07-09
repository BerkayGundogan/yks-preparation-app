import 'package:flutter/material.dart';
import 'db.dart';
import 'deneme.dart';
import 'package:intl/intl.dart';

class ListelemeEkrani extends StatelessWidget {
  const ListelemeEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Deneme Listesi")),
      body: FutureBuilder<List<Deneme>>(
        future: RemoteDB.getDenemelerForCurrentUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Hata: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Hiç deneme bulunamadı."));
          }

          final denemeler = snapshot.data ?? [];

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: denemeler.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final d = denemeler[index];

              final netler = {
                'Türkçe': d.turkce,
                'Sosyal': d.sosyal,
                'Matematik': d.matematik,
                'Fen': d.fen,
                'Edebiyat': d.edebiyat,
                'Sosyal 1': d.sosyal1,
                'Sosyal 2': d.sosyal2,
                'Fizik': d.fizik,
                'Kimya': d.kimya,
                'Biyoloji': d.biyoloji,
              };

              final toplamNet = netler.values.whereType<double>().fold(0.0, (a, b) => a + b);

              return Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // SOL: Bilgiler
                      Expanded(
                        flex: 1,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center, // Dikey ortalama
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(d.ad ?? 'Adsız Deneme', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text("Tarih: ${DateFormat('dd.MM.yyyy').format(DateTime.parse(d.tarih))}"),
                            Text("Sınav Türü: ${d.sinavTuru}"),
                            if (d.alan != null) Text("Alan: ${d.alan}"),
                            Text("Toplam Net: ${toplamNet.toStringAsFixed(2)}"),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      // SAĞ: Netler
                      Expanded(
                        flex: 2,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: netler.entries
                            .where((e) => e.value != null)
                            .map((e) => Chip(
                                  label: Text("${e.key}: ${e.value!.toStringAsFixed(1)}"),
                                ))
                            .toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
