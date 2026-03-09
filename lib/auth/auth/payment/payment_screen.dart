import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/auth/widget/custom_main_scaffold.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/constance.dart';

class PaymentScreen extends StatefulWidget {
  PaymentScreen({super.key, this.paymentReasons});
  final paymentReasons;

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int? selectedReasonIndex;

  List<String> paymentReasons = [
    "*** *** *** 43",
    "Apple Play",
    "Paypal",
    "Google play",
  ];
  List<ImageProvider> paymentReasonsImage = [
    AssetImage('assets/image/Card icon.png'),
    AssetImage('assets/image/Mac.png'),
    AssetImage('assets/image/Paypal.png'),
    AssetImage('assets/image/Google-play.png'),
  ];
  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      appbarTitle: 'Payment Methods'.tr(),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ...List.generate(paymentReasons.length, (index) {
              return Column(
                children: [
                  RadioListTile<int>(
                    fillColor: WidgetStateProperty.all(seconderyColor),
                    value: index,
                    groupValue: selectedReasonIndex,
                    controlAffinity: ListTileControlAffinity.trailing,
                    title: CustomText(
                      text: paymentReasons[index],
                      color: thiredColor,
                      fontsize: 16,
                    ),
                    secondary: Image(image: paymentReasonsImage[index]),
                    onChanged: (value) {
                      setState(() {
                        selectedReasonIndex = value;
                      });
                    },
                  ),
                  if (index < paymentReasons.length - 1) SizedBox(height: 6),
                  Divider(
                    thickness: 1,
                    indent: 20,
                    endIndent: 20,
                    color: forthColore,
                  ),
                  SizedBox(height: 6),
                ],
              );
            }),

            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(15),
              child: CustomButtonsOrder(
                backgroundcolor: forthColore,
                text: 'Add New Card'.tr(),
                size: 15,
                onPressed: () {
                  Navigator.pushNamed(context, '/addcard');
                },
                color: seconderyColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
