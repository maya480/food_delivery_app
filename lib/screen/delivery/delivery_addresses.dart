import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_buttons.dart';
// import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/core/constance.dart';

class DeliveryAddresses extends StatelessWidget {
  DeliveryAddresses({super.key});
  List<String> addressTypes = [
    'My home'.tr(),
    'My Office'.tr(),
    "Parent's House".tr(),
  ];
  List<String> addresses = [
    '778 Locust View Drive Oakland, CA',
    '123 Main Street, Springfield, IL',
    '456 Elm Street, Anytown, TX',
  ];

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      appbarTitle: 'Delivery Addresses'.tr(),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: addressTypes.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      ListTile(
                        leading: Image.asset('assets/image/Home Icon.png'),
                        title: Text(addressTypes[index]),
                        subtitle: Text(addresses[index]),
                        trailing: const Icon(Icons.edit_outlined),
                      ),
                      if (index < addressTypes.length - 1)
                        const Divider(
                          thickness: 1,
                          indent: 20,
                          endIndent: 20,
                          color: forthColore,
                        ),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(15),
              child: CustomButtons(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                textColor: seconderyColor,
              
                text: 'Add New Address'.tr(),
                size: 15,
                onPressed: () {
                  Navigator.pushNamed(context, '/addnewadresses');
                },
                backgrouncolor: forthColore,
              ),
            ),
            const SizedBox(height: 150),
          ],
        ),
      ),
    );
  }
}
