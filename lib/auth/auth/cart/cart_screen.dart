import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_buttons.dart';
// import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/auth/widget/custom_card_active.dart';
import 'package:food_delivery/auth/widget/custom_card_cart_drawer.dart';
import 'package:food_delivery/auth/widget/custom_main_scaffold.dart';
// import 'package:food_delivery/auth/widget/custom_ordering.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/auth/widget/custom_textformfieled.dart';
import 'package:food_delivery/auth/widget/quantity_selector.dart';
import 'package:food_delivery/constance.dart';
import 'package:dotted_line/dotted_line.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});
  List<String> order = [
    'assets/image/Rectangle 140.png',
    'assets/image/Rectangle 135.png',
  ];
  List<String> orderPrice = ['\$20.00', '\$12.00'];
  List<String> orderDate = ['29 Nov, 01:20 pm', '28 Nov, 02:30 pm'];
  List<String> orderName = [
    'Strawberry \nShake'.tr(),
    'Broccoli \nLasagna'.tr(),
  ];
  List<String> orderItems = ['2 items'.tr(), '1 item'.tr()];

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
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
              SizedBox(width: 190),
              Expanded(
                child: TextButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(forthColore),
                  ),
                  onPressed: () {},
                  child: Text(
                    'Edit'.tr(),
                    style: TextStyle(color: seconderyColor),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          Divider(thickness: 1, indent: 20, endIndent: 20, color: forthColore),

          /// 🔹 قائمة الطلبات
          ListView.builder(
            itemCount: order.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Column(
                children: [
                  CustomCardCartDrawer(
                    onPressed: () {
                      Navigator.pushNamed(context, '/cancelorderscreen');
                    },
                    buttonText1: "Cancel Order".tr(),
                    date: orderDate[index],
                    title1: orderName[index],
                    title2: orderPrice[index],
                    items: orderItems[index],
                    image: AssetImage(order[index]),
                    quantityWidget: QuantitySelector(),
                  ),
                  Divider(
                    thickness: 1,
                    indent: 20,
                    endIndent: 20,
                    color: forthColore,
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 10),

          /// 🔹 الحسابات
          ListTile(
            title: Text('Subtotal'.tr()),
            trailing: const Text("\$32.00"),
          ),

          ListTile(
            title: Text('Tax and Fees'.tr()),
            trailing: const Text("\$5.00"),
          ),

          ListTile(
            title: Text('Delivery'.tr()),
            trailing: const Text("\$3.00"),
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
            trailing: const Text("\$40.00"),
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomButtons(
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
