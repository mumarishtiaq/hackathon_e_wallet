import 'package:flutter/material.dart';
import 'package:hackathon_e_wallet/Screens/home_screen.dart';
import 'package:hackathon_e_wallet/Screens/signup_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Wallet',
      // home: SignupScreen(),
      home: HomeScreen(),
    );
  }
}
