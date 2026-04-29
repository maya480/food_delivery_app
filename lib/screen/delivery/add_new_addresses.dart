import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/widget/custom_textformfieled.dart';
import 'package:food_delivery/core/constance.dart';

class AddNewAddresses extends StatelessWidget {
  const AddNewAddresses({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      appbarTitle: "Add New Address".tr(),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Center(
              child: Image.asset(
                alignment: Alignment.topCenter,
                // height: 270,
                // width: 270,
                'assets/image/Home Icon.png',
              ),
            ),
            const SizedBox(height: 30),
            CustomTextFormField(
                 border: BorderRadius.circular(13),
              labelText: 'Name'.tr(),

              // validatText: 'Please enter your full name'.tr(),
              isPassword: false,
            ),
            const SizedBox(height: 10),

            CustomTextFormField(
                 border: BorderRadius.circular(13),
              labelText: 'Address'.tr(),

              // validatText: 'Please enter your full name'.tr(),
              isPassword: false,
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.all(15),
              child: CustomButtons(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                textColor: cardColor,
                backgrouncolor: seconderyColor,
                size: 14,
                text: 'Apply'.tr(),
                onPressed: () {
                  Navigator.pushNamed(context, '/homescreen');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
