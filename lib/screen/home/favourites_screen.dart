import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/core/constance.dart';
// import 'package:food_delivery/model/favourite_data.dart';
import 'package:food_delivery/services/favourite_storage.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
// import 'package:shared_preferences/shared_preferences.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  void loadFavourites() {
    // Trigger rebuild by calling setState
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      appbarTitle: 'Favourites'.tr(),

      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: FutureBuilder(
          future: FavouriteStorage().getFavourites(),
          builder: (context, snapshot) {
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Text(
                  'No favourites yet!'.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: seconderyColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }
            final favourites = snapshot.data!;
            return ListView.builder(
              itemCount: favourites.length,
              itemBuilder: (context, index) {
                final fav = favourites[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: fav.image.isNotEmpty
                        ? Image.asset(fav.image, width: 100, height: 100)
                        : null,
                    // title: Text(),
                    title: Text(
                      'Price: ${fav.name}'.tr(),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: IconButton(
                      color: seconderyColor,
                      icon: const Icon(Icons.delete),
                      onPressed: () async {
                        await FavouriteStorage().removeFavourite(
                          fav.id.toString(),
                        );
                        setState(() {});
                        loadFavourites();
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
