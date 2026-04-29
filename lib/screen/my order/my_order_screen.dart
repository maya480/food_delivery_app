import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

// import 'package:food_delivery/auth/widget/custom_app_scaffold.dart';
import 'package:food_delivery/widget/custom_buttons_order.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      // showButtomBar: false,
      title: Text(
        'My Orders'.tr(),
        textAlign: TextAlign.center,
        style: const TextStyle(
        
          fontWeight: FontWeight.bold,
          color: cardColor,
        ),
      ),
      // appbarTitle: 'My Orders'.tr(),
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Padding(
                      //   padding: const EdgeInsets.only(top: 10, left: 20),
                      Expanded(
                        child: SizedBox(
                          width: double.infinity,
                          child: CustomButtonsOrder(
                            onPressed: () {
                              setState(() {
                                selectedIndex = 0;
                              });
                              Navigator.pushReplacementNamed(
                                context,
                                '/myorderactivescreen',
                              );
                            },
                            alignment: Alignment.centerLeft,
                            backgroundcolor: forthColore,
                            text: '  Active  '.tr(),
                            color: seconderyColor,

                            size: 12,
                            isSelected: selectedIndex == 0,
                            // index: 0,
                          ),
                        ),
                      ),
                      // ),
                      const SizedBox(width: 5),
                      // Padding(
                      //   padding: const EdgeInsets.only(
                      //     top: 10,
                      //     left: 6,
                      //     right: 6,
                      //   ),
                      Expanded(
                        child: SizedBox(
                          width: double.infinity,
                          child: CustomButtonsOrder(
                            onPressed: () {
                              setState(() {
                                selectedIndex = 1;
                                Navigator.pushReplacementNamed(
                                  context,
                                  '/myordercompletedscreen',
                                );
                              });
                            },
                            alignment: Alignment.centerLeft,
                            backgroundcolor: forthColore,
                            isSelected: selectedIndex == 1,
                            text: 'Completed'.tr(),
                            color: seconderyColor,
                            size: 12,
                            // index: 1,
                          ),
                        ),
                      ),
                      // ),
                      const SizedBox(width: 5),
                      // Padding(
                      // padding: const EdgeInsets.only(top: 10, right: 20),
                      Expanded(
                        child: SizedBox(
                          // width: double.infinity,
                          child: CustomButtonsOrder(
                            onPressed: () {
                              setState(() {
                                selectedIndex == 2;
                                Navigator.pushReplacementNamed(
                                  context,
                                  '/myordercancelledscreen',
                                );
                              });
                            },
                            alignment: Alignment.centerLeft,
                            backgroundcolor: forthColore,
                            isSelected: selectedIndex == 1,
                            text: 'Cancelled'.tr(),

                            color: seconderyColor,
                            size: 15,
                            // index: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 0),
                  child: Image.asset(
                    height: 190,
                    width: 100,
                    'assets/image/Transfer Document icon.png',
                    color: forthColore,
                  ),
                ),
                CustomText(
                  fontFamily: fonts,
                  fontWeight: FontWeight.bold,
                  color: seconderyColor,
                  fontsize: 20,
                  alignment: Alignment.center,
                  text: "     You don't have any\n active orders at this time"
                      .tr(),
                ),

                // SizedBox(height: 150),
                // Align(
                //   alignment: Alignment.bottomCenter,
                //   child: Image.asset(
                //     'assets/image/Frame 56.png',
                //     // height: 500,
                //     width: double.infinity,
                //     fit: BoxFit.cover,
                //   ),
                // ),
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
    );
  }
}
