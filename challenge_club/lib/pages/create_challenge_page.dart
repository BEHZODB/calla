
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CreateChallengePage extends StatefulWidget {
  @override
  State<CreateChallengePage> createState() => _CreateChallengePageState();
}

class _CreateChallengePageState extends State<CreateChallengePage> {
  final _title = TextEditingController();
  final _desc = TextEditingController();
  String _category = 'Health';
  int _duration = 7;

  Future<void> _create() async {
    final title = _title.text.trim();
    if (title.isEmpty) return;
    final col = FirebaseFirestore.instance.collection('challenges');
    await col.add({
      'title': title,
      'description': _desc.text.trim(),
      'category': _category,
      'durationDays': _duration,
      'creatorId': 'anonymous',
      'createdAt': DateTime.now().toIso8601String(),
    });
    _title.clear();
    _desc.clear();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Challenge created')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create Challenge'), backgroundColor: Color(0xFF0E0E0E)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _title, decoration: InputDecoration(labelText: 'Challenge name')),
            SizedBox(height: 10),
            TextField(controller: _desc, decoration: InputDecoration(labelText: 'Short description')),
            SizedBox(height: 10),
            Row(
              children: [
                DropdownButton<String>(value: _category, items: ['Health','Study','Fitness','Detox'].map((e) => DropdownMenuItem(child: Text(e), value: e)).toList(), onChanged: (v){ setState(()=> _category = v!);}),
                Spacer(),
                DropdownButton<int>(value: _duration, items: [3,7,14,21,30].map((e)=> DropdownMenuItem(child: Text('\\$e'), value: e)).toList(), onChanged: (v){ setState(()=> _duration = v!);}),
              ],
            ),
            SizedBox(height: 12),
            ElevatedButton(onPressed: _create, child: Text('Create')),
          ],
        ),
      ),
    );
  }
}
