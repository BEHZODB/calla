import 'package:flutter/material.dart';

class FeedPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        SizedBox(height: 24),
        Text('Community Feed', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF7F5DFF))),
        SizedBox(height: 12),
        _feedCard('100 Push-up Challenge', '45 000+ participants', Icons.fitness_center),
        _feedCard('No Sugar 7-day', '30 200+ participants', Icons.no_food),
        _feedCard('Read 20 min/day', '12 400+ participants', Icons.menu_book),
      ],
    );
  }

  Widget _feedCard(String title, String subtitle, IconData icon) {
    return Card(
      color: Color(0xFF121212),
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: Icon(icon, color: Color(0xFF00D27F), size: 32),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}