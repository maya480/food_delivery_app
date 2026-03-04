// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    this.text = '',
    this.fontsize = 16,
    this.color = Colors.black,
    this.alignment = Alignment.topLeft,
    this.fontFamily = '',
    this.fontWeight = FontWeight.normal,
     this.background,
    //  this.background=Colors.transparent,

    //  this.alignment=Alignment.topLeft,
  });
  final String text;
  final double fontsize;
  final Color color;
  final Color? background;
  final Alignment alignment;
  final String fontFamily;
  final FontWeight fontWeight;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      child: Text(
        // maxLines: 1,
        text,
        style: TextStyle(
          // backgroundColor:background,
          fontWeight: fontWeight,
          color: color,
          fontSize: fontsize,
          fontFamily: fontFamily,
        ),
      ),
    );
  }
}
