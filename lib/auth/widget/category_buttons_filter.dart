// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/constance.dart';

class CategoryButtonsFilter extends StatelessWidget {
  const CategoryButtonsFilter({
    Key? key,
    required this.title,
    required this.onTap,

    required this.isSelected,
  }) : super(key: key);
  final String title;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Flexible(
          child: GestureDetector(
            onTap: onTap,
            child: Row(
              children: [
                Expanded(
                  child: CustomButtonsOrder(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    paddings: const EdgeInsets.all(0),
                    alignment: Alignment.center,

                    // padding: EdgeInsets.only(
                    //   left: 5,
                    //   right: 5,
                    //   // top: 0,
                    //   // bottom: 0,
                    // ),
                    isSelected: isSelected,
                    onPressed: onTap,
                    backgroundcolor: isSelected ? seconderyColor : forthColore,
                    text: title,
                    size: 13,
                    // fontWeight: FontWeight.w500,
                    color: isSelected ? cardColor : seconderyColor,
                  ),
                ),
              ],
            ),

            // SizedBox(width: 20),
          ),
        ),
      ],
    );
  }
}
