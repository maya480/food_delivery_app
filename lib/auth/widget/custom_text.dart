// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
     this.text='',
     this.fontsize=16,
     this.color=Colors.black, 
      this.alignment=Alignment.topLeft,
     
    //  this.alignment=Alignment.topLeft,
  });
final String text;
  final double fontsize;
  final Color color;
  final Alignment alignment;
  @override
  Widget build(BuildContext context) {
    return Container(
    alignment: alignment,
      child: 
      Text(
    
        text, style: TextStyle(
           color:color, fontSize:fontsize )),
    );
  }
}
