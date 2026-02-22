import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  const CustomIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            // Handle Google login tap
          },
          child: Image.asset(
            'assets/image/Google Icon.png',
            height: 40,
            width: 40,
          ),
        ),
        GestureDetector(
          onTap: () {
            // Handle Facebook login tap
          },
          child: Image.asset(
            'assets/image/Facebook Icon.png',
            height: 40,
            width: 40,
          ),
        ),
        GestureDetector(
          onTap: () {
            // Handle Fingerprint login tap
          },
          child: InkWell(
            onTap: () {
              Navigator.pushNamed(context, '/setfingerprint');
            },
            child: Image.asset(
              'assets/image/Fingerprint Icon.png',
              height: 40,
              width: 40,
            ),
          ),
        ),
      ],
    );
  }
}
