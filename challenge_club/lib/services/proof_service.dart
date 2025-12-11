import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:typed_data';

class ProofService {
  final storage = FirebaseStorage.instance;
  final proofs = FirebaseFirestore.instance.collection('proofs');

  Future<String> uploadProofBytes(String uid, String challengeId, Uint8List bytes) async {
    final ref = storage.ref().child('proofs/$uid-$challengeId-\${DateTime.now().millisecondsSinceEpoch}.jpg');
    final task = await ref.putData(bytes);
    final url = await task.ref.getDownloadURL();
    await proofs.add({
      'userId': uid,
      'challengeId': challengeId,
      'imageUrl': url,
      'timestamp': DateTime.now().toIso8601String(),
    });
    return url;
  }
}