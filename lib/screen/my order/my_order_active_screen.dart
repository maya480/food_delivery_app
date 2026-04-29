import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/model/cart_data.dart';
import 'package:food_delivery/model/cart_food.dart';
import 'package:food_delivery/services/cart_storage.dart';
// import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_buttons_order.dart';
import 'package:food_delivery/widget/custom_card_active.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
// import 'package:food_delivery/auth/widget/custom_text.dart';
// import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';

class MyOrderActiveScreen extends StatefulWidget {
  const MyOrderActiveScreen({super.key});

  @override
  State<MyOrderActiveScreen> createState() => _MyOrderActiveScreenState();
}

class _MyOrderActiveScreenState extends State<MyOrderActiveScreen> {
  bool isAddedToCart = false;
  bool isRemovedFromCart = false;
  List<CartFood> cartItems = [];
  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      // showButtomBar: false,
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
                          // index: 0,
                          isSelected: true,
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
                          isSelected: false,
                          // index: 2,
                        ),
                        // ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Divider(
                  color: forthColore,
                  indent: 30,
                  endIndent: 30,
                  height: 0,
                ),
                const SizedBox(height: 5),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: food.length,
                  itemBuilder: (BuildContext context, int index) {
                    final item = food[index];
                    return CustomCardActive(
                      onPressed: () {
                        Navigator.pushNamed(context, '/cancelorderscreen');
                      },
                      onPressed2: () async {
                        final item = food[index];
                        setState(() {
                          cartItems.add(item);
                        });
                         await CartStorage().addToCart(item);
                        Navigator.pushNamed(context, '/cartscreen');
                      },
                      buttonText1: "Cancel Order".tr(),
                      buttonText2: "Track Order".tr(),
                      date: item.date.toString(),
                      title1: item.name,
                      title2: "\$${item.price}",
                      items: "${item.quantity} items",
                      image: AssetImage(item.image),
                      onpressed2: () {
                        
                      },
                      
                      
                    );
                  },
                ),
                const SizedBox(height: 10),
                const Divider(
                  color: forthColore,
                  // thickness: 2,
                  indent: 30,
                  endIndent: 30,
                  height: 0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
