import 'package:flutter/material.dart';
import 'database_gorev.dart';
import 'SQL_database.dart';

class YapilacaklarListesi extends StatefulWidget {
  const YapilacaklarListesi({super.key});

  @override
  State<YapilacaklarListesi> createState() => _YapilacaklarListesiState();
}

class _YapilacaklarListesiState extends State<YapilacaklarListesi> {
  final TextEditingController textController = TextEditingController();
  List<Gorev> gorevListesi = [];

  @override
  void initState() {
    super.initState();
    gorevleriYukle();
  }

  Future<void> gorevleriYukle() async {
    final veriler = await SQLdataBase().gorevleriGetir();
    print("Veritabanı verileri: $veriler");

    setState(() {
      gorevListesi = veriler.map((e) => Gorev.fromMap(e)).toList();
    });
  }

  Future<void> hedefEkle() async {
    final yazi = textController.text.trim();
    print("Kullanıcı yazdı: $yazi");

    if (yazi.isNotEmpty) {
      await SQLdataBase().gorevEkle(yazi);
      textController.clear();
      gorevleriYukle();
    } else {
      print("Boş metin yazıldı.");
    }
  }

  Future<void> hedefSil(int id) async {
    await SQLdataBase().gorevSil(id);
    gorevleriYukle();
  }

  Future<void> hedefDuzenle(Gorev gorev) async {
    final TextEditingController textEdit = TextEditingController(
      text: gorev.metin,
    );

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Hedefi Düzenle'),
            content: TextField(
              controller: textEdit,
              decoration: const InputDecoration(hintText: 'Yeni metni gir...'),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('İptal'),
              ),
              ElevatedButton(
                onPressed: () async {
                  final yeniMetin = textEdit.text.trim();
                  if (yeniMetin.isNotEmpty) {
                    await SQLdataBase().gorevGuncelle(gorev.id!, yeniMetin);
                    gorevleriYukle();
                  }
                  Navigator.of(context).pop();
                },
                child: const Text('Kaydet'),
              ),
            ],
          ),
    );
  }

  Future<void> gorevTikDegistir(Gorev gorev, bool yeniDurum) async {
    await SQLdataBase().gorevDurumGuncelle(gorev.id!, yeniDurum);
    gorevleriYukle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Yapılacaklar Listesi"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: textController,
                    decoration: const InputDecoration(
                      labelText: "Bir hedef yaz...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    print("Ekle butonuna basıldı");
                    hedefEkle();
                  },
                  child: const Text("Ekle"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child:
                  gorevListesi.isEmpty
                      ? const Center(child: Text("Henüz bir hedef yok."))
                      : ListView.builder(
                        itemCount: gorevListesi.length,
                        itemBuilder: (context, index) {
                          final gorev = gorevListesi[index];
                          return Dismissible(
                            key: Key(gorev.id.toString()),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              color: Colors.red,
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              child: const Icon(
                                Icons.delete,
                                color: Colors.white,
                              ),
                            ),
                            onDismissed: (_) => hedefSil(gorev.id!),
                            child: Card(
                              child: ListTile(
                                leading: Checkbox(
                                  value: gorev.tamamlandi,
                                  onChanged:
                                      (deger) =>
                                          gorevTikDegistir(gorev, deger!),
                                ),
                                title: Text(
                                  gorev.metin,
                                  style: TextStyle(
                                    decoration:
                                        gorev.tamamlandi
                                            ? TextDecoration.lineThrough
                                            : TextDecoration.none,
                                  ),
                                ),
                                trailing: IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () => hedefDuzenle(gorev),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
