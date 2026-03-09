// import 'dart:ffi';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/auth/widget/custom_ordering.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/constance.dart';

class CustomDrawerCart extends StatefulWidget {
  const CustomDrawerCart({super.key});

  @override
  State<CustomDrawerCart> createState() => _CustomDrawerCartState();
}

class _CustomDrawerCartState extends State<CustomDrawerCart> {
  bool isFullMode = false;
  // int strwberry = 0;
  // int broccoli = 0;
  // double subPrice = 0.0;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: context.locale.languageCode == 'en'
          ? Alignment.centerRight
          : Alignment.centerLeft,

      child: Material(
        type: MaterialType.transparency,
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
          child: AnimatedSwitcher(
            duration: Duration(milliseconds: 300),

            child: isFullMode
                ? buildFullDrawer(context)
                : buildEmptyDrawer(context),
          ),
        ),
      ),
    );
  }

  Drawer buildEmptyDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: seconderyColor,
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
              onPressed: () {
                setState(() {
                  isFullMode = true;
                });
              },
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
    );
  }

  Widget buildFullDrawer([BuildContext? context]) {
    return SingleChildScrollView(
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

          Container(color: seconderyColor
          ,child: CustomOrdering(),),

          SizedBox(height: 40),
        ],
      ),
    );
    //  CustomOrdering();
  }
}
