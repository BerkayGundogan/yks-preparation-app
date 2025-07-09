import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' show basename;
import 'package:path_provider/path_provider.dart';
import '../dataBase/bsorularDatabase.dart';
import '../siniflar/birikenSorular.dart';
import '../widget/soruEkleme.dart';

class BirikenSorular extends StatefulWidget {
  const BirikenSorular({required this.dersAdi, required this.ikon, super.key});
  final String dersAdi;
  final Icon ikon;

  @override
  State<BirikenSorular> createState() => _BirikenSorularState();
}

class _BirikenSorularState extends State<BirikenSorular> {
  List<SoruModel> _sorular = [];

  @override
  void initState() {
    super.initState();
    _sorulariYukle();
  }

  Future<void> _sorulariYukle() async {
    final veri = await DBHelper.getSorularByDers(widget.dersAdi);
    setState(() {
      _sorular = veri;
    });
  }

  void _resimSecVeKaydet() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile == null) return;

    final appDir = await getApplicationDocumentsDirectory();
    final fileName = basename(pickedFile.path);
    final savedImage =
        await File(pickedFile.path).copy('${appDir.path}/$fileName');

    String? baslik;
    String? tarih;

    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        final baslikController = TextEditingController();
        final tarihController = TextEditingController();

        return AlertDialog(
          title: Text('Soru Bilgileri'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: baslikController,
                decoration: InputDecoration(labelText: 'Başlık'),
              ),
              TextField(
                controller: tarihController,
                decoration: InputDecoration(labelText: 'Tarih'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                baslik = baslikController.text;
                tarih = tarihController.text;
                Navigator.of(dialogContext).pop(); // Dialog'ı kapatma işlemi
              },
              child: Text('Kaydet'),
            ),
          ],
        );
      },
    );

    if (baslik == null || tarih == null || baslik!.isEmpty || tarih!.isEmpty)
      return;

    final yeniSoru = SoruModel(
      dersAdi: widget.dersAdi,
      imagePath: savedImage.path,
      baslik: baslik!,
      tarih: tarih!,
    );

    await DBHelper.insertSoru(yeniSoru);
    _sorulariYukle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.dersAdi),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _sorular.length,
              itemBuilder: (context, index) {
                final soru = _sorular[index];
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                  child: soruEkleme(
                    imagePath: soru.imagePath,
                    baslik: soru.baslik,
                    tarih: soru.tarih,
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: _resimSecVeKaydet,
        child: Icon(Icons.add),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }
}
