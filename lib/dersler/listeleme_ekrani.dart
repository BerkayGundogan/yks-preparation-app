import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'db.dart';
import 'deneme.dart';

class ListelemeEkrani extends StatefulWidget {
  const ListelemeEkrani({super.key});

  @override
  State<ListelemeEkrani> createState() => _ListelemeEkraniState();
}

class _ListelemeEkraniState extends State<ListelemeEkrani> {
  String? _sinavTuru;
  String? _sirala;

  double _dersNet(DogruYanlisNet? d) {
    return d == null ? 0.0 : d.net();
  }

  double _toplamNet(Deneme d) {
    final dersler = [
      d.turkce, d.sosyal, d.matematik, d.fen,
      d.edebiyat, d.sosyal1, d.sosyal2,
      d.fizik, d.kimya, d.biyoloji
    ];
    return dersler.fold(0.0, (sum, ders) => sum + _dersNet(ders));
  }

  void _seciliKayidiSil(String? ad) async {
    if (ad == null) return;
    await RemoteDB.deleteSelectedExam(ad);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Seçili deneme silindi.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Deneme Listesi"),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_alt),
            onSelected: (value) {
              setState(() {
                _sinavTuru = value == 'Hepsi' ? null : value;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'TYT', child: Text('TYT')),
              PopupMenuItem(value: 'AYT', child: Text('AYT')),
              PopupMenuItem(value: 'Hepsi', child: Text('Hepsi')),
            ],
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            onSelected: (value) {
              setState(() => _sirala = value);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'En Yeni', child: Text('Tarihe Göre En Yeni')),
              PopupMenuItem(value: 'En Eski', child: Text('Tarihe Göre En Eski')),
              PopupMenuItem(value: 'En Çok', child: Text('Nete Göre Azalan')),
              PopupMenuItem(value: 'En Az', child: Text('Nete Göre Artan')),
            ],
          ),
        ],
      ),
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

          final denemeler = snapshot.data!
              .where((d) => _sinavTuru == null || d.sinavTuru == _sinavTuru)
              .toList();

          switch (_sirala) {
            case 'En Yeni':
              denemeler.sort((a, b) => DateTime.parse(b.tarih).compareTo(DateTime.parse(a.tarih)));
              break;
            case 'En Eski':
              denemeler.sort((a, b) => DateTime.parse(a.tarih).compareTo(DateTime.parse(b.tarih)));
              break;
            case 'En Çok':
              denemeler.sort((a, b) => _toplamNet(b).compareTo(_toplamNet(a)));
              break;
            case 'En Az':
              denemeler.sort((a, b) => _toplamNet(a).compareTo(_toplamNet(b)));
              break;
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: denemeler.length,
            separatorBuilder: (_, __) => const SizedBox(height: 6),
            itemBuilder: (context, index) {
              final d = denemeler[index];
              final netler = {
                'Türkçe': _dersNet(d.turkce),
                'Sosyal': _dersNet(d.sosyal),
                'Matematik': _dersNet(d.matematik),
                'Fen': _dersNet(d.fen),
                'Edebiyat': _dersNet(d.edebiyat),
                'Sosyal1': _dersNet(d.sosyal1),
                'Sosyal2': _dersNet(d.sosyal2),
                'Fizik': _dersNet(d.fizik),
                'Kimya': _dersNet(d.kimya),
                'Biyoloji': _dersNet(d.biyoloji),
              };
              final toplamNet = _toplamNet(d);

              return Dismissible(
                key: ValueKey(d.ad),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) => _seciliKayidiSil(d.ad),
                child: Card(
                  elevation: 3,
                  child: Padding( 
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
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
                        Expanded(
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: netler.entries
                              .where((e) => e.value > 0)
                              .map((e) => Chip(label: Text("${e.key}: ${e.value.toStringAsFixed(2)}")))
                              .toList(),
                          ),
                        ),
                      ],
                    ),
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
