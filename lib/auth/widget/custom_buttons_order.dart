// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/constance.dart';

class CustomButtonsOrder extends StatefulWidget {
  CustomButtonsOrder({
    Key? key,
    required this.backgroundcolor,
    required this.text,
    this.color = Colors.black,
    this.alignment = Alignment.center,
    required this.size,
    required this.onPressed,
    this.isSelected = false,
      this.padding= const EdgeInsets.symmetric( vertical: 10),
        this.paddings=const  EdgeInsets.only(left: 4, right: 4, top: 1, bottom: 1),
    // required this.index,
  }) : super(key: key);

  final Color backgroundcolor;
  final String text;
  final Color color;
  final Alignment alignment;
  final double size;
  final VoidCallback onPressed;
  final bool isSelected;
  final EdgeInsets? padding;
   final EdgeInsets? paddings;
  
  // final int index;

  @override
  State<CustomButtonsOrder> createState() => _CustomButtonsOrderState();
}

class _CustomButtonsOrderState extends State<CustomButtonsOrder> {
  // late int index;
  // static int selectedIndex = 0;

  // late bool isSelected = selectedIndex == index;

  @override
  Widget build(BuildContext context) {
    // bool isSelected = selectedIndex == widget.index;

    return Align(
      alignment: widget.alignment,
      child: Container(
        padding: widget.padding,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding:widget.paddings,
            backgroundColor: widget.isSelected ? seconderyColor : forthColore,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          onPressed: () {
            setState(() {
              // selectedIndex = widget.index;
            });
            widget.onPressed();
          },
          child: CustomText(
            fontsize: widget.size,
            fontWeight: FontWeight.w400,
            alignment: Alignment.center,
            color: widget.isSelected ? cardColor : seconderyColor,
            text: widget.text,
          ),
        ),
      ),
    );
  }
}
