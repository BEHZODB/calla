import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Profile'), backgroundColor: Color(0xFF0E0E0E)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(radius: 44, backgroundColor: Color(0xFF7F5DFF), child: Text('U', style: TextStyle(fontSize: 24))),
            SizedBox(height: 12),
            Text('Username', style: TextStyle(fontSize: 20)),
            SizedBox(height: 6),
            Text('Level 1 • 0 XP', style: TextStyle(color: Colors.white70)),
            SizedBox(height: 16),
            ElevatedButton(onPressed: () async { await auth.signOut(); }, child: Text('Sign out')),
            SizedBox(height: 12),
            Text('Your joined challenges:'),
            // TODO: show joined challenges
          ],
        ),
      ),
    );
  }
}