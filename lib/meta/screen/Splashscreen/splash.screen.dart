import 'dart:async';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:social_tower/app/constants/constant.colors.dart';
import 'package:social_tower/meta/screen/Landingscreen/landing.screen.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({Key key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
      Duration(seconds: 2),
      () => Navigator.pushReplacement(
        context,
        PageTransition(
          child: LandingPage(),
          type: PageTransitionType.leftToRight,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF080808),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              text: TextSpan(
                text: 'ASC',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  color: whiteColor,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3.0,
                  fontSize: 38.0,
                ),
                children: [
                  TextSpan(
                    text: 'END',
                    style: TextStyle(color: redColor),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.0),
            Text(
              'YOUR GAME. YOUR COMMUNITY.',
              style: TextStyle(
                fontFamily: 'Poppins',
                color: lightColor,
                fontSize: 10.0,
                letterSpacing: 2.2,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 28.0),
            Container(
              width: 34.0,
              height: 3.0,
              decoration: BoxDecoration(
                color: redColor,
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
