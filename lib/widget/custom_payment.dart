// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';

class CustomPayment extends StatelessWidget {
  const CustomPayment({
    super.key,
    required this.title1,
    this.subtitle1,
    required this.title2,
    this.subtitle2 = '',
    this.title3 = '',
    this.subtitle3 = '',
    required this.triling,
    this.image,
    required this.color,
    required this.size,
    this.background,
    //  this.showImage=false,
  });
  final String title1;
  final String? subtitle1;
  final String title2;
  final String subtitle2;
  final String title3;
  final String subtitle3;
  final String triling;
  final String? image;
  final Color color;
  final Color? background;
  final double size;
  // final bool showImage;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            CustomText(
              text: title1.tr(),
              fontWeight: FontWeight.w500,
              fontsize: 17,
            ),
            const SizedBox(width: 90),
            Expanded(
              child: subtitle1 != null
                  ? Padding(
                      padding: const EdgeInsets.only(left: 12, right: 12),
                      child: SizedBox(
                        height: 20,
                        width: 20,
                        child: TextButton(
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(
                              forthColore,
                            ),
                          ),
                          onPressed: () {},
                          child: Text(
                            subtitle1!,
                            style: const TextStyle(
                              color: seconderyColor,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),

        const SizedBox(height: 10),
        Row(
          children: [
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    if (image != null)
                      Image.asset(image!, height: 20, width: 20),
                    CustomText(
                      fontsize: 13,
                      text: title2,
                      fontWeight: FontWeight.w200,
                    ),
                    const SizedBox(width: 12),
                    CustomText(
                      fontsize: 10,
                      text: subtitle2,
                      background: background,
                      color: seconderyColor.withOpacity(0.6),
                      fontWeight: FontWeight.w200,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    CustomText(
                      fontsize: 13,
                      text: title3,
                      fontWeight: FontWeight.w200,
                    ),
                    const SizedBox(width: 15),
                    CustomText(
                      fontsize: 10,
                      text: subtitle3,
                      color: seconderyColor.withOpacity(0.6),
                      fontWeight: FontWeight.w200,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(width: 100),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 0, bottom: 20),
                child: Text(
                  // maxLines: 1,
                  textAlign: TextAlign.start,
                  triling,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: size,
                    color: color,
                    backgroundColor: background,
                  ),
                ),
              ),
            ),
          ],
        ),
        const Divider(thickness: 1, indent: 20, endIndent: 20, color: forthColore),
      ],
    );
  }
}
