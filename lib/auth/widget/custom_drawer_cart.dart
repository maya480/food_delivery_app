import 'dart:ffi';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/constance.dart';

class CustomDrawerCart extends StatelessWidget {
  const CustomDrawerCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        clipBehavior: Clip.antiAlias,
        // width: MediaQuery.of(context).size.width * 0.7,
        decoration: BoxDecoration(
          color: seconderyColor,
          borderRadius: context.locale.languageCode == 'en'
              ? BorderRadius.only(
                  topRight: Radius.circular(60),
                  bottomRight: Radius.circular(60),
                )
              : BorderRadius.only(
                  topLeft: Radius.circular(60),
                  bottomLeft: Radius.circular(60),
                ),
        ),

        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Cart'.tr(),
                    alignment: Alignment.topCenter,
                    color: cardColor,
                    fontsize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(width: 10),
                  Image.asset(
                    'assets/image/Component 51.png',
                    height: 30,
                    width: 30,
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Divider(color: primeryColor, indent: 30, endIndent: 30, height: 0),
            SizedBox(height: 10),
            CustomText(
              alignment: Alignment.topCenter,
              text: 'Your cart is empty'.tr(),
              fontsize: 15,
              color: cardColor,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 70),
            Center(
              child: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.add_circle_outline_outlined,
                  color: cardColor.withOpacity(0.70),
                  size: 120,
                ),
              ),
            ),
            CustomText(
              alignment: Alignment.center,
              text: 'Want to add\n something ?'.tr(),
              color: cardColor,
              fontsize: 24,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }
}
