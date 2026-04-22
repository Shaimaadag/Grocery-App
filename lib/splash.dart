import 'package:flutter/material.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF2382AA),
      body: Center(
        child: Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            color: Color(0xFF2E99C7),
            shape: BoxShape.circle,
          ),
          child: Image.asset("assets/png/logo.png"),
        ),
      ),
    );
  }
}
