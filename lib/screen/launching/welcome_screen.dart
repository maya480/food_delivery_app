import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';
// import 'package:food_delivery/core/responsive/responsive_wrapper.dart';
// import 'package:restart_app/restart_app.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: seconderyColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        // crossAxisAlignment: CrossAxisAlignment.end,
        // mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Align(
          //   alignment: Alignment.topRight,
          //   child: Container(
          //     child: CustomButtons(
          //       text: 'changed lunguag'.tr(),
          //       onPressed: () {
          //         context.setLocale(
          //           (context.locale.languageCode == 'en')
          //               ? Locale('ar')
          //               : Locale('en'),
          //         );
          //       },
          //       backgrouncolor: seconderyColor,
          //       textColor: primeryColor,
          //     ),
          //   ),
          // ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 60),
            child: Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: primeryColor,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: primeryColor.withOpacity(0.5)),
              ),
              child: InkWell(
                onTap: () {
                  context.setLocale(
                    context.locale.languageCode == 'en'
                        ? const Locale('ar')
                        : const Locale('en'),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.language_outlined,
                        color: seconderyColor,
                        size: 20,
                      ),
                      const SizedBox(width: 17),
                      Flexible(
                        child: CustomText(
                          fontFamily: fonts,
                          fontWeight: FontWeight.w600,
                          color: seconderyColor,
                          text: 'Change Language'.tr(),
                          fontsize: 14,
                          alignment: Alignment.center,
                          // overflow: TextOverflow.ellipsis, // يمنع overflow
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Padding(
          //   padding: const EdgeInsets.only(left: 250),
          //   child: ClipRRect(
          //     child: Container(
          //       alignment: Alignment.topRight,
          //       height: 40,
          //       width: 140,

          //       decoration: BoxDecoration(
          //         borderRadius: BorderRadius.circular(10),
          //         color: primeryColor,
          //         border: Border.all(color: primeryColor.withOpacity(0.5)),
          //       ),
          //       child: InkWell(
          //         onTap: () {
          //           context.setLocale(
          //             context.locale.languageCode == 'en'
          //                 ? Locale('ar')
          //                 : Locale('en'),
          //           );
          //         },
          //         child: Padding(
          //           padding: const EdgeInsets.symmetric(
          //             horizontal: 14,
          //             vertical: 8,
          //           ),
          //           child: Row(
          //             mainAxisSize: MainAxisSize.min,
          //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //             children: [
          //               Padding(padding: EdgeInsets.only(left: 8, right: 11)),
          //               Icon(
          //                 Icons.language_outlined,
          //                 color: seconderyColor,
          //                 size: 15,
          //               ),
          //               SizedBox(width: 10),
          //               CustomText(
          //                 fontFamily: fonts,
          //                 fontWeight: FontWeight.w600,
          //                 color: seconderyColor,
          //                 text: 'Change Language'.tr(),
          //                 fontsize: 14,
          //                 alignment: Alignment.center,
          //               ),
          //             ],
          //           ),
          //         ),
          //       ),

          //       // backgrouncolor: primeryColor,
          //       // textColor: seconderyColor,
          //     ),
          //   ),
          const SizedBox(height: 130),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/image/yum2.png', height: 200, width: 200),
              const SizedBox(height: 25),
              CustomText(
                alignment: Alignment.center,
                color: Colors.white,
                fontsize: 14,
                text: 'subtitle'.tr(),
              ),
              const SizedBox(height: 25),
              CustomButtons(
                backgrouncolor: primeryColor,
                text: 'Log In'.tr(),
                textColor: seconderyColor,
                onPressed: () {
                  // Navigator.pushNamed(context, '/onboarding',);
                  Navigator.pushNamed(context, '/login');
                },
              ),
              const SizedBox(height: 5),
              CustomButtons(
                backgrouncolor: const Color.fromRGBO(243, 233, 181, 1),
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
          // SafeArea(
          //   child: Align(
          //     alignment: Alignment.topRight,
          //     child: Container(
          //       margin: EdgeInsets.all(10), // مسافة من الحواف
          //       padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          //       decoration: BoxDecoration(
          //         color: primeryColor,
          //         borderRadius: BorderRadius.circular(10),
          //         border: Border.all(color: primeryColor.withOpacity(0.5)),
          //       ),
          //       child: InkWell(
          //         onTap: () {
          //           context.setLocale(
          //             context.locale.languageCode == 'en'
          //                 ? Locale('ar')
          //                 : Locale('en'),
          //           );
          //         },
          //         child: Row(
          //           mainAxisSize: MainAxisSize.min,
          //           children: [
          //             Icon(
          //               Icons.language_outlined,
          //               color: seconderyColor,
          //               size: 16,
          //             ),
          //             SizedBox(width: 6),
          //             Flexible(
          //               child: CustomText(
          //                 fontFamily: fonts,
          //                 fontWeight: FontWeight.w600,
          //                 color: seconderyColor,
          //                 text: 'Change Language'.tr(),
          //                 fontsize: 14,
          //                 alignment: Alignment.center,
          //                 // overflow: TextOverflow.ellipsis, // يمنع overflow
          //               ),
          //             ),
          //           ],
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
