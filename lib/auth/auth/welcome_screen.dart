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
        crossAxisAlignment: CrossAxisAlignment.center,
        // mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            alignment: Alignment.topRight,
            height: 150,
            width: 150,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape:
                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                 backgroundColor:primeryColor ),
              onPressed: () {
                if (context.locale.languageCode == 'en') {
                  context.setLocale(Locale('ar'));
                } else {
                  context.setLocale(Locale('en'));
                }
                Restart.restartApp();
              },
              child: CustomText(text: 'Change Language'.tr(), fontsize: 20),

              // backgrouncolor: primeryColor,
              // textColor: seconderyColor,
            ),
          ),
          Image.asset('assets/image/yum2.png', height: 200, width: 200),
          SizedBox(height: 25),
          CustomText(
            alignment: Alignment.center,
            color: Colors.white,
            fontsize: 14,
            text:
                'Lorem ipsum dolor sit amet, consectetur \n adipiscing elit, sed do eiusmod.',
          ),
          SizedBox(height: 25),
          CustomButtons(
            backgrouncolor: primeryColor,
            text: 'Log In'.tr(),
            textColor: seconderyColor,
            onPressed: () {},
          ),
          SizedBox(height: 5),
          CustomButtons(
            backgrouncolor: Color.fromRGBO(243, 233, 181, 1),
            text: 'Sign Up'.tr(),
            onPressed: () {},
            textColor: seconderyColor,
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
