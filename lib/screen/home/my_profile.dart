import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/widget/custom_textformfieled.dart';
import 'package:food_delivery/core/constance.dart';

class MyProfile extends StatelessWidget {
  const MyProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      appbarTitle: 'My Profile'.tr(),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    Image.asset(
                      width: 120,
                      height: 120,
                      // fit: BoxFit.cover,
                      'assets/image/Rectangle profile.png',
                    ),
                    Positioned(
                      bottom: 0,
                      right: 5,

                      // left: 17,
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.camera_alt),
                        color: primeryColor,
                        iconSize: 20,
                      ),
                    ),
                  ],
                ),

                // Image.asset(''),
                const SizedBox(height: 10),
                CustomTextFormField(
                     border: BorderRadius.circular(13),
                  labelText: 'Full name'.tr(),
                  hintText: 'Enter your full name'.tr(),
                  validatText: 'Please enter your full name'.tr(),
                  isPassword: false,
                ),
                const SizedBox(height: 3),
                CustomTextFormField(
                     border: BorderRadius.circular(13),
                  labelText: 'Date of birth'.tr(),
                  hintText: 'DD / MM /YYYY',
                  validatText: 'Please enter your date of birth'.tr(),
                  isPassword: false,
                ),
                const SizedBox(height: 3),
                CustomTextFormField(
                     border: BorderRadius.circular(13),
                  labelText: 'Email '.tr(),
                  hintText: 'example@example.com',
                  validatText: 'Please enter your email '.tr(),
                  isPassword: false,
                ),
                const SizedBox(height: 3),

                CustomTextFormField(
                     border: BorderRadius.circular(13),
                  labelText: ' Mobile Number'.tr(),
                  hintText: '+963 123 456 789',
                  validatText: 'Please enter your mobile number'.tr(),
                  isPassword: false,
                ),
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: CustomButtons(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    textColor: cardColor,
                    backgrouncolor: seconderyColor,
                    size: 14,
                    text: 'Update Profile'.tr(),
                    onPressed: () {
                      Navigator.pushNamed(context, '/');
                    },
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
