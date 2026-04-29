import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:food_delivery/auth/widget/custom_ordering.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';

class Cheakout extends StatelessWidget {
  const Cheakout({super.key});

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
              ? const BorderRadius.only(
                  topRight: Radius.circular(60),
                  bottomRight: Radius.circular(60),
                )
              : const BorderRadius.only(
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
                  const SizedBox(width: 10),
                  Image.asset(
                    'assets/image/Component 51.png',
                    height: 30,
                    width: 30,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Divider(color: primeryColor, indent: 30, endIndent: 30, height: 0),
            // CustomOrdering(),
          ],
        ),
      ),
    );
  }
}
