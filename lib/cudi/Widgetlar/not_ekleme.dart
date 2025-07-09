import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/cudi/siniflar/not_dataBase.dart';
import 'package:flutter_application_2/cudi/siniflar/dataBase.dart';

class NotEkle extends StatelessWidget {
  final Function(String, String) onNotEkle;
  final int dersId;

  NotEkle({required this.onNotEkle, required this.dersId});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _baslikController = TextEditingController();
    final TextEditingController _icerikController = TextEditingController();

    Future<void> notEkle(String baslik, String icerik) async {
      final yeniNot = Not(
        baslik: baslik,
        icerik: icerik,
        dersId: dersId,
      );

      await NotDatabase.instance.insertNot(yeniNot);
    }

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _baslikController,
            decoration: InputDecoration(
              labelText: "Başlık",
              border: OutlineInputBorder(),
            ),
            maxLines: null,
          ),
          SizedBox(height: 10),
          TextField(
            controller: _icerikController,
            decoration: InputDecoration(
              labelText: "Yeni Not",
              border: OutlineInputBorder(),
            ),
            maxLines: null,
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () async {
              String baslik = _baslikController.text;
              String icerik = _icerikController.text;
              await notEkle(baslik, icerik);
              Navigator.pop(context);
            },
            child: Text("Ekle"),
          ),
        ],
      ),
    );
  }
}
