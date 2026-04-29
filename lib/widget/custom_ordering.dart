import 'package:dotted_line/dotted_line.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/core/constance.dart';
import 'package:food_delivery/model/cart_food.dart';
import 'package:food_delivery/services/cart_storage.dart';
import 'package:food_delivery/widget/custom_buttons.dart';

class CustomOrdering extends StatefulWidget {
  const CustomOrdering({super.key});

  @override
  State<CustomOrdering> createState() => _CustomOrderingState();
}

class _CustomOrderingState extends State<CustomOrdering> {
  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CartFood>>(
      future: CartStorage().getCart(),
      builder: (context, snapshot) {
        /// ⏳ Loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: cardColor));
        }

        /// ❌ Empty
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Text(
              'Cart is empty'.tr(),
              style: const TextStyle(color: cardColor),
            ),
          );
        }

        final cart = snapshot.data!;

        /// ✅ Content
        return Column(
          children: [
            /// عدد العناصر
            Text(
              'You have ${cart.length} items in the cart'.tr(),
              style: const TextStyle(color: cardColor, fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 10),

            /// 🔥 LIST VIEW BUILDER
            ListView.builder(
              itemCount: cart.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final item = cart[index];

                return ListTile(
                  leading: Image.asset(item.image, width: 40, height: 60),

                  title: Text(
                    item.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text(' \$${item.price}'),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      /// ➖
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () async {
                          await CartStorage().decrementQuantity(index);
                          refresh();
                        },
                      ),

                      /// الكمية
                      Text(
                        "${item.quantity}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      /// ➕
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () async {
                          await CartStorage().incrementQuantity(index as String);
                          refresh();
                        },
                      ),

                      /// 🗑️ حذف
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () async {
                          await CartStorage().removeFromCart(index);
                          refresh();
                        },
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            /// الحسابات (مؤقتة)
            ListTile(title: Text('Subtotal'.tr()), trailing: const Text("\$32.00")),
            ListTile(
              title: Text('Tax and Fees'.tr()),
              trailing: const Text("\$5.00"),
            ),
            ListTile(title: Text('Delivery'.tr()), trailing: const Text("\$3.00")),

            DottedLine(
              dashLength: 3,
              dashGapLength: 1,
              lineThickness: 2,
              dashColor: cardColor.withOpacity(0.5),
            ),

            ListTile(
              title: Text(
                'Total'.tr(),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              trailing: const Text("\$40.00"),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1),
              child: CustomButtons(
                size: 14,
                backgrouncolor: primeryColor,
                text: 'Checkout'.tr(),
                onPressed: () {
                  Navigator.pushNamed(context, '/cartscreen');
                },
                textColor: seconderyColor,
              ),
            ),

            const SizedBox(height: 20),
          ],
        );
      },
    );
  }
}
