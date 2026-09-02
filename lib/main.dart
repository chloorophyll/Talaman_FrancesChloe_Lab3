import 'package:flutter/material.dart';
import 'main_screen.dart'; 

void main() => runApp(const MiniStore());

class MiniStore extends StatelessWidget {
  const MiniStore({super.key});

   @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Store',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellow),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.yellow,
          foregroundColor: Colors.black, // so title text/icons stay readable
        ),
      ),
      home: MainScreen(),
    );
  }
}

const scores = [55, 62, 70, 45, 90, 58, 76];

const bonus = scores
.filter(s=> s )