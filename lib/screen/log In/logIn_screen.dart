// import 'package:easy_localization/easy_localization.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
// import 'package:food_delivery/auth/widget/custom_card.dart';
import 'package:food_delivery/widget/custom_icon.dart';
import 'package:food_delivery/widget/custom_login_card.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/widget/custom_textformfieled.dart';
// import 'package:food_delivery/auth/widget/custom_card.dart';
// import 'package:food_delivery/auth/widget/custom_text.dart';
// import 'package:food_delivery/auth/widget/custom_top_text.dart';
import 'package:food_delivery/core/constance.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // bool isObscure = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: AppBar(
          backgroundColor: primeryColor,
          leadingWidth: 40,
          centerTitle: true,
          leading: IconButton(
            padding: const EdgeInsets.only(left: 25, top: 15, right: 25),
            onPressed: () {
              Navigator.pushNamed(context, '/welcome');
            },
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 18,
              color: seconderyColor,
              fontWeight: FontWeight.w500,
            ),
          ),

          title: Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              // textAlign: TextAlign.center,
              'Log In'.tr(),
              style: TextStyle(
                color: cardColor,
                fontWeight: FontWeight.w700,
                fontFamily: fonts,
                fontSize: 24,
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
                            left: 20,
                            top: 5,
                            right: 20,
                          ),
                          child: CustomLoginCard(
                            alignment: Alignment.topLeft,
                            title: 'Welcome'.tr(),
                            description: 'Please log in to your account.'.tr(),
                          ),
                        ),

                        const SizedBox(height: 17),
                        Column(
                          children: [
                            // SizedBox(height: 7),
                            CustomTextFormField(
                              border: BorderRadius.circular(13),
                              labelText: 'Email or Mobile Number'.tr(),
                              hintText: 'example@example.com',
                              validatText:
                                  'Please enter your email or mobile number'
                                      .tr(),
                              isPassword: false,
                            ),

                            // SizedBox(height: 5),
                            CustomTextFormField(
                              border: BorderRadius.circular(13),
                              labelText: 'Password'.tr(),
                              hintText: '********',
                              validatText: 'Please enter your password'.tr(),
                              isPassword: true,
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/setpassword',
                                    );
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

                            const SizedBox(height: 15),

                            CustomButtons(
                              textColor: cardColor,
                              backgrouncolor: seconderyColor,
                              text: 'Log In'.tr(),
                              onPressed: () {
                                Navigator.pushNamed(context, '/homescreen');
                              },
                            ),
                            const SizedBox(height: 9),
                            CustomText(
                              text: 'or sign up with'.tr(),
                              alignment: Alignment.center,
                              color: thiredColor,
                              fontsize: 12,
                              fontFamily: fonts,
                            ),

                            const SizedBox(height: 15),

                            const CustomIcon(),
                            const SizedBox(height: 10),
                            Row(
                              // crossAxisAlignment:
                              // CrossAxisAlignment.stretch,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomText(
                                  text: 'Don’t have an account?'.tr(),
                                  fontsize: 14,
                                  alignment: Alignment.bottomCenter,
                                  color: thiredColor,
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushNamed(context, '/signup');
                                  },
                                  child: Text(
                                    'Sign Up'.tr(),
                                    style: TextStyle(
                                      color: seconderyColor,
                                      fontSize: 14,
                                      fontFamily: fonts,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 100),
                          ],
                        ),
                        // SizedBox(height: 10),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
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
