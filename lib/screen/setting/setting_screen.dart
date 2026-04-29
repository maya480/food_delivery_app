import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/screen/setting/delete_accaount.dart';
import 'package:food_delivery/screen/setting/notifecation_setting.dart';
import 'package:food_delivery/screen/setting/password_setting.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/core/constance.dart';

class SettingScreen extends StatelessWidget {
  SettingScreen({super.key});

  final List<Widget> myPages = [
    const NotifecationSetting(),
    const PasswordSetting(),
    const DeleteAccaount(),
  ];
  List<String> title = [
    'Notification Setting'.tr(),
    'Password Setting'.tr(),
    'Delete Account'.tr(),
  ];
  List<ImageProvider> image = [
    const AssetImage('assets/image/Notification Icon.png'),
    const AssetImage('assets/image/Key Icon.png'),
    const AssetImage('assets/image/User Icon.png'),
  ];
  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      appbarTitle: 'Settings'.tr(),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: title.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => myPages[index],
                            ),
                          );
                        },
                        child: ListTile(
                          leading: Image(image: image[index]),
                          title: Text(title[index]),
                          trailing: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: seconderyColor,
                          ),
                        ),
                      ),
                      if (index < title.length + 1)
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
          ],
        ),
      ),
    );
  }
}
