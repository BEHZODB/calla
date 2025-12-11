import 'package:flutter/material.dart';

class ChallengesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Challenges'), backgroundColor: Color(0xFF0E0E0E)),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _tile('Study 1 hour', 'Improve focus', Colors.blueAccent),
          _tile('Run 2 km', 'Health boost', Colors.orangeAccent),
          _tile('Drink 2L water', 'Stay hydrated', Colors.cyan),
        ],
      ),
    );
  }

  Widget _tile(String title, String desc, Color color) {
    return Container(
      height: 110,
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
        trailing: Icon(Icons.play_circle, color: Color(0xFF00D27F), size: 36),
      ),
    );
  }
}