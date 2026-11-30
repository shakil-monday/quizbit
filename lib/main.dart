import 'package:flutter/material.dart';
import 'package:quizbit/app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// void main() {
//   runApp(MainApp());
// }

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://nzpdaxvibrjfceeadswz.supabase.co',
    publishableKey: 'sb_publishable_nz-64vR7nSxq3Hpkpt_zRw_InGTxwSE',
  );
  runApp(MainApp());
}
