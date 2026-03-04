import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/auth/widget/custom_card_active.dart';
// import 'package:food_delivery/auth/widget/custom_text.dart';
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
            // height:
            //     MediaQuery.of(context).size.height -
            //     AppBar().preferredSize.height,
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
                                  size: 12,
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
                                  size: 12,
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
                                  size: 12,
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
                        SizedBox(height: 5),
                        CustomCardActive(
                          onPressed: () {
                            Navigator.pushNamed(context, '/cancelorderscreen');
                          },
                          onPressed2: () {
                            Navigator.pushNamed(context, '/cartscreen');
                          },
                          // onpressed2: () {
                          //   Navigator.pushNamed(context, '/cartscreen');
                          // },
                          buttonText1: "Cancel Order".tr(),
                          buttonText2: "Track Order".tr(),
                          date: "29 Nov, 01:20 pm",
                          title1: "Strawberry \nShake".tr(),
                          title2: "\$20.00",
                          items: "2 items".tr(),
                          image: AssetImage('assets/image/Rectangle 140.png'),
                          // height: 120,
                          // width: double.infinity,
                        ),
                        SizedBox(height: 10),
                        Divider(
                          color: forthColore,
                          // thickness: 2,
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
