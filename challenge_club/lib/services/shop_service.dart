import 'package:cloud_firestore/cloud_firestore.dart';

class ShopService {
  final items = [
    {'id': 'skin_neon', 'name': 'Neon Skin', 'price': 300},
    {'id': 'badge_star', 'name': 'Star Badge', 'price': 120},
    {'id': 'boost_x2', 'name': 'XP x2 (24h)', 'price': 200},
    {'id': 'premium_month', 'name': 'Premium (1 month)', 'price': 999},
  ];

  final users = FirebaseFirestore.instance.collection('users');

  Future<bool> buyItem(String uid, String itemId) async {
    final item = items.firstWhere((e) => e['id'] == itemId);
    final doc = await users.doc(uid).get();
    int coins = (doc.data()?['coins'] ?? 0) as int;
    if (coins < (item['price'] as int)) return false;
    await users.doc(uid).set({
      'coins': FieldValue.increment(-(item['price'] as int)),
      'ownedItems': FieldValue.arrayUnion([itemId]),
    }, SetOptions(merge: true));
    return true;
  }
}