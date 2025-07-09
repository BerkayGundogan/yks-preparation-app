import 'package:cloud_firestore/cloud_firestore.dart';
import 'deneme.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RemoteDB {
  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  /// Deneme ekle
  static Future<void> insertDeneme(Deneme deneme) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw Exception("Kullanıcı oturumu bulunamadı");

    await _firestore.collection('deneme').add({
      'userId': userId,
      'ad': deneme.ad,
      'sinavTuru': deneme.sinavTuru,
      'alan': deneme.alan,
      'tarih': deneme.tarih,
      'turkce': deneme.turkce,
      'sosyal': deneme.sosyal,
      'matematik': deneme.matematik,
      'fen': deneme.fen,
      'edebiyat': deneme.edebiyat,
      'sosyal1': deneme.sosyal1,
      'sosyal2': deneme.sosyal2,
      'fizik': deneme.fizik,
      'kimya': deneme.kimya,
      'biyoloji': deneme.biyoloji,
    });
  }

  /// Sadece giriş yapan kullanıcıya ait denemeleri getir
  static Future<List<Deneme>> getDenemelerForCurrentUser() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return [];

    final querySnapshot = await _firestore
        .collection('deneme')
        .where('userId', isEqualTo: userId)
        .orderBy('tarih')
        .get();

    return querySnapshot.docs
        .map((doc) => Deneme.fromMap(doc.data()))
        .toList();
  }

  /// Тüm denemeleri sil (opsiyonel, sadece admin için)
  static Future<void> deleteAllForCurrentUser() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;

    final querySnapshot = await _firestore
        .collection('deneme')
        .where('userId', isEqualTo: userId)
        .get();

    for (var doc in querySnapshot.docs) {
      await doc.reference.delete();
    }
  }
}
