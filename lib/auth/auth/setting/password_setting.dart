import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/auth/widget/custom_main_scaffold.dart';
import 'package:food_delivery/auth/widget/custom_textformfieled.dart';
import 'package:food_delivery/constance.dart';

class PasswordSetting extends StatelessWidget {
  const PasswordSetting({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      onPressed: () {
        Navigator.pushNamed(context, '/settingscreen');
      },
      appbarTitle: 'Password Setting'.tr(),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomTextFormField(
                border: BorderRadius.circular(13),
                labelText: 'Current Password'.tr(),
                hintText: '********',
                // validatText: 'Please enter your password'.tr(),
                isPassword: true,
              ),

              // SizedBox(height: 7),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/setpassword');
                    },
                    child: Text(
                      textAlign: TextAlign.right,
                      'Forget Password?'.tr(),
                      style: TextStyle(
                        color: seconderyColor,
                        fontSize: 12,
                        fontFamily: fonts,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              CustomTextFormField(
                border: BorderRadius.circular(13),
                labelText: 'New Password'.tr(),
                hintText: '********',
                // validatText: 'Please enter your password'.tr(),
                isPassword: true,
              ),
              SizedBox(height: 10),
              CustomTextFormField(
                border: BorderRadius.circular(13),
                labelText: 'Confirm New Password'.tr(),
                hintText: '********',
                // validatText: 'Please enter your password'.tr(),
                isPassword: true,
              ),
              SizedBox(height: 60),
              CustomButtonsOrder(
                padding: EdgeInsets.symmetric(horizontal: 25),
                paddings: EdgeInsets.only(left: 10, right: 10),
                size: 15,
                color: cardColor,
                backgroundcolor: seconderyColor,
                text: 'Change Password'.tr(),
                onPressed: () {
                  Navigator.pushNamed(context, '/homescreen');
                },
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
