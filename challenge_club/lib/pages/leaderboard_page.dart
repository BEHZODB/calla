import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LeaderboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Leaderboard'), backgroundColor: Color(0xFF0E0E0E)),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('users').orderBy('xp', descending: true).limit(100).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          final docs = snapshot.data!.docs;
          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final d = docs[i];
              return Card(
                color: i < 3 ? Color(0xFF1A1A1A) : Color(0xFF121212),
                margin: EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(child: Text('\${i+1}')),
                  title: Text(d['username'] ?? 'User'),
                  subtitle: Text('XP: \${d['xp'] ?? 0}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}