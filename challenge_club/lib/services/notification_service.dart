import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  final FirebaseMessaging _fm = FirebaseMessaging.instance;

  Future<void> init() async {
    await _fm.requestPermission();
    // TODO: handle onMessage, onBackgroundMessage
  }

  Future<String?> getToken() async {
    return _fm.getToken();
  }
}