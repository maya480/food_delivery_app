// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_localization/easy_localization.dart'
    show StringTranslateExtension;
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/constance.dart'
    show cardColor, fonts, seconderyColor;

class CustomTopText extends StatelessWidget {
  const CustomTopText({
    Key? key,
    this.text = '',
    this.fontFamily = '',
    this.fontsize = 28,
    required this.onPressed,
  }) : super(key: key);
  final String text;
  final String fontFamily;
  final double fontsize;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          onPressed: onPressed,
          icon: Padding(
            padding: const EdgeInsets.only(top: 20, left: 30),
            child: Icon(
              Icons.arrow_forward_ios_outlined,
              size: 18,

              fontWeight: FontWeight.w500,
              color: seconderyColor,
            ),
          ),
        ),
        SizedBox(width: 90),
        CustomText(
          alignment: Alignment.topCenter,
          text: text.tr(),
          fontsize: fontsize,
          fontWeight: FontWeight.w500,
          color: cardColor,
          fontFamily: fontFamily,
        ),
      ],
    );
  }
}
