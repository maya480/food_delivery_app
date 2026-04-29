import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:food_delivery/auth/auth/home/home_screen.dart';
import 'package:food_delivery/widget/custom_buttons_order.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/widget/custom_payment.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/widget/custom_textformfieled.dart';
import 'package:food_delivery/core/constance.dart';

class Track extends StatelessWidget {
  const Track({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      appbarTitle: 'Delivery time'.tr(),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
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

              Image.asset('assets/image/map.png', height: 200, width: 350),
              const SizedBox(height: 4),
              Center(
                child: CustomPayment(
                  title1: 'Delivery Time'.tr(),

                  title2: 'Estimated Delivery'.tr(),

                  triling: '25 mins',

                  color: seconderyColor,
                  size: 15,
                ),
              ),
              // Divider(),
              const SizedBox(height: 10),
              Row(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: CustomButtonsOrder(
                      backgroundcolor: forthColore,
                      text: 'Return Home'.tr(),
                      onPressed: () {
                        Navigator.pushNamed(context, '/homescreen');
                      },
                      color: seconderyColor,
                      size: 15,
                    ),
                  ),
                  const SizedBox(width: 25),
                  Flexible(
                    child: CustomButtonsOrder(
                      backgroundcolor: seconderyColor,
                      text: 'Track Order'.tr(),
                      onPressed: () {
                        Navigator.pushNamed(context,'/trackorderscreen'
                        );
                      },
                      color: forthColore,
                      size: 15,
                      isSelected: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
