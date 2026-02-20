import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/auth/widget/custom_icon.dart';
import 'package:food_delivery/auth/widget/custom_login_card.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/auth/widget/custom_textformfieled.dart'
    show CustomTextFormField;
import 'package:food_delivery/auth/widget/custom_top_text.dart';
import 'package:food_delivery/constance.dart'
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
                        text: 'New Account'.tr(),
                        fontFamily: fonts,
                        fontsize: 20,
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
                              CustomTextFormField(
                                labelText: 'Full name'.tr(),
                                hintText: 'Enter your full name'.tr(),
                                validatText: 'Please enter your full name'.tr(),
                                isPassword: false,
                              ),

                              SizedBox(height: 10),
                              CustomTextFormField(
                                labelText: 'Password'.tr(),
                                hintText: '********',
                                validatText: 'Please enter your password'.tr(),
                                isPassword: true,
                              ),
                              SizedBox(height: 10),
                              CustomTextFormField(
                                labelText: 'Email '.tr(),
                                hintText: 'example@example.com',
                                validatText: 'Please enter your email '.tr(),
                                isPassword: false,
                              ),
                              SizedBox(height: 10),

                              CustomTextFormField(
                                labelText: ' Mobile Number'.tr(),
                                hintText: '+963 123 456 789',
                                validatText: 'Please enter your mobile number'
                                    .tr(),
                                isPassword: false,
                              ),
                              SizedBox(height: 10),
                              CustomTextFormField(
                                labelText: 'Date of birth'.tr(),
                                hintText: 'DD / MM /YYYY',
                                validatText: 'Please enter your date of birth'
                                    .tr(),
                                isPassword: false,
                              ),

                              // SizedBox(height: 5),
                              Text.rich(
                                TextSpan(
                                  text:
                                      'By creating an account, you agree to  our'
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

                              SizedBox(height: 15),

                              CustomButtons(
                                textColor: cardColor,
                                backgrouncolor: seconderyColor,
                                text: 'Sign Up'.tr(),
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
