import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final TextEditingController phoneController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 12, left: 24),
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        border: Border.all(color: Color(0xFFF1F1F5), width: 1),
                        shape: BoxShape.circle,
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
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
              SizedBox(height: 12),
              Align(
                alignment: Alignment.center,
                child: Text(
                  "Enter your mobile\n number",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                  // softWrap: true,
                  // overflow: TextOverflow.visible,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "We will send you a verification code",
                style: TextStyle(
                  color: Color(0xFF98A2B3),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: SizedBox(
                  height: 60,
                  child: TextField(
                    autofocus: true,
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    style: TextStyle(fontSize: 24, color: Colors.black),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      prefixText: "+213",
                      prefixStyle: TextStyle(
                        color: Colors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),

                      hintText: "|(000) 000-00-00",
                      hintStyle: TextStyle(
                        color: Color(0xFF98A2B3),
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
              Container(
                width: MediaQuery.sizeOf(context).width * .89,
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0xFF2382AA),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Continue",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "By clicking on “Continue” you are agreeing to our ",
                  style: TextStyle(
                    color: Color(0xFF98A2B3),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: "terms of use",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
