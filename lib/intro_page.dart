import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 100, left: 32, right: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 66,
                  height: 66,
                  decoration: BoxDecoration(
                    color: Color(0xFFE9F5FA),
                    shape: BoxShape.circle,
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Image.asset("assets/png/logo.png"),
                  ),
                ),
                SizedBox(height: 60),
                Text(
                  "Get your groceries delivered to your home",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  softWrap: true,
                  overflow: TextOverflow.visible,
                ),
                SizedBox(height: 24),
                Text(
                  "The best delivery app in town for delivering your daily fresh groceries",
                  style: TextStyle(
                    color: Color(0xFF98A2B3),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                  softWrap: true,
                  overflow: TextOverflow.visible,
                ),
                SizedBox(height: 16),
                Container(
                  width: MediaQuery.sizeOf(context).width * .5,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Color(0xFF2382AA),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      "Shop now",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Spacer(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              "assets/jpg/vigitable.jpg",
              width: 540,
              height: 360,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
