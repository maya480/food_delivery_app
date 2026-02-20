import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/constance.dart';
import 'package:restart_app/restart_app.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: seconderyColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        // crossAxisAlignment: CrossAxisAlignment.center,
        // mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 250),
            child: Container(
              alignment: Alignment.topRight,
              height: 40,
              width: 100,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: primeryColor,
                ),
                onPressed: () {
                  if (context.locale.languageCode == 'en') {
                    context.setLocale(Locale('ar'));
                  } else {
                    context.setLocale(Locale('en'));
                  }
                  Restart.restartApp();
                },
                child: CustomText(
                  color: seconderyColor,
                  text: 'Change Language'.tr(),
                  fontsize: 14,
                  alignment: Alignment.bottomCenter,
                ),

                // backgrouncolor: primeryColor,
                // textColor: seconderyColor,
              ),
            ),
          ),
          SizedBox(height: 130),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/image/yum2.png', height: 200, width: 200),
              SizedBox(height: 25),
              CustomText(
                alignment: Alignment.center,
                color: Colors.white,
                fontsize: 14,
                text: 'subtitle'.tr(),
              ),
              SizedBox(height: 25),
              CustomButtons(
                backgrouncolor: primeryColor,
                text: 'Log In'.tr(),
                textColor: seconderyColor,
                onPressed: () {
                  // Navigator.pushNamed(context, '/onboarding',);
                  Navigator.pushNamed(context, '/login');
                },
              ),
              SizedBox(height: 5),
              CustomButtons(
                backgrouncolor: Color.fromRGBO(243, 233, 181, 1),
                text: 'Sign Up'.tr(),
                onPressed: () {
                  Navigator.pushNamed(context, '/signup');
                },
                textColor: seconderyColor,
              ),
            ],
          ),
          // CustomButtons(text: 'changed lunguag'.tr(), onPressed: (){
          //   context.setLocale(local)
          // },
          // backgrouncolor: primeryColor, textColor: Colors.white)
        ],
      ),
    );
  }
}
