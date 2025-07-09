import 'package:flutter/material.dart';
import 'package:flutter_application_2/cudi/Widgetlar/not_ekleme.dart';
import 'package:flutter_application_2/cudi/siniflar/dataBase.dart';
import 'package:flutter_application_2/cudi/siniflar/not_dataBase.dart';

class NotEkrani extends StatefulWidget {
  final String dersAdi;
  final int dersId;

  NotEkrani({required this.dersAdi, required this.dersId});

  @override
  _NotEkraniState createState() => _NotEkraniState();
}

class _NotEkraniState extends State<NotEkrani> {
  late Future<List<Not>> _notlar;

  @override
  void initState() {
    super.initState();
    _notlar = _getNotlarByDersId(widget.dersId);
  }

  Future<List<Not>> _getNotlarByDersId(int dersId) {
    return NotDatabase.instance.getNotlarByDersId(dersId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.dersAdi} Notlarım"),
        backgroundColor: Colors.blueAccent,
      ),
      body: FutureBuilder<List<Not>>(
        future: _notlar,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Hata: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Henüz not eklenmemiş.'));
          }

          final notlar = snapshot.data!;

          return ListView.builder(
            itemCount: notlar.length,
            itemBuilder: (context, index) {
              final not = notlar[index];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(not.baslik),
                  subtitle: Text(not.icerik),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: FloatingActionButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (context) {
                  return NotEkle(
                    onNotEkle: fonk,
                    dersId: widget.dersId, // Ders ID'sini geçiyoruz
                  );
                },
              );
            },
            child: Icon(Icons.add),
            tooltip: "Yeni Not Ekle",
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  void fonk(String baslik, String icerik) async {
    final yeniNot = Not(
      baslik: baslik,
      icerik: icerik,
      dersId: widget.dersId, // Ders ID'sini burada da kullanıyoruz
    );
    await NotDatabase.instance.insertNot(yeniNot);
    setState(() {
      _notlar = _getNotlarByDersId(widget.dersId); // Yeniden veriyi yükle
    });
  }
}
