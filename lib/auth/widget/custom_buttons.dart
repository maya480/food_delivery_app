// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:food_delivery/auth/widget/custom_text.dart';

class CustomButtons extends StatelessWidget {
  const CustomButtons({
    Key? key,
    required this.backgrouncolor,
    required this.text,
    required this.onPressed,
    required this.textColor,
    this.size = 18,
    this.padding = const EdgeInsets.only(left: 80, right: 80),
     this.isSelected=false,  
     this.fontWeight=FontWeight.normal,
  }) : super(key: key);
  final Color backgrouncolor;
  final String text;
  final VoidCallback onPressed;
  final Color textColor;
  final double size;
  final EdgeInsets padding;
  final bool isSelected ;
  final FontWeight fontWeight ;
  // final TextOverflow overflow;
  // final String child;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgrouncolor,
        
          padding: const EdgeInsets.all(14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: onPressed,
        child: CustomText(
          alignment: Alignment.center,
          fontsize: size,
          text: text,
          color: textColor,
          
          
          // overflow: null,
        ),
      ),
    );
  }
}
