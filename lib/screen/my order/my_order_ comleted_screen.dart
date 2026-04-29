import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/model/cart_data.dart';
import 'package:food_delivery/model/cart_food.dart';
import 'package:food_delivery/screen/my%20order/leave_review.dart';
import 'package:food_delivery/services/cart_storage.dart';
import 'package:food_delivery/widget/custom_buttons_order.dart';
import 'package:food_delivery/widget/custom_card_active.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/core/constance.dart';

class MyOrdercomletedScreen extends StatefulWidget {
  const MyOrdercomletedScreen({super.key});

  @override
  State<MyOrdercomletedScreen> createState() => _MyOrdercomletedScreenState();
}

class _MyOrdercomletedScreenState extends State<MyOrdercomletedScreen> {
  int? selectedReasonIndex;
  List<String> completedOrders = [
    'assets/image/Rectangle 134.png',
    'assets/image/brger.png',
    'assets/image/Rectangle coffe.png',
    'assets/image/Rectangle strow.png',
  ];
  List<String> completedOrderDates = [
    '29 Nov, 01:20 pm',
    '28 Nov, 02:30 pm',
    '27 Nov, 11:45 am',
    '26 Nov, 03:15 pm',
  ];
  List<String> completedOrderItems = [
    '2 items'.tr(),
    '1 item'.tr(),
    '3 items'.tr(),
    '2 items'.tr(),
  ];
  List<String> completedOrderPrices = [
    '\$50.00',
    '\$25.00',
    '\$75.00',
    '\$40.00',
  ];
  List<String> completedOrderNames = [
    'Chicken Curry'.tr(),
    'Bean and \nVegetable Burger'.tr(),
    'Veggie Pizza'.tr(),
    'Strawberry Shake'.tr(),
  ];

  @override
  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      appbarTitle: 'My Orders'.tr(),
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
                          isSelected: true,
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
                          isSelected: false,
                          // isSelected: true,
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
                  itemCount: completedOrders.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        CustomCardActive(
                          onPressed2: () async {
                            final newItem = CartFood(
                              image2: '',
                              id: food[index].id,
                              name: food[index].name,
                              price: food[index].price,
                              quantity: 1,
                              image: food[index].image,
                              date: DateTime.now().toString(), isAddedToCart: false,
                            );

                            await CartStorage().addToCart(newItem);

                            Navigator.pushNamed(context, '/cartscreen');
                          },
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LeaveReview(
                                  itemName: completedOrderNames[index],
                                  itemImage: completedOrders[index],
                                ),
                              ),
                            );
                          },
                          image: AssetImage(completedOrders[index]),
                          title1: completedOrderNames[index],
                          title2: completedOrderPrices[index],
                          date: completedOrderDates[index],
                          items: completedOrderItems[index],
                          icon: Icons.check_circle_outline,

                          buttonText1: 'Leave a review'.tr(),
                          buttonText2: 'Order Again'.tr(),
                          subtitle: "Order delivered".tr(),
                        ),
                        if (index < completedOrders.length - 1)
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
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
