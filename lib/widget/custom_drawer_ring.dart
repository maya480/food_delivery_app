import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/screen/home/favourites_screen.dart';
import 'package:food_delivery/services/favourite_storage.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';

class CustomDrawerRing extends StatelessWidget {
  const CustomDrawerRing({super.key});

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
              ? const BorderRadius.only(
                  topRight: Radius.circular(60),
                  bottomRight: Radius.circular(60),
                )
              : const BorderRadius.only(
                  topLeft: Radius.circular(60),
                  bottomLeft: Radius.circular(60),
                ),
        ),

        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.notifications, color: cardColor, size: 30),
                  const SizedBox(width: 10),
                  CustomText(
                    color: cardColor,
                    text: 'Notifications'.tr(),
                    fontsize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Divider(color: cardColor, indent: 20, endIndent: 20, height: 0),
            const SizedBox(height: 10),
            ListTile(
              leading: Image.asset(
                'assets/image/Component 39.png',
                height: 80,
                width: 80,
              ),

              title: Text(
                'We have added\n a product you\n might like'.tr(),
                style: const TextStyle(color: cardColor, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            const SizedBox(height: 10),
            const Divider(color: cardColor, indent: 40, endIndent: 40, height: 0),
            // SizedBox(height: 20),
            ListTile(
              leading: Image.asset(
                'assets/image/Component 40.png',
                height: 80,
                width: 80,
              ),
              title: Text(
                'One of your\n favorite is on\n promotion.'.tr(),
                style: const TextStyle(color: cardColor, fontWeight: FontWeight.w500),
              ),
              onTap: ()async {

                final favouriteStorage = FavouriteStorage();
                await favouriteStorage.getFavourites();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FavouritesScreen()),
                );
              },
            ),
            const SizedBox(height: 10),
            const Divider(color: cardColor, indent: 20, endIndent: 20, height: 0),
            // SizedBox(height: 20),
            ListTile(
              leading: Image.asset(
                'assets/image/Component 41.png',
                height: 80,
                width: 80,
              ),
              title: Text(
                'Your order has\n been delivered'.tr(),
                style: const TextStyle(color: cardColor, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 10),
            const Divider(color: cardColor, indent: 20, endIndent: 20, height: 0),
            // SizedBox(height: 20),
            ListTile(
              leading: Image.asset(
                'assets/image/Component 42.png',
                height: 80,
                width: 80,
              ),
              title: Text(
                'The delivery is\n on his way'.tr(),
                style: const TextStyle(color: cardColor, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
