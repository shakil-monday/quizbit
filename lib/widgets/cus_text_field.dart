import 'package:flutter/material.dart';

Widget CusTextField(
  String hintText,
  TextEditingController controller, {
  bool obscureText = false,
}) {
  return TextField(
    decoration: InputDecoration(
      hint: Text(hintText),
      border: OutlineInputBorder(),
    ),
  );
}
