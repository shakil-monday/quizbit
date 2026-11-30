import 'package:flutter/material.dart';
import 'package:quizbit/features/auth/screens/login.dart';
import 'package:quizbit/features/auth/screens/signup.dart';
import 'package:quizbit/features/home/home_screen.dart';
import 'package:quizbit/features/auth/screens/emailconfirm.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return const MaterialApp(home: HomeScreen());
    // return const MaterialApp(home: SignupScreen());
    return const MaterialApp(home: LoginScreen());
    // return const MaterialApp(home: EmailConfirmScreen());
  }
}
