import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'deneme.dart';
import 'db.dart';

class DenemeEkleSayfasi extends StatefulWidget {
  const DenemeEkleSayfasi({super.key});

  @override
  State<DenemeEkleSayfasi> createState() => DenemeEkleSayfasiState();
}

class DenemeEkleSayfasiState extends State<DenemeEkleSayfasi> {
  final _adController = TextEditingController();
  final Map<String, TextEditingController> dogruMap = {};
  final Map<String, TextEditingController> yanlisMap = {};
  final Map<String, TextEditingController> bosMap = {};
  String? _sinavTuru;
  String? _alan;
  DateTime _seciliTarih = DateTime.now();

  List<String> getDersler() {
    if (_sinavTuru == 'TYT') {
      return ['Türkçe', 'Sosyal', 'Matematik', 'Fen'];
    } else if (_sinavTuru == 'AYT') {
      switch (_alan) {
        case 'Sayısal':
          return ['Matematik', 'Fizik', 'Kimya', 'Biyoloji'];
        case 'Eşit Ağırlık':
          return ['Edebiyat', 'Sosyal1', 'Matematik'];
        case 'Sözel':
          return ['Edebiyat', 'Sosyal1', 'Sosyal2'];
      }
    }
    return [];
  }

  Future<void> _tarihSec(BuildContext context) async {
    final secilen = await showDatePicker(
      context: context,
      initialDate: _seciliTarih,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (secilen != null) {
      setState(() {
        _seciliTarih = secilen;
      });
    }
  }

void _kaydet() async {
  try {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null || _sinavTuru == null) return;

    final dersler = getDersler();
    Map<String, DogruYanlisNet> dersNetleri = {};

    for (var ders in dersler) {
      final d = int.tryParse(dogruMap[ders]?.text ?? '') ?? 0;
      final y = int.tryParse(yanlisMap[ders]?.text ?? '') ?? 0;
      final b = int.tryParse(bosMap[ders]?.text ?? '') ?? 0;
      final adet = d + y + b;
      dersNetleri[ders.toLowerCase()] = DogruYanlisNet(d, y, b, adet);
    }

    final deneme = Deneme(
      userId: userId,
      ad: _adController.text.trim(),
      sinavTuru: _sinavTuru!,
      alan: _alan,
      tarih: DateFormat('yyyy-MM-dd').format(_seciliTarih),
      turkce: dersNetleri['türkçe'],
      sosyal: dersNetleri['sosyal'],
      matematik: dersNetleri['matematik'],
      fen: dersNetleri['fen'],
      edebiyat: dersNetleri['edebiyat'],
      sosyal1: dersNetleri['sosyal1'],
      sosyal2: dersNetleri['sosyal2'],
      fizik: dersNetleri['fizik'],
      kimya: dersNetleri['kimya'],
      biyoloji: dersNetleri['biyoloji'],
    );

    await RemoteDB.insertDeneme(deneme);

    if (mounted) Navigator.pop(context);
  } catch (e) {
    print("Kayıt hatası: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Kayıt yapılamadı: $e")),
    );
  }
}

  void _tumKayitlariSil() async {
    await RemoteDB.deleteAllForCurrentUser();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Geçmiş denemeler silindi.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dersler = getDersler();
    for (var ders in dersler) {
      dogruMap.putIfAbsent(ders, () => TextEditingController());
      yanlisMap.putIfAbsent(ders, () => TextEditingController());
      bosMap.putIfAbsent(ders, () => TextEditingController());
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Deneme Ekle")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: _adController,
              decoration: const InputDecoration(
                labelText: "Deneme Adı",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: "Sınav Türü"),
              items: const [
                DropdownMenuItem(value: 'TYT', child: Text('TYT')),
                DropdownMenuItem(value: 'AYT', child: Text('AYT')),
              ],
              onChanged: (v) => setState(() {
                _sinavTuru = v;
                _alan = null;
              }),
              value: _sinavTuru,
            ),
            if (_sinavTuru == 'AYT') ...[
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: "Alan"),
                items: const [
                  DropdownMenuItem(value: 'Sayısal', child: Text('Sayısal')),
                  DropdownMenuItem(value: 'Eşit Ağırlık', child: Text('Eşit Ağırlık')),
                  DropdownMenuItem(value: 'Sözel', child: Text('Sözel')),
                ],
                onChanged: (v) => setState(() => _alan = v),
                value: _alan,
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.calendar_today),
                const SizedBox(width: 12),
                Text(DateFormat('dd.MM.yyyy').format(_seciliTarih)),
                const Spacer(),
                TextButton(
                  onPressed: () => _tarihSec(context),
                  child: const Text("Tarih Seç"),
                ),
              ],
            ),
            const Divider(height: 24),
            for (var ders in dersler) ...[
              Text(ders, style: const TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: dogruMap[ders],
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: "Doğru"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: yanlisMap[ders],
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: "Yanlış"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: bosMap[ders],
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: "Boş"),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _kaydet,
              child: const Text("Kaydet"),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _tumKayitlariSil,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text("Geçmiş Kayıtları Temizle"),
            ),
          ],
        ),
      ),
    );
  }
}
