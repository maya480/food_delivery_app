// import 'package:dotted_line/dotted_line.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_buttons.dart';
// import 'package:food_delivery/auth/widget/custom_buttons.dart';
// import 'package:food_delivery/auth/widget/custom_card_active.dart';
import 'package:food_delivery/auth/widget/custom_card_cart_drawer.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/auth/widget/quantity_selector.dart';
import 'package:food_delivery/constance.dart';

class CustomOrdering extends StatelessWidget {
  CustomOrdering({super.key});

  List<String> order = ['assets/image/regt2 (1).png', 'assets/image/regt.png'];
  List<String> orderPrice = ['\$20.00', '\$12.00'];
  List<String> orderDate = ['29 Nov,24 \n01:20 pm', '28 Nov,24\n02:30 pm'];
  List<String> orderName = [
    'Strawberry \nShake'.tr(),
    'Broccoli \nLasagna'.tr(),
  ];
  List<String> orderItems = ['2 items'.tr(), '1 item'.tr()];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              text: 'You have 2 items in the cart'.tr(),
              color: cardColor,
              fontWeight: FontWeight.w500,
              fontsize: 15,
            ),
          ],
        ),
        SizedBox(height: 10),

        /// 🔹 قائمة الطلبات
        Column(
          mainAxisSize:
              MainAxisSize.min, // 2. تحديد حجم الكولوم الداخلي بأقل مساحة ممكنة
          children: List.generate(order.length, (index) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomCartDrawer(
                  height: 170,
                  // 3. تأكد أن الـ CustomCardActive لا يحتوي على Expanded داخله دون Row
                  cardColor: cardColor,
                  date: orderDate[index],
                  title1: orderName[index],
                  title2: orderPrice[index],

                  image: AssetImage(order[index]),
                  quantityWidget: QuantitySelector(),

                  showIcon: false,
                  //  isCardMode: true,
                ),
                Divider(
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                  color: cardColor,
                ),
              ],
            );
          }),
        ),

        //   child: Column(
        //     mainAxisSize: MainAxisSize.min,
        //     crossAxisAlignment: CrossAxisAlignment.stretch,
        //     children: [
        //       CustomText(
        //         alignment: Alignment.topCenter,
        //         text: 'You have 2 items in the cart'.tr(),
        //         color: cardColor,
        //         fontWeight: FontWeight.w500,
        //         fontsize: 15,
        //       ),
        //       SizedBox(height: 10),

        //       /// 🔹 قائمة الطلبات
        //       Column(
        //         mainAxisSize: MainAxisSize
        //             .min, // 2. تحديد حجم الكولوم الداخلي بأقل مساحة ممكنة
        //         children: List.generate(order.length, (index) {
        //           return Column(
        //             mainAxisSize: MainAxisSize.min,
        //             children: [
        //               CustomCardActive(
        //                 height:
        //                     120, // 3. تأكد أن الـ CustomCardActive لا يحتوي على Expanded داخله دون Row
        //                 cardColor: seconderyColor,
        //                 date: orderDate[index],
        //                 title1: orderName[index],
        //                 title2: orderPrice[index],
        //                 items: orderItems[index],
        //                 image: AssetImage(order[index]),
        //                 quantityWidget: QuantitySelector(),
        //               ),
        //               Divider(),
        //             ],
        //           );
        //         }),
        //       ),

        //       /// 🔹 الحسابات
        ListTile(title: Text('Subtotal'.tr()), trailing: Text("\$32.00")),
        ListTile(title: Text('Tax and Fees'.tr()), trailing: Text("\$5.00")),
        ListTile(title: Text('Delivery'.tr()), trailing: Text("\$3.00")),

        DottedLine(
          dashLength: 3,
          dashGapLength: 1,
          lineThickness: 2,
          dashColor: cardColor.withOpacity(0.5),
        ),

        ListTile(
          title: Text(
            'Total'.tr(),
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          trailing: Text("\$40.00"),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          child: CustomButtons(
            size: 14,
            backgrouncolor: primeryColor,
            // 4. تصحيح الخطأ الإملائي في كلمة Checkout ليتطابق مع ملفات الترجمة
            text: 'Checkout'.tr(),
            onPressed: () {
              Navigator.pushNamed(context, '/cartscreen');
            },
            textColor: seconderyColor,
          ),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
