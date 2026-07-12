import 'package:flutter/material.dart';

void main() => runApp(const ProfileApp());

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.yellow[100],
        appBar: AppBar(
          title: const Text('My Profile'),
          backgroundColor: Colors.yellow[300],
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
        body: const Center(
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      ProfileCard(),
      SizedBox(height: 16),
      StatsRow(),
      SizedBox(height: 16),
      SizedBox(
        width: 320,
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'About Me',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 8),
                Text(
                  'I am a BSSE student learning about web-based and mobile app development.',
                  style: TextStyle(fontSize: 14),
                ),
                SizedBox(height: 8),
                Text(
                  'More than that, art is what completes me as a person. Creativity and resourcefulness are my strengths.',
                  style: TextStyle(fontSize: 14),
                ),
],
            ),
          ),
        ),
      ),
    ],
  ),
),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 30,
              child: Icon(Icons.person, size: 32),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Frances Chloe',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'Software Engineering Student',
                  style: TextStyle(fontSize: 14, color: const Color.fromARGB(212, 230, 207, 3)),
                ),
                SizedBox(height: 4),
                Text(
                  'franceschloe.talaman-23@cpu.edu.ph',
                  style: TextStyle(fontSize: 14, color: const Color.fromARGB(212, 230, 207, 3)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ), // TextStyle
              ), // Text
              Text(
                label,
                style: const TextStyle(fontSize: 12),
              ), // Text
            ],
          ), // Column
        ), // Padding
      ), // Card
    ); // Expanded
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: Row(
        children: [
          _statCard('13', 'Posts'),
          _statCard('1,027', 'Followers'),
          _statCard('52', 'Following'),
        ],
      ), // Row
    ); // SizedBox
  }
}
