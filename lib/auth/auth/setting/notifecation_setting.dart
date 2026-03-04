import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/auth/setting/setting_screen.dart';
import 'package:food_delivery/auth/widget/custom_main_scaffold.dart';
import 'package:food_delivery/constance.dart';

class NotifecationSetting extends StatefulWidget {
  const NotifecationSetting({super.key});

  @override
  State<NotifecationSetting> createState() => _NotifecationSettingState();
}

class _NotifecationSettingState extends State<NotifecationSetting> {
  // bool _isEnabled = false;
  bool generalNotification = true;
  bool sound = true;
  bool soundCall = true;
  bool vibrate = false;
  bool specialOffers = false;
  bool payments = false;
  bool promoDiscount = false;
  bool cashback = false;

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      onPressed: () {
        Navigator.pushNamed(context, '/settingscreen');
      },

      appbarTitle: 'Notification Setting'.tr(),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildNotifacationSwitch(
              title: 'General Notification'.tr(),
              value: generalNotification,
              onChanged: (bool value) {
                setState(() {
                  generalNotification = value;
                });
              },
            ),
            buildNotifacationSwitch(
              title: 'Sound'.tr(),
              value: sound,
              onChanged: (bool value) {
                setState(() {
                  sound = value;
                });
              },
            ),
            buildNotifacationSwitch(
              title: 'Sound Call'.tr(),
              value: soundCall,
              onChanged: (bool value) {
                setState(() {
                  soundCall = value;
                });
              },
            ),
            buildNotifacationSwitch(
              title: 'Vibrate'.tr(),
              value: vibrate,
              onChanged: (bool value) {
                setState(() {
                  vibrate = value;
                });
              },
            ),
            buildNotifacationSwitch(
              title: 'Special Offers'.tr(),
              value: specialOffers,
              onChanged: (bool value) {
                setState(() {
                  specialOffers = value;
                });
              },
            ),
            buildNotifacationSwitch(
              title: 'Payments'.tr(),
              value: payments,
              onChanged: (bool value) {
                setState(() {
                  payments = value;
                });
              },
            ),
            buildNotifacationSwitch(
              title: 'Promo And Discount'.tr(),
              value: promoDiscount,
              onChanged: (bool value) {
                setState(() {
                  promoDiscount = value;
                });
              },
            ),
            buildNotifacationSwitch(
              title: 'Cashback'.tr(),
              value: cashback,
              onChanged: (bool value) {
                setState(() {
                  cashback = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildNotifacationSwitch({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      title: Text(
        title,
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      ),
      value: value,
      onChanged: onChanged,
      activeColor: seconderyColor,
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
    );
  }
}
