import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/screen/my%20order/success_screen.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';

class CancelledOrderScreen extends StatefulWidget {
  const CancelledOrderScreen({super.key});

  @override
  State<CancelledOrderScreen> createState() => _CancelledOrderScreenState();
}

class _CancelledOrderScreenState extends State<CancelledOrderScreen> {
  int? selectedReasonIndex;
  TextEditingController otherReasonController = TextEditingController();
  List<String> cancelReasons = [
    "Need to change order items".tr(),
    "Delivery time is too long".tr(),
    "Ordered by mistake".tr(),
    "I changed my mind".tr(),
  ];

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: AppBar(
          backgroundColor: primeryColor,
          leadingWidth: 40,
          centerTitle: true,
          leading: IconButton(
            padding: const EdgeInsets.only(left: 25, top: 15, right: 30),
            onPressed: () {
              Navigator.pushNamed(context, '/myorderactivescreen');
            },
            icon: const Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: seconderyColor,
            ),
          ),

          title: Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              // textAlign: TextAlign.center,
              'Cancelled Orders'.tr(),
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
      body: Stack(
        children: [
          Positioned(
            top: 130,
            left: 0,
            right: 0,
            bottom: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),

              child: Material(
                color: cardColor,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    color: cardColor,
                    width: double.infinity,
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),
                          CustomText(
                            alignment: Alignment.center,
                            text:
                                '   Please select the reason for canceling \nyour order to help us improve our service :'
                                    .tr(),

                            color: thiredColor,
                            fontsize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                          const SizedBox(height: 10),
                          ...List.generate(cancelReasons.length, (index) {
                            return Column(
                              children: [
                                RadioListTile<int>(
                                  fillColor: WidgetStateProperty.all(
                                    seconderyColor,
                                  ),
                                  value: index,
                                  groupValue: selectedReasonIndex,
                                  title: CustomText(
                                    text: cancelReasons[index],
                                    color: thiredColor,
                                    fontsize: 16,
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedReasonIndex = value;
                                    });
                                  },
                                ),
                                if (index < cancelReasons.length + 1)
                                  const Divider(
                                    thickness: 1,
                                    indent: 20,
                                    endIndent: 20,
                                    color: forthColore,
                                  ),
                              ],
                            );
                          }),
                          const SizedBox(height: 5),

                          Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: CustomText(
                              text: 'Others :'.tr(),
                              color: thiredColor,
                              fontsize: 15,
                              fontFamily: fonts,
                              // fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: TextField(
                                maxLines: 4,
                                controller: otherReasonController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: drwColor,

                                  hintStyle: const TextStyle(
                                    fontSize: 12,
                                    color: thiredColor,
                                  ),
                                  hintText: 'Other Reason..'.tr(),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          CustomButtons(
                            backgrouncolor: seconderyColor,
                            text: 'Submit'.tr(),
                            onPressed: () {
                              if (selectedReasonIndex != null) {
                                Navigator.push(
                                  context,
                                  PageRouteBuilder(
                                    pageBuilder:
                                        (
                                          context,
                                          animation,
                                          secondaryAnimation,
                                        ) => const SuccessScreen(),
                                    transitionsBuilder:
                                        (
                                          context,
                                          animation,
                                          secondaryAnimation,
                                          child,
                                        ) {
                                          return FadeTransition(
                                            opacity: animation,
                                            child: child,
                                          );
                                        },
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    // animation: CurvedAnimation(
                                    //   parent: AnimationController(
                                    //     vsync: ScaffoldMessenger.of(context),
                                    //     duration: Duration(milliseconds: 300),
                                    //   )..forward(),
                                    //   curve: Curves.bounceOut,
                                    // ),
                                    margin: const EdgeInsets.all(20),
                                    backgroundColor: Colors.red,
                                    content: Text(
                                      'Please select a reason for first'.tr(),
                                      style: const TextStyle(
                                        color: cardColor,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                );
                              }
                            },
                            textColor: cardColor,
                          ),
                          const SizedBox(height: 70),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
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

    // body: SafeArea(
    //   child: ClipRRect(
    //     borderRadius: BorderRadius.only(
    //       topLeft: Radius.circular(30),
    //       topRight: Radius.circular(30),
    //     ),
    //     child: Container(
    //       height:
    //           MediaQuery.of(context).size.height -
    //           AppBar().preferredSize.height,
    //       decoration: BoxDecoration(color: forthColore),
    //       child: Material(
    //         color: cardColor,
    //         child: Column(children: []),
    //       ),
    //     ),
    //   ),
    // ),
  }
}
