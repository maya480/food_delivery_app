import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_icon.dart';
// import 'package:food_delivery/auth/widget/custom_login_card.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/widget/custom_textformfieled.dart'
    show CustomTextFormField;
// import 'package:food_delivery/auth/widget/custom_top_text.dart';
import 'package:food_delivery/core/constance.dart'
    show primeryColor, fonts, cardColor, seconderyColor, thiredColor;

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: AppBar(
          centerTitle: true,
          backgroundColor: primeryColor,
          leading: Padding(
            padding: const EdgeInsets.only(left: 25, top: 15),
            child: IconButton(
              onPressed: () {
                Navigator.pushNamed(context, '/welcome');
              },
              icon: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: seconderyColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          title: Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              // textAlign: TextAlign.center,
              'New Account'.tr(),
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
                  Padding(
                    padding: const EdgeInsets.all(19),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          // SizedBox(height: 5),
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
                            labelText: 'Password'.tr(),
                            hintText: '********',
                            validatText: 'Please enter your password'.tr(),
                            isPassword: true,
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
                          const SizedBox(height: 3),
                          CustomTextFormField(
                            border: BorderRadius.circular(13),
                            labelText: 'Date of birth'.tr(),
                            hintText: 'DD / MM /YYYY',
                            validatText: 'Please enter your date of birth'.tr(),
                            isPassword: false,
                          ),

                          // SizedBox(height: 5),
                          Text.rich(
                            TextSpan(
                              text: 'By creating an account, you agree to  our'
                                  .tr(),
                              style: TextStyle(
                                color: thiredColor,
                                fontSize: 10,
                                fontFamily: fonts,
                              ),
                              children: [
                                TextSpan(
                                  text: '\n Terms of Service'.tr(),
                                  style: TextStyle(
                                    color: seconderyColor,
                                    fontSize: 10,
                                    fontFamily: fonts,
                                  ),
                                ),
                                TextSpan(
                                  text: ' and '.tr(),
                                  style: TextStyle(
                                    color: thiredColor,
                                    fontSize: 10,
                                    fontFamily: fonts,
                                  ),
                                ),
                                TextSpan(
                                  text: ' Privacy Policy'.tr(),
                                  style: TextStyle(
                                    color: seconderyColor,
                                    fontSize: 10,
                                    fontFamily: fonts,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 15),

                          CustomButtons(
                            textColor: cardColor,
                            backgrouncolor: seconderyColor,
                            text: 'Sign Up'.tr(),
                            onPressed: () {
                              Navigator.pushNamed(context, '/homescreen');
                            },
                          ),
                          const SizedBox(height: 5),
                          CustomText(
                            text: 'or sign up with'.tr(),
                            alignment: Alignment.center,
                            color: thiredColor,
                            fontsize: 12,
                            fontFamily: fonts,
                          ),
                          const SizedBox(height: 11),
                          const CustomIcon(),

                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              // crossAxisAlignment:
                              // CrossAxisAlignment.stretch,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomText(
                                  text: 'Already have an account? '.tr(),
                                  fontsize: 14,
                                  alignment: Alignment.bottomCenter,
                                  color: thiredColor,
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushNamed(context, '/login');
                                  },
                                  child: Text(
                                    'Log In'.tr(),
                                    style: TextStyle(
                                      color: seconderyColor,
                                      fontSize: 14,
                                      fontFamily: fonts,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                  // SizedBox(height: 500),
                  Align(
                    // height: 350,
                    alignment: Alignment.bottomCenter,
                    child: Image.asset(
                      'assets/image/Frame 56.png',
                      // height: 200,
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
