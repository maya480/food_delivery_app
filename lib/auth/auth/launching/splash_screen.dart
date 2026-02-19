import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:food_delivery/auth/auth/launching/welcome_screen.dart';
import 'package:food_delivery/constance.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primeryColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 50),
          child: Image.asset('assets/image/yum.png', height: 200, width: 200)
              .animate(
                onComplete: (controller) {
                  Navigator.push(
                    context,
                    CupertinoPageRoute(builder: (context) => WelcomeScreen()),
                  );
                },
              )
              .fadeIn(duration: Duration(milliseconds: 500))
              .fadeOut(
                delay: Duration(seconds: 2),
                duration: Duration(milliseconds: 500),
              ),
        ),
      ),
    );
  }
}
