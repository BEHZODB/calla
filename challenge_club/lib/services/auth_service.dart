import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthService extends ChangeNotifier {
  final fb.FirebaseAuth _auth = fb.FirebaseAuth.instance;
  final _users = FirebaseFirestore.instance.collection('users');

  Stream<UserModel?> get userStream async* {
    await Future.delayed(Duration(milliseconds: 100));
    yield null; // placeholder; real impl should map fb auth -> user doc stream
  }

  Future<void> signInAnonymouslyWithNickname(String nickname) async {
    final cred = await _auth.signInAnonymously();
    final uid = cred.user!.uid;
    await _users.doc(uid).set({
      'username': nickname,
      'coins': 100,
      'xp': 0,
      'level': 1,
      'avatar': '',
      'createdAt': DateTime.now().toIso8601String(),
    });
    notifyListeners();
  }

  Future<void> signOut() async {
    await _auth.signOut();
    notifyListeners();
  }
}