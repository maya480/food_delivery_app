import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/widget/custom_buttons_order.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/constance.dart';

class CustomDrawerProfile extends StatelessWidget {
  const CustomDrawerProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        clipBehavior: Clip.antiAlias,
        // width: MediaQuery.of(context).size.width * 0.7,
        decoration: BoxDecoration(
          color: seconderyColor,
          borderRadius: context.locale.languageCode == 'en'
              ? BorderRadius.only(
                  topRight: Radius.circular(60),
                  bottomRight: Radius.circular(60),
                )
              : BorderRadius.only(
                  topLeft: Radius.circular(60),
                  bottomLeft: Radius.circular(60),
                ),
        ),
        child:
            // Divider(color: primeryColor, indent: 20, endIndent: 20,),
            ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(
                        top: 25,
                        left: 20,
                        right: 20,
                        bottom: 10,
                      ),
                      color: seconderyColor,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundColor: primeryColor,
                            child: const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                          const SizedBox(height: 15),
                          const Text(
                            "John Smith",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            "loremipsum@email.com",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),

                    ListTile(
                      leading: Image.asset(
                        'assets/image/Component 41.png',
                        height: 35,
                        width: 35,
                      ),

                      title: Text(
                        'My Orders'.tr(),
                        style: TextStyle(
                          color: drwColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, '/myorderscreen');
                      },
                    ),
                    SizedBox(height: 2),
                    Divider(
                      color: cardColor,
                      indent: 30,
                      endIndent: 30,
                      height: 0,
                    ),
                    SizedBox(height: 2),
                    ListTile(
                      leading: Image.asset(
                        'assets/image/Component 44.png',
                        height: 35,
                        width: 35,
                      ),
                      title: Text(
                        'My Profile'.tr(),
                        style: TextStyle(color: drwColor),
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, '/myprofile');
                        // اعمل حاجة ثانية
                      },
                    ),
                    SizedBox(height: 2),
                    Divider(
                      color: cardColor,
                      indent: 30,
                      endIndent: 30,
                      height: 0,
                    ),
                    SizedBox(height: 2),
                    ListTile(
                      leading: Image.asset(
                        'assets/image/Component 45.png',
                        height: 35,
                        width: 35,
                      ),
                      title: Text(
                        'Delivery Address'.tr(),
                        style: TextStyle(color: drwColor),
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, '/deliveryaddresses');
                        // اعمل حاجة ثانية
                      },
                    ),
                    SizedBox(height: 2),
                    Divider(
                      color: cardColor,
                      indent: 30,
                      endIndent: 30,
                      height: 0,
                    ),
                    SizedBox(height: 2),
                    ListTile(
                      leading: Image.asset(
                        'assets/image/Component 46.png',
                        height: 35,
                        width: 35,
                      ),
                      title: Text(
                        'Payment Methods'.tr(),
                        style: TextStyle(color: drwColor),
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, '/paymentscreen');
                        // اعمل حاجة ثانية
                      },
                    ),
                    SizedBox(height: 2),
                    Divider(
                      color: cardColor,
                      indent: 30,
                      endIndent: 30,
                      height: 0,
                    ),
                    SizedBox(height: 2),
                    ListTile(
                      leading: Image.asset(
                        'assets/image/Component 47.png',
                        height: 35,
                        width: 35,
                      ),
                      title: Text(
                        'Contact Us'.tr(),
                        style: TextStyle(color: drwColor),
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, '/countentus');
                      },
                    ),
                    SizedBox(height: 2),
                    Divider(
                      color: cardColor,
                      indent: 30,
                      endIndent: 30,
                      height: 0,
                    ),
                    SizedBox(height: 2),
                    ListTile(
                      leading: Image.asset(
                        'assets/image/Component 48.png',
                        height: 35,
                        width: 35,
                      ),
                      title: Text(
                        'Help & FAQs'.tr(),
                        style: TextStyle(color: drwColor),
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, '/faqscreen');
                        // اعمل حاجة ثانية
                      },
                    ),
                    SizedBox(height: 2),
                    Divider(
                      color: cardColor,
                      indent: 30,
                      endIndent: 30,
                      height: 0,
                    ),
                    SizedBox(height: 2),
                    ListTile(
                      leading: Image.asset(
                        'assets/image/Component 49.png',
                        height: 35,
                        width: 35,
                      ),
                      title: Text(
                        'Settings'.tr(),
                        style: TextStyle(color: drwColor),
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, '/settingscreen');
                        // اعمل حاجة ثانية
                      },
                    ),
                    // Spacer(),
                    SizedBox(height: 2),
                    Divider(
                      color: cardColor,
                      indent: 30,
                      endIndent: 30,
                      height: 0,
                    ),
                    SizedBox(height: 2),
                    Spacer(),

                    ListTile(
                      leading: Image.asset(
                        'assets/image/Component 50.png',
                        height: 35,
                        width: 35,
                      ),
                      title: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                          showModalBottomSeet(context);
                        },
                        child: Text(
                          'Log Out'.tr(),
                          style: TextStyle(color: drwColor),
                        ),
                      ),
                    ),
                    SizedBox(height: 55),
                  ],
                ),
              ),
            ),
      ),
    );
  }

  Future<dynamic> showModalBottomSeet(BuildContext context) {
    return showModalBottomSheet(
      isDismissible: false,
      enableDrag: false,

      elevation: 10,
      context: context,
      builder: (context) {
        return Container(
          height: 200,
          child: Padding(
            padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    'Are you sure you \nwant to log out?'.tr(),
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: CustomButtonsOrder(
                        text: "Cancel".tr(),
                        backgroundcolor: forthColore,
                        color: seconderyColor,
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/homescreen',
                            (route) => false,
                          );
                        },
                        size: 15,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomButtonsOrder(
                        isSelected: true,
                        text: "Yes, logout".tr(),
                        backgroundcolor: seconderyColor,
                        color: forthColore,
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/welcomescreen',
                            (route) => false,
                          );
                        },
                        size: 15,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}
