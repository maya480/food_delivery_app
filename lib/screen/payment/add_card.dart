import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/widget/custom_textformfieled.dart';
import 'package:food_delivery/core/constance.dart';

class AddCard extends StatelessWidget {
  const AddCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      appbarTitle: 'Add Card'.tr(),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset('assets/image/Group 255.png'),
              const SizedBox(height: 20),
              CustomTextFormField(
                   border: BorderRadius.circular(13),
                labelText: 'Card holder name'.tr(),

                isPassword: false,
              ),
              const SizedBox(height: 6),
              CustomTextFormField(
                   border: BorderRadius.circular(13),
                labelText: 'Card Number'.tr(),
                hintText: '000 000 000',

                isPassword: false,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                         border: BorderRadius.circular(13),
                      labelText: 'Expiry date'.tr(),
                      hintText: '22/4',
                      // validatText: 'Please enter your full name'.tr(),
                      isPassword: false,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: CustomTextFormField(
                         border: BorderRadius.circular(13),
                      labelText: 'CVV'.tr(),
                      hintText: '000',
                      // validatText: 'Please enter your full name'.tr(),
                      isPassword: false,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(15),
                child: CustomButtons(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  textColor: cardColor,
                  backgrouncolor: seconderyColor,
                  size: 15,
                  text: 'Save Card'.tr(),
                  onPressed: () {
                    Navigator.pushNamed(context, '/');
                  },
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
