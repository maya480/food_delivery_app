import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
// import 'package:food_delivery/auth/widget/custom_login_card.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/widget/custom_textformfieled.dart';
import 'package:food_delivery/core/constance.dart';

class SetPassword extends StatelessWidget {
  const SetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: AppBar(
          backgroundColor: primeryColor,
          // leadingWidth: 10,
          leading: Padding(
            padding: const EdgeInsets.only(left: 15, top: 15),
            child: IconButton(
              onPressed: () {
                Navigator.pushNamed(context, '/welcome');
              },
              icon: const Icon(
                Icons.arrow_forward_ios,
                size: 18,
                fontWeight: FontWeight.w500,
                color: seconderyColor,
              ),
            ),
          ),

          // backgroundColor: primeryColor,
          // // centerTitle: true,
          // leadingWidth: 10,
          // leading: IconButton(
          //   onPressed: () {
          //     Navigator.pushNamed(context, '/welcome');
          //   },
          //   icon: Icon(
          //     Icons.arrow_forward_ios_outlined,
          //     size: 18,
          //     fontWeight: FontWeight.w500,
          //     color: seconderyColor,
          //   ),
          // ),
          title: Padding(
            padding: const EdgeInsets.only(top: 15, left: 30),
            child: Text(
              // textAlign: TextAlign.center,
              'Set Password'.tr(),
              style: TextStyle(
                color: cardColor,
                fontWeight: FontWeight.w700,
                fontFamily: fonts,
                fontSize: 22,
              ),
            ),
          ),
          automaticallyImplyLeading: false,
        ),
      ),

      backgroundColor: primeryColor,

      body: SafeArea(
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: Container(
            height:
                MediaQuery.of(context).size.height -
                AppBar().preferredSize.height,
            decoration: const BoxDecoration(color: cardColor),
            child: Material(
              color: cardColor,
              child: Stack(
                children: [
                  SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 15,
                            left: 20,
                            right: 20,
                          ),
                          child: CustomText(
                            fontFamily: fonts,
                            fontWeight: FontWeight.w600,
                            alignment: Alignment.topCenter,
                            text:
                                'Set a new password to regain \n    access to your account.'
                                    .tr(),
                          ),
                        ),

                        const SizedBox(height: 30),
                        Column(
                          children: [
                            // SizedBox(height: 7),
                            CustomTextFormField(
                                 border: BorderRadius.circular(13),
                              labelText: 'Password'.tr(),
                              hintText: '********',
                              validatText: 'Please enter your Password'.tr(),
                              isPassword: true,
                            ),

                            // SizedBox(height: 5),
                            CustomTextFormField(
                                 border: BorderRadius.circular(13),
                              labelText: 'Confirm Password '.tr(),
                              hintText: '********',
                              validatText: 'Please enter your password'.tr(),
                              isPassword: true,
                            ),
                            const SizedBox(height: 15),

                            CustomButtons(
                              textColor: cardColor,
                              backgrouncolor: seconderyColor,
                              size: 16,
                              text: 'Create New Password'.tr(),
                              onPressed: () {},
                            ),
                            const SizedBox(height: 170),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: AlignmentGeometry.bottomCenter,
                    child: Image.asset(
                      'assets/image/Frame 56.png',
                      // height: 500,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
