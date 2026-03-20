import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

void main() {
  runApp(AuthApp());
}

class AuthApp extends StatelessWidget {
  const AuthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Authentication App',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),

      initialRoute: '/',
      routes : {
        '/':(context) => const LoginScreen(),
        '/signup':(context) => const SignupScreen(),
      },
    );
}
}

