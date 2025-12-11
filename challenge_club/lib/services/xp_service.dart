import 'package:cloud_firestore/cloud_firestore.dart';

class XPService {
  final users = FirebaseFirestore.instance.collection('users');

  Future<void> addXP(String uid, int amount) async {
    final doc = await users.doc(uid).get();
    final currentXP = (doc.data()?['xp'] ?? 0) as int;
    final currentLevel = (doc.data()?['level'] ?? 1) as int;
    final newXP = currentXP + amount;
    int newLevel = currentLevel;
    if (newXP >= currentLevel * 500) newLevel = currentLevel + 1;
    await users.doc(uid).set({
      'xp': newXP,
      'level': newLevel,
    }, SetOptions(merge: true));
  }
}