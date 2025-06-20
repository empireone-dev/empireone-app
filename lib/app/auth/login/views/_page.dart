import 'package:empireone/_static/lib.dart';
import 'package:empireone/app/auth/login/views/_views.dart';
import 'package:flutter/material.dart';

class AuthLoginPage extends StatefulWidget {
  const AuthLoginPage({super.key});

  @override
  State<AuthLoginPage> createState() => _AuthLoginPageState();
}

class _AuthLoginPageState extends State<AuthLoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(backgroundImage), // Your image path
            fit: BoxFit.cover, // Adjust as needed (cover, contain, fill, etc.)
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(15),
            child: LoginForm(),
          ),
        ),
      ),
    );
  }
}
