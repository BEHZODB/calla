import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'services/auth_service.dart';
import 'services/coin_service.dart';
import 'services/xp_service.dart';
import 'services/shop_service.dart';
import 'pages/feed_page.dart';
import 'pages/challenges_page.dart';
import 'pages/create_challenge_page.dart';
import 'pages/shop_page.dart';
import 'pages/profile_page.dart';
import 'pages/leaderboard_page.dart';
import 'pages/proof_upload_page.dart';
import 'models/user_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(ChallengeClubApp());
}

class ChallengeClubApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        Provider(create: (_) => CoinService()),
        Provider(create: (_) => XPService()),
        Provider(create: (_) => ShopService()),
      ],
      child: MaterialApp(
        title: 'Challenge Club',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Color(0xFF0E0E0E),
          colorScheme: ColorScheme.dark(primary: Color(0xFF7F5DFF)),
        ),
        home: RootScreen(),
      ),
    );
  }
}

class RootScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context);
    return StreamBuilder<UserModel?>(
      stream: auth.userStream,
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (!snap.hasData || snap.data == null) {
          return AuthWelcomePage();
        }
        return MainTabs();
      },
    );
  }
}

class AuthWelcomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context, listen: false);
    final ctrl = TextEditingController();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              SizedBox(height: 40),
              Text('Challenge Club', style: TextStyle(fontSize: 36, color: Color(0xFF7F5DFF), fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              TextField(controller: ctrl, decoration: InputDecoration(labelText: 'Nickname')),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: () async {
                  final nick = ctrl.text.trim();
                  if (nick.isEmpty) return;
                  await auth.signInAnonymouslyWithNickname(nick);
                },
                child: Text('Start (anonymous)'),
              ),
              SizedBox(height: 12),
              Text('Or sign in with email/password in the profile screen.'),
            ],
          ),
        ),
      ),
    );
  }
}

class MainTabs extends StatefulWidget {
  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _index = 0;
  final _pages = [
    FeedPage(),
    ChallengesPage(),
    CreateChallengePage(),
    ShopPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        backgroundColor: Color(0xFF0E0E0E),
        selectedItemColor: Color(0xFF00D27F),
        unselectedItemColor: Colors.white70,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Feed'),
          BottomNavigationBarItem(icon: Icon(Icons.flag), label: 'Challenges'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Create'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Shop'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}