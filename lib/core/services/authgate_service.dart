import 'package:flutter/material.dart';
import 'package:quizbit/core/services/supabase_service.dart';
import 'package:quizbit/core/utils/snackbar_helper.dart';
import 'package:quizbit/features/auth/screens/login.dart';

class AuthgateService extends StatelessWidget {
  final Widget? nextScreen;
  const new({super.key, required this.nextScreen});

  @override
  Widget build(BuildContext context) {
    final client = SupabaseService().client;
    final session = client.auth.currentSession;

    if (session != null) {
      // User is Logged In
      return nextScreen!;
    } else {
      return LoginScreen();
    }
  }
}
