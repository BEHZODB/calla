import 'package:cloud_firestore/cloud_firestore.dart';

class CoinService {
  final users = FirebaseFirestore.instance.collection('users');

  Future<void> addCoins(String uid, int amount) async {
    await users.doc(uid).set({'coins': FieldValue.increment(amount)}, SetOptions(merge: true));
  }

  Future<void> removeCoins(String uid, int amount) async {
    await users.doc(uid).set({'coins': FieldValue.increment(-amount)}, SetOptions(merge: true));
  }

  Future<int> getCoins(String uid) async {
    final doc = await users.doc(uid).get();
    return (doc.data()?['coins'] ?? 0) as int;
  }
}