import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
// import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/constance.dart';

class MyOrderActiveScreen extends StatelessWidget {
  const MyOrderActiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // showButtomBar: false,
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: AppBar(
          backgroundColor: primeryColor,
          leadingWidth: 40,
          centerTitle: true,
          leading: IconButton(
            padding: EdgeInsets.only(left: 25, top: 15, right: 30),
            onPressed: () {
              Navigator.pushNamed(context, '/homescreen');
            },
            icon: Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: seconderyColor,
              fontWeight: FontWeight.w500,
            ),
          ),

          title: Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              // textAlign: TextAlign.center,
              'My Orders'.tr(),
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
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: Container(
            height:
                MediaQuery.of(context).size.height -
                AppBar().preferredSize.height,
            decoration: BoxDecoration(color: cardColor),
            child: Material(
              color: cardColor,
              child: Stack(
                children: [
                  SingleChildScrollView(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 20,
                            right: 20,
                            top: 20,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Padding(
                              //   padding: const EdgeInsets.only(top: 10, left: 20),
                              Expanded(
                                child: CustomButtonsOrder(
                                  onPressed: () {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      '/myorderactivescreen',
                                    );
                                  },
                                  alignment: Alignment.centerLeft,
                                  backgroundcolor: seconderyColor,
                                  text: '  Active  '.tr(),
                                  color: cardColor,
                                  size: 15,
                                  // index: 0,
                                  isSelected: true,
                                ),
                              ),
                              // ),
                              SizedBox(width: 3),
                              // Padding(
                              //   padding: const EdgeInsets.only(
                              //     top: 10,
                              //     left: 6,
                              //     right: 6,
                              //   ),
                              Flexible(
                                child: CustomButtonsOrder(
                                  onPressed: () {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      '/myordercompletedscreen',
                                    );
                                  },
                                  alignment: Alignment.centerLeft,
                                  backgroundcolor: forthColore,
                                  text: 'Completed'.tr(),
                                  color: seconderyColor,
                                  size: 15,
                                  isSelected: false,
                                  // index: 1,
                                ),
                              ),
                              // ),
                              SizedBox(width: 3),
                              // Padding(
                              // padding: const EdgeInsets.only(top: 10, right: 20),
                              Flexible(
                                child: CustomButtonsOrder(
                                  onPressed: () {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      '/myordercancelledscreen',
                                    );
                                  },
                                  alignment: Alignment.centerLeft,
                                  backgroundcolor: forthColore,
                                  text: 'Cancelled'.tr(),
                                  color: seconderyColor,
                                  size: 15,
                                  isSelected: false,
                                  // index: 2,
                                ),
                                // ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        Divider(
                          color: forthColore,
                          indent: 30,
                          endIndent: 30,
                          height: 0,
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.only(left: 10),
                              height: 90,
                              width: 90,
                              child: Image.asset(
                                'assets/image/Rectangle 140.png',
                              ),
                            ),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CustomText(
                                      text: 'Strawberry shake',
                                      fontsize: 20,
                                      color: thiredColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(width: 20),

                                    CustomText(
                                      text: '\$20.00',
                                      fontsize: 20,
                                      color: seconderyColor,
                                    ),
                                    SizedBox(height: 4),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  children: [
                                    CustomText(
                                      text: '29 Nov, 01:20 pm',
                                      fontWeight: FontWeight.w200,
                                      color: thiredColor,
                                      fontsize: 14,
                                    ),
                                    SizedBox(width: 80),
                                    CustomText(
                                      color: Colors.grey.shade400,
                                      text: '2 items',
                                      fontsize: 14,
                                      fontWeight: FontWeight.w200,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 7),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Align(
                                      alignment: Alignment.bottomLeft,
                                      child: CustomButtons(
                                        padding: EdgeInsets.only(top: 20),
                                        size: 15,
                                        text: 'Cancel Order',
                                        onPressed: () {},
                                        backgrouncolor: seconderyColor,
                                        textColor: forthColore,
                                      ),
                                    ),
                                    SizedBox(width: 2),
                                    Align(
                                      alignment: Alignment.bottomLeft,
                                      child: CustomButtons(
                                        padding: EdgeInsets.only(top: 20),
                                        size: 15,
                                        text: 'Track Driver',
                                        onPressed: () {},
                                        backgrouncolor: forthColore,
                                        textColor: seconderyColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 10),

                        Divider(
                          color: forthColore,
                          indent: 30,
                          endIndent: 30,
                          height: 0,
                        ),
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
