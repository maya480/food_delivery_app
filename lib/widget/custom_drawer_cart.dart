// import 'dart:ffi';

import 'package:dotted_line/dotted_line.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// importod_delivery/model/cart_data.dart';
import 'package:food_delivery/model/cart_food.dart';
import 'package:food_delivery/services/cart_storage.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
// import 'package:food_delivery/screen/cart/cart_screen.dart';
// import 'package:food_delivery/services/cart_storage.dart';
// import 'package:food_delivery/widget/custom_drawer2_cart.dart';
// import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';

class CustomDrawerCart extends StatefulWidget {
  const CustomDrawerCart({super.key});

  @override
  State<CustomDrawerCart> createState() => _CustomDrawerCartState();
}

class _CustomDrawerCartState extends State<CustomDrawerCart> {
  void loadCarts() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: context.locale.languageCode == 'en'
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: seconderyColor,
            borderRadius: context.locale.languageCode == 'en'
                ? const BorderRadius.only(
                    topRight: Radius.circular(60),
                    bottomRight: Radius.circular(60),
                  )
                : const BorderRadius.only(
                    topLeft: Radius.circular(60),
                    bottomLeft: Radius.circular(60),
                  ),
          ),
          child: FutureBuilder<List<CartFood>>(
            future: CartStorage().getCart(),
            builder: (context, snapshot) {
              // ⏳ Loading
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(color: cardColor),
                );
              }

              // ❌ Empty Cart
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return buildEmptyDrawer(context);
              }

              // ✅ Full Cart
              final cartItems = snapshot.data!;

              return buildFullDrawer(context, cartItems);
            },
          ),
        ),
      ),
    );
  }

  Widget buildEmptyDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: seconderyColor,
      child: Column(
        children: [
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset('assets/image/Frame 74.png', height: 25, width: 25),
              const SizedBox(width: 12),
              CustomText(
                text: 'Cart'.tr(),
                alignment: Alignment.topCenter,
                color: cardColor,
                fontsize: 20,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Divider(color: primeryColor, indent: 30, endIndent: 30),
          const SizedBox(height: 20),
          CustomText(
            alignment: Alignment.center,
            text: 'Your cart is empty'.tr(),
            fontsize: 16,
            color: cardColor,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 80),
          IconButton(
            onPressed: () async {
              await Navigator.pushNamed(context, '/myorderscreen');
              setState(() {});
            },
            icon: const Icon(Icons.add_circle_outline, size: 130, color: cardColor),
          ),
          CustomText(
            alignment: Alignment.center,
            text: "Want to add\n something ?".tr(),
            fontWeight: FontWeight.w600,
            fontsize: 18,
            color: cardColor,
          ),
        ],
      ),
    );
  }

  Widget buildFullDrawer(BuildContext context, List<CartFood> cartItems) {
    double subtotal = 0;
    for (var item in cartItems) {
      subtotal += item.price * item.quantity;
    }
    double tax = subtotal * 0.1; // 10% (غيرها حسب بدك)
    double delivery = 3.0;
    double total = subtotal + tax + delivery;

    return Drawer(
      backgroundColor: seconderyColor,

      child: Column(
        children: [
          const SizedBox(height: 50),

          /// Header
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset('assets/image/Frame 74.png', height: 25, width: 25),
              const SizedBox(width: 12),
              CustomText(
                text: 'Cart'.tr(),
                alignment: Alignment.topCenter,
                color: cardColor,
                fontsize: 20,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Divider(color: primeryColor, indent: 30, endIndent: 30),
          const SizedBox(height: 10),
          CustomText(
            alignment: Alignment.center,
            text: 'You have ${cartItems.length} items in the cart'.tr(),
            fontsize: 14,
            color: cardColor,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 15),

          /// List
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(item.image2!, width: 60, height: 60),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ' ${item.name}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: cardColor,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              ' \$${item.price}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: cardColor,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CustomText(
                              text: item.date,
                              color: cardColor,
                              fontsize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            //
                            CustomText(
                              text: "${item.quantity} items".tr(),
                              color: cardColor,
                              fontsize: 12,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const Divider(color: cardColor, indent: 30, endIndent: 30),
          const SizedBox(height: 5),

          /// 🔹 الحسابات
          ListTile(
            title: Text(
              'Subtotal'.tr(),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.normal,
                color: cardColor,
              ),
            ),
            trailing: Text(
              "\$${subtotal.toStringAsFixed(2)}",
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.normal,
                color: cardColor,
              ),
            ),
          ),

          ListTile(
            title: Text(
              'Tax and Fees'.tr(),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.normal,
                color: cardColor,
              ),
            ),
            trailing: Text(
              "\$${tax.toStringAsFixed(2)}",
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.normal,
                color: cardColor,
              ),
            ),
          ),

          ListTile(
            title: Text(
              'Delivery'.tr(),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.normal,
                color: cardColor,
              ),
            ),
            trailing: Text(
              "\$${delivery.toStringAsFixed(2)}",
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.normal,
                color: cardColor,
              ),
            ),
          ),

          const SizedBox(height: 10),

          const DottedLine(
            lineLength: 250,
            dashLength: 3,
            dashGapLength: 2,
            lineThickness: 2,
            dashColor: Color.fromARGB(173, 238, 238, 238),
          ),

          ListTile(
            title: Text(
              'Total'.tr(),
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: cardColor,
              ),
            ),
            trailing: Text(
              "\$${total.toStringAsFixed(2)}",
              style: const TextStyle(color: cardColor),
            ),
          ),

          CustomButtons(
            backgrouncolor: primeryColor,
            textColor: seconderyColor,
            text: 'Checkout',
            fontWeight: FontWeight.w700,

            size: 16,
            onPressed: () {
              Navigator.pushNamed(context, '/cartscreen');
            },
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
