import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/model/cart_food.dart';
import 'package:food_delivery/services/cart_storage.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
// import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
// import 'package:food_delivery/auth/widget/custom_card_active.dart';
import 'package:food_delivery/widget/custom_card_cart_drawer.dart';
import 'package:food_delivery/widget/custom_drawer_cart.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
// import 'package:food_delivery/auth/widget/custom_ordering.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/widget/custom_textformfieled.dart';
import 'package:food_delivery/widget/quantity_selector.dart';
import 'package:food_delivery/core/constance.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool isAddedToCart = false;

  bool isRemovedFromCart = false;
  final List<Widget> myPages = [const CustomDrawerCart()];

  List<CartFood> cart = [];
  void loadCarts() async {
    final prefs = await SharedPreferences.getInstance();
    final cartData = prefs.getStringList('carts') ?? [];
    setState(() {
      cart = cartData.map((item) => CartFood.fromJson(item)).toList();
    });
  }

  @override
  void initState() {
    super.initState();
    loadCart();
  }

  void loadCart() async {
    final carts = await CartStorage().getCart();
    setState(() {
      cart = carts;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      // onPressed: () {
      //   Navigator.pushNamed(context, '/myorderscreen');
      // },
      appbarTitle: 'Confirm Order'.tr(),
      child: ListView(
        padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
        children: [
          /// 🔹 Shipping Address
          Row(
            children: [
              CustomText(
                text: 'Shipping Address'.tr(),
                fontWeight: FontWeight.bold,
                fontsize: 20,
              ),
              const SizedBox(width: 5),
              Image.asset('assets/image/Write icon.png', height: 15, width: 15),
            ],
          ),

          const SizedBox(height: 10),

          CustomTextFormField(
            border: BorderRadius.circular(26),
            hintText: '778 Locust View Drive Oaklanda, CA'.tr(),
          ),

          const SizedBox(height: 20),

          /// 🔹 Order Summary
          Row(
            children: [
              CustomText(
                text: 'Order Summary'.tr(),
                fontWeight: FontWeight.w500,
                fontsize: 17,
              ),
              const SizedBox(width: 120),
              Expanded(
                child: TextButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(forthColore),
                  ),
                  onPressed: () {},
                  child: Text(
                    'Edit'.tr(),
                    style: const TextStyle(fontSize: 12, color: seconderyColor),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          const Divider(thickness: 1, indent: 20, endIndent: 20, color: forthColore),

          /// 🔹 قائمة الطلبات
          FutureBuilder<List<CartFood>>(
            future: CartStorage().getCart(),
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(
                  child: Text(
                    'Cart is empty',
                    style: TextStyle(fontSize: 16, color: thiredColor),
                  ),
                );
              }

              final cartItems = snapshot.data!;

              double subtotal = 0;
              for (var item in cartItems) {
                subtotal += item.price * item.quantity;
              }
              double tax = subtotal * 0.1; // 10% (غيرها حسب بدك)
              double delivery = 3.0;
              double total = subtotal + tax + delivery;

              return Column(
                children: [
                  ListView.builder(
                    itemCount: cartItems.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = cartItems[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Column(
                          children: [
                            CardContent(
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  '/cancelorderscreen',
                                );
                                setState(() {});
                                loadCart();
                              },
                              onpressed: () async {
                                await CartStorage().removeFromCart(index);
                                loadCart();
                              },
                              buttonText1: "Cancel Order".tr(),
                              date: item.date.toString(),
                              title1: item.name,
                              title2: "\$${item.price}",
                              items: "${item.quantity} items",

                              CardImage: Image.asset(
                                item.image,
                                height: 110,
                                width: 70,
                              ),

                              quantityWidget: QuantitySelector(
  quantity: cartItems[index].quantity, // القيمة الحالية
  onChanged: (newQty) async {
    setState(() {
      cartItems[index] = cartItems[index].copyWith(quantity: newQty); // 🔥 تحديث parent
    });
    await CartStorage().updateQuantity(cartItems[index].id, newQty);
  },
),

                              showIcon: true,
                              isCard: true,
                            ),

                            const Divider(
                              thickness: 1,
                              indent: 20,
                              endIndent: 20,
                              color: forthColore,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 5),

                  /// 🔹 الحسابات
                  ListTile(
                    title: Text('Subtotal'.tr()),
                    trailing: Text("\$${subtotal.toStringAsFixed(2)}"),
                  ),

                  ListTile(
                    title: Text('Tax and Fees'.tr()),
                    trailing: Text("\$${tax.toStringAsFixed(2)}"),
                  ),

                  ListTile(
                    title: Text('Delivery'.tr()),
                    trailing: Text("\$${delivery.toStringAsFixed(2)}"),
                  ),

                  const SizedBox(height: 10),

                  DottedLine(
                    dashLength: 4,
                    dashGapLength: 2,
                    lineThickness: 2,
                    dashColor: Colors.grey.shade200,
                  ),

                  ListTile(
                    title: Text(
                      'Total'.tr(),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    trailing: Text("\$${total.toStringAsFixed(2)}"),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 40),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomButtons(
              size: 14,
              backgrouncolor: forthColore,
              text: 'Place Order'.tr(),
              onPressed: () {
                Navigator.pushNamed(context, '/payment');
              },
              textColor: seconderyColor,
            ),
          ),

          const SizedBox(height: 70),
        ],
      ),
    );
  }
}
