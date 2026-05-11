import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'welcome_screen.dart';
 // keep this, because WelcomeScreen navigates here

void main() {
  runApp(const ZeroGymApp());
}

class ZeroGymApp extends StatelessWidget {
  const ZeroGymApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zero Gym',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Poppins',
      ),
      home: const SplashScreen(), // 👈 entry point defined here
    );
  }
}

/// After SplashScreen, you can show WelcomeScreen.
/// Later you can add login/auth logic here if needed.
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return const WelcomeScreen();
  }
}
