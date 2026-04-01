// ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:food_delivery/auth/widget/custom_buttons.dart';

import 'package:food_delivery/core/constance.dart';

class CustomLoginCard extends StatelessWidget {
  const CustomLoginCard({
    Key? key,
    required this.title,
    this.description = '',

    required this.alignment,
    this.text = '',

    // this.Text='',
  }) : super(key: key);

  final String title;
  final String description;

  final String text;
  // final String Text;

  final Alignment alignment;
  @override
  Widget build(BuildContext context) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Container(child: Image.asset(imagePath, height: 40, width: 40)),
        Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: thiredColor,
            fontFamily: fonts,
          ),
        ),
        SizedBox(height: 20),
        Text(
          description,
          // textAlign: TextAlign.left,
          style: TextStyle(fontSize: 14, color: thiredColor, fontFamily: fonts),
        ),
      ],
    );
  }
}
