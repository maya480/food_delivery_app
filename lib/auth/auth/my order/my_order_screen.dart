import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

// import 'package:food_delivery/auth/widget/custom_app_scaffold.dart';
import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/constance.dart';

class MyOrderScreen extends StatefulWidget {
  MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  int selectedIndex = -1;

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
            width: double.infinity,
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

                                    size: 15,
                                    isSelected: selectedIndex == 0,
                                    // index: 0,
                                  ),
                                ),
                              ),
                              // ),
                              SizedBox(width: 5),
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
                                    size: 15,
                                    // index: 1,
                                  ),
                                ),
                              ),
                              // ),
                              SizedBox(width: 5),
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
                          text:
                              "     You don't have any\n active orders at this time"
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
            ),
          ),
        ),
      ),
    );
  }
}
