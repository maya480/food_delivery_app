import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/auth/widget/custom_main_scaffold.dart';
import 'package:food_delivery/constance.dart';

class CountentUs extends StatefulWidget {
  CountentUs({super.key});

  @override
  State<CountentUs> createState() => _CountentUsState();
}

class _CountentUsState extends State<CountentUs> {
  List<String> title = [
    'Customer service'.tr(),
    'Website',
    'Whatsapp',
    'Facebook',
    'Instagram',
  ];

  List<ImageProvider> image = [
    AssetImage('assets/image/Headphones icon.png'),
    AssetImage('assets/image/Global icon.png'),
    AssetImage('assets/image/WhatApp.png'),
    AssetImage('assets/image/Facebook.png'),
    AssetImage('assets/image/Instagram.png'),
  ];
  int selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      paddings: EdgeInsets.only(top: 20),
      appbarTitle: 'Contact Us'.tr(),
      padding: EdgeInsets.only(bottom: 8, top: 9),
      title: Text(
        'How Can We Help You?'.tr(),
        textAlign: TextAlign.start,
        style: TextStyle(color: seconderyColor, fontSize: 14),
      ),

      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: CustomButtonsOrder(
                      backgroundcolor: seconderyColor,
                      text: 'Contact Us'.tr(),
                      size: 15,
                      isSelected: true,
                      onPressed: () {
                        Navigator.pushNamed(context, '/countentus');
                      },
                      color: forthColore,
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: CustomButtonsOrder(
                      backgroundcolor: forthColore,
                      text: 'FAQ'.tr(),
                      size: 15,
                      isSelected: false,
                      onPressed: () {
                        Navigator.pushNamed(context, '/faqscreen');
                      },
                      color: seconderyColor,
                    ),
                  ),
                ],
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: title.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    child: ListTile(
                      leading: Image(image: image[index]),
                      minLeadingWidth: 10,
                      trailing: Icon(
                        Icons.arrow_drop_down_rounded,
                        color: seconderyColor,
                        size: 35,
                      ),
                      title: Text(
                        title[index],
                        style: TextStyle(
                          color: thiredColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
