// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:food_delivery/core/constance.dart';

class CustomOnboardingButtons extends StatelessWidget {
  const CustomOnboardingButtons({
    super.key,
    required this.text,
    required this.onPressed,
  });
  final String text;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomCenter,
      width: 200,
      height: 170,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: seconderyColor,
          padding: const EdgeInsets.only(left: 50, right: 50, top: 15, bottom: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
