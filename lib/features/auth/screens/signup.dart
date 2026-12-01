import 'package:flutter/material.dart';
import 'package:quizbit/core/utils/snackbar_helper.dart';
import 'package:quizbit/features/auth/auth_controller.dart';
import 'package:quizbit/features/auth/screens/emailconfirm.dart';
import 'package:quizbit/features/auth/screens/login.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final AuthController _controller = AuthController();

  bool isLoading = false;
  String? errorMessage;

  Future<void> _signUp() async {
    SnackbarHelper.showInfo(context, "Creating your account");
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    bool success = await _controller.signUp(
      emailController.text,
      confirmPasswordController.text,
    );

    setState(() {
      isLoading = false;
      errorMessage = _controller.errorMessage;
    });

    if (success) {
      SnackbarHelper.showSucess(
        context,
        "Account created! Please, confirm your email and login.",
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => EmailConfirmScreen()),
      );
    } else {
      SnackbarHelper.showError(context, "Error Occured ${errorMessage}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 36),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("Welcome To", style: TextStyle(fontSize: 18)),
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
                  Text(
                    "Please fill your details",
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                      hintText: "Enter Your Name",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Name cannot be Empty";
                      }
                      if (value.length < 3) {
                        return "Enter a valid name";
                      }
                      return null;
                    },
                  ),
                  // CusTextField("Enter Your Name", nameController),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: "Enter Your Email",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Email cannot be Empty";
                      }
                      final emailRegEx = RegExp(
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                      );

                      if (!emailRegEx.hasMatch(value)) {
                        return "Enter a valid email";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 15),
                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Set Your Password",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Password cannot be Empty";
                      }
                      if (value.length < 6) {
                        return "Password must be at least 6 characters.";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: confirmPasswordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Confirm Your Password",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value != passwordController.text) {
                        return "Passwords do not match";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 25),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text("Already User?"),
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                _signUp();
                              } else {
                                SnackbarHelper.showSucess(
                                  context,
                                  "Please enter all field correctly",
                                );
                              }
                            },
                      child: isLoading
                          ? CircularProgressIndicator()
                          : Text("Create Account"),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "By continuing you are agree with our Terms & Conditions",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
