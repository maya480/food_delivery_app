import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/constance.dart';

class MyOrdercomletedScreen extends StatefulWidget {
  const MyOrdercomletedScreen({super.key});

  @override
  State<MyOrdercomletedScreen> createState() => _MyOrdercomletedScreenState();
}

class _MyOrdercomletedScreenState extends State<MyOrdercomletedScreen> {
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
                                  isSelected: false,

                                  // index: 0,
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
                                  isSelected: true,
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
                                  // isSelected: true,
                                  // index: 2,
                                ),
                                // ),
                              ),
                            ],
                          ),
                        ),
                        Text('ooooooo'),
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
