Challenge Club - Flutter + Firebase scaffold
==========================================

This ZIP contains a scaffold Flutter project (source files only) for the "Challenge Club" app.
It includes:
 - Firebase initialization (placeholder)
 - Auth screens (email sign-in stub)
 - Coin & XP services
 - Shop service
 - Proof upload service (uses Firebase Storage)
 - Leaderboard (Firestore stream)
 - Notifications (FCM init stub)
 - Anti-cheat & Safe filter stubs
 - UI pages scaffold (Feed, Challenges, Create, Shop, Profile, Leaderboard, Proof Upload)

HOW TO USE
1) Create a new Flutter project locally or replace lib/ and pubspec.yaml with these files.
2) Add your Firebase configuration (google-services.json / GoogleService-Info.plist).
3) Run `flutter pub get`, then `flutter run`.

Files included (lib/):
 - main.dart
 - services/ (coin_service.dart, xp_service.dart, auth_service.dart, proof_service.dart, shop_service.dart, anti_cheat.dart, notification_service.dart)
 - pages/ (feed_page.dart, challenges_page.dart, create_challenge_page.dart, shop_page.dart, profile_page.dart, leaderboard_page.dart, proof_upload_page.dart)
 - models/ (user_model.dart, challenge_model.dart)

This scaffold is intended as a strong starting point. Some parts are simplified and marked TODO for further implementation.