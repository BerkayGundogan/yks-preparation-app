import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'deneme_ekle_sayfasi.dart';
import 'listeleme_ekrani.dart';
import 'grafik_ekrani.dart';

class ErenAnaSayfa extends StatelessWidget {
  const ErenAnaSayfa({super.key});
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("Giriş yapılmadı.")),
      );
    }

    // null değilse ana sayfa scaffold'u dön
    return Scaffold(
      appBar: AppBar(
          title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Denemelerim",
            style: TextStyle(fontSize: 24),
          ),
          Icon(
            Icons.assignment,
            size: 40,
          )
        ],
      )),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Deneme Ekle"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DenemeEkleSayfasi()),
                );
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.list),
              label: const Text("Deneme Listesi"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ListelemeEkrani()),
                );
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.show_chart),
              label: const Text("Net Grafiği"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GrafikEkrani()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
