import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/widget/custom_payment.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/widget/custom_textformfieled.dart';
import 'package:food_delivery/core/constance.dart';

class Payment extends StatelessWidget {
  const Payment({super.key, this.showImage = false});
  final bool showImage;
  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      appbarTitle: 'Payment'.tr(),
      child: Padding(
        padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  CustomText(
                    text: 'Shipping Address'.tr(),
                    fontWeight: FontWeight.bold,
                    fontsize: 20,
                  ),
                  const SizedBox(width: 5),
                  Image.asset(
                    'assets/image/Write icon.png',
                    height: 15,
                    width: 15,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              CustomTextFormField(
                border: BorderRadius.circular(26),
                hintText: '778 Locust View Drive Oaklanda, CA',
              ),
              const SizedBox(height: 30),

              CustomPayment(
                title1: 'Order Summary'.tr(),
                subtitle1: 'Edit'.tr(),
                title2: 'Strawberry Shake'.tr(),
                subtitle2: '2 items'.tr(),
                title3: 'Broccoli Lasagna'.tr(),
                subtitle3: '1 items'.tr(),
                triling: '\$40.00',
                color: thiredColor,
                size: 18,
              ),

              CustomPayment(
                title1: 'Payment Method'.tr(),
                subtitle1: 'Edit'.tr(),
                title2: 'Credit Card'.tr(),
                image: AppImages.logo,

                triling: '*** *** 43 /00 /000',
                color: thiredColor,
                size: 12,
                background: drwColor,
              ),

              CustomPayment(
                title1: 'Delivery Time'.tr(),

                title2: 'Estimated Delivery'.tr(),

                triling: '25 mins',

                color: seconderyColor,
                size: 15,
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: CustomButtons(
                  backgrouncolor: forthColore,
                  text: 'Pay Now'.tr(),
                  size: 15,
                  onPressed: () {
                    Navigator.pushNamed(context, '/sucssescart');
                  },
                  textColor: seconderyColor,
                ),
              ),
              const SizedBox(height: 70),
            ],
          ),
        ),
      ),
    );
  }
}
