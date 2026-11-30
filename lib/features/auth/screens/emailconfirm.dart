import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:quizbit/widgets/cus_text_field.dart';

class EmailConfirmScreen extends StatelessWidget {
  const EmailConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("Welcome Back To", style: TextStyle(fontSize: 18)),
                      Text(
                        "QuizBit",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Learning Made Easy!",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 40),

                SizedBox(
                  height: 180,
                  width: double.infinity,
                  child: Lottie.asset(
                    "assets/animation/EmailSend.json",
                    repeat: true,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "We have sent a confirmation email to dh**ay@gmail.com",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 10),
                Center(
                  child: Text(
                    "Please confirm and then login to your account.",
                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text("Check Your Email"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
