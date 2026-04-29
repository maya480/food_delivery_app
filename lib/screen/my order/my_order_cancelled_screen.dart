import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_buttons_order.dart';
import 'package:food_delivery/widget/custom_card_active.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/core/constance.dart';

class MyOrderCancelledScreen extends StatefulWidget {
  const MyOrderCancelledScreen({super.key});

  @override
  State<MyOrderCancelledScreen> createState() => _MyOrderCancelledScreenState();
}

class _MyOrderCancelledScreenState extends State<MyOrderCancelledScreen> {
  List<String> cancelledOrders = [
    'assets/image/Rectangle 133 (1).png',
    'assets/image/Rectangle fruit.png',
  ];
  List<String> cancelledOrderNames = [
    'Sushi Wave'.tr(),
    'Fruit and \nBerry Tea'.tr(),
  ];
  List<String> cancelledOrderPrices = ['\$ 25.00', '\$ 15.00'];

  List<String> cancelledOrderDates = ['02 Nov, 04:00 pm ', '12 Oct, 03:15 pm '];

  List<String> cancelledOrderItems = ['2 items'.tr(), '3 items'.tr()];

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      appbarTitle: 'My Orders'.tr(),
      // showButtomBar: false,
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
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
                          isSelected: false,

                          // index: 0,
                        ),
                      ),
                      // ),
                      const SizedBox(width: 3),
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
                      const SizedBox(width: 3),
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
                          isSelected: true,
                          // index: 2,
                        ),
                        // ),
                      ),
                    ],
                  ),
                ),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: cancelledOrders.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        CustomCardActive(
                          image: AssetImage(cancelledOrders[index]),
                          title1: cancelledOrderNames[index],
                          title2: cancelledOrderPrices[index],
                          date: cancelledOrderDates[index],
                          items: cancelledOrderItems[index],
                          onPressed: () {},
                          subtitle: 'Order cancelled'.tr(),
                          icon: Icons.check_circle_outline,
                          buttonText1: '',
                          buttonText2: '',
                        ),
                        if (index < cancelledOrders.length)
                          const Divider(
                            thickness: 1,
                            indent: 20,
                            endIndent: 20,
                            color: forthColore,
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
