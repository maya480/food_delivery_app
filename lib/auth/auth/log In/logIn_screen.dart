// import 'package:easy_localization/easy_localization.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/auth/widget/custom_card.dart';
import 'package:food_delivery/auth/widget/custom_icon.dart';
import 'package:food_delivery/auth/widget/custom_login_card.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/auth/widget/custom_textformfieled.dart';
// import 'package:food_delivery/auth/widget/custom_card.dart';
// import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/auth/widget/custom_top_text.dart';
import 'package:food_delivery/constance.dart';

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
      backgroundColor: primeryColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomTopText(
                        onPressed: () {
                          Navigator.pushNamed(context, '/welcome');
                        },
                        text: 'Log In',
                        fontFamily: fonts,
                        fontsize: 22,
                      ),

                      SizedBox(height: 20),

                      Align(
                        // alignment:
                        child: Container(
                          height: MediaQuery.of(context).size.height * 1.5,

                          width: double.infinity,
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.horizontal(
                              left: Radius.circular(30),
                              right: Radius.circular(30),
                            ),
                          ),

                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsetsDirectional.only(
                                  start: 20,
                                  end: 20,
                                  top: 20,
                                ),
                                child: Container(
                                  alignment: Alignment.topLeft,
                                  child: CustomLoginCard(
                                    alignment: Alignment.topLeft,
                                    title: 'Welcome'.tr(),
                                    description:
                                        'Please log in to your account.'.tr(),
                                  ),
                                ),
                              ),
                              SizedBox(height: 15),
                              Column(
                                children: [
                                  // SizedBox(height: 7),
                                  CustomTextFormField(
                                    labelText: 'Email or Mobile Number'.tr(),
                                    hintText: 'example@example.com',
                                    validatText:
                                        'Please enter your email or mobile number'
                                            .tr(),
                                    isPassword: false,
                                  ),

                                  // SizedBox(height: 5),
                                  CustomTextFormField(
                                    labelText: 'Password'.tr(),
                                    hintText: '********',
                                    validatText: 'Please enter your password'
                                        .tr(),
                                    isPassword: true,
                                  ),

                                  TextButton(
                                    onPressed: () {},
                                    child: Text(
                                      'Forget Password?'.tr(),
                                      style: TextStyle(
                                        color: seconderyColor,
                                        fontSize: 15,
                                        fontFamily: fonts,
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 25),

                                  CustomButtons(
                                    textColor: cardColor,
                                    backgrouncolor: seconderyColor,
                                    text: 'Log In'.tr(),
                                    onPressed: () {},
                                  ),
                                  SizedBox(height: 5),
                                  CustomText(
                                    text: 'or sign up with'.tr(),
                                    alignment: Alignment.center,
                                    color: thiredColor,
                                    fontsize: 12,
                                    fontFamily: fonts,
                                  ),
                                  SizedBox(height: 5),
                                  CustomIcon(),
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
                                          Navigator.pushNamed(
                                            context,
                                            '/signup',
                                          );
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
                                  SizedBox(height: 20),
                                  SizedBox(
                                    child: Image.asset(
                                      'assets/image/Frame 56.png',
                                      // height: 500,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
