import 'package:flutter/material.dart';
import 'membership_card_screen.dart';

void main() => runApp(const MembershipCardApp());

class MembershipCardApp extends StatelessWidget {
  const MembershipCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Membership Card',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
      ),
      home: const MembershipCardScreen(),
    );
  }
}