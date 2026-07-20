import 'package:flutter/material.dart';

void main() => runApp(const ProfileApp());

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFFE8D48A), 
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: FinalProfileScreen(),
            ),
          ),
        ),
      ),
    );
  }
}

class FinalProfileScreen extends StatelessWidget {
  const FinalProfileScreen({super.key});

  static const Color theme = Color(0xFFE8D48A);
  static const double avatarRadius = 45;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: Padding(
        padding: EdgeInsets.only(top: avatarRadius, bottom: 24),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // White card
            Container(
              margin: const EdgeInsets.only(top: avatarRadius),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.fromLTRB(20, 52, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Frances Chloe Talaman',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'DMSerifText',
                      color: Color(0xFFB8860B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'BSSE - Software Engineering',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Color.fromARGB(255, 70, 54, 2)),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Per aspera ad astra',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _finalStat(Icons.grid_on, '13', 'Posts'),
                      _finalStat(Icons.people, '1,027', 'Followers'),
                      _finalStat(Icons.person_add, '52', 'Following'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFB8860B),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Edit Profile'),
                    ),
                  ),
                ],
              ),
            ),
            // Avatar overlapping the top edge of the card
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Center(
                child: CircleAvatar(
                  radius: avatarRadius,
                  backgroundColor: Colors.white,
                  child: const CircleAvatar(
                    radius: avatarRadius - 3,
                    backgroundImage: AssetImage('assets/images/IMG_7905.PNG'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _finalStat(IconData icon, String value, String label) {
  return Column(
    children: [
      CircleAvatar(
        radius: 18,
        backgroundColor: const Color(0xFFB8860B).withOpacity(0.15),
        child: Icon(icon, color: const Color(0xFFB8860B), size: 18), // removed "const" before Icon
      ),
      const SizedBox(height: 6),
      Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
    ],
  );
}
}