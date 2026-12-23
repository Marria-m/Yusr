import 'package:flutter/material.dart';
import 'log_sign_in/login_screen.dart';

/// Entry point of the Yusr (يُسر) application.
void main() {
  runApp(const MyApp());
}

/// [MyApp] is the root widget of the application configuring the MaterialApp,
/// theme settings, and initial navigation route (LoginScreen).
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
