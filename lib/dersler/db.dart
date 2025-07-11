import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'deneme.dart';

class RemoteDB {
  static Future<void> insertDeneme(Deneme deneme) async {
    await FirebaseFirestore.instance
      .collection('denemeler')
      .add(deneme.toMap());
  }

  static Future<void> deleteSelectedExam(String ad) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    final snapshot = await FirebaseFirestore.instance
      .collection('denemeler')
      .where('userId', isEqualTo: userId)
      .where('ad', isEqualTo: ad)
      .get();

    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }
  }

  static Future<List<Deneme>> getDenemelerForCurrentUser() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return [];

    final snapshot = await FirebaseFirestore.instance
      .collection('denemeler')
      .where('userId', isEqualTo: userId)
      .orderBy('tarih')
      .get();

    return snapshot.docs
      .map((doc) => Deneme.fromMap(doc.data()))
      .toList();
  }

  static Future<void> deleteAllForCurrentUser() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    final snapshot = await FirebaseFirestore.instance
      .collection('denemeler')
      .where('userId', isEqualTo: userId)
      .get();

    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }
  }
}
