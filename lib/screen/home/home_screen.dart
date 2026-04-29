// import 'package:easy_localization/easy_localization.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/model/favourite_data.dart';
import 'package:food_delivery/model/favourite_model.dart';
import 'package:food_delivery/screen/menu/menu_food.dart';
import 'package:food_delivery/screen/setting/notifecation_setting.dart';
import 'package:food_delivery/model/food_data.dart';
import 'package:food_delivery/model/products_model.dart';
import 'package:food_delivery/services/favourite_storage.dart';
import 'package:food_delivery/widget/custom_drawer_profile.dart';
import 'package:food_delivery/widget/custom_drawer_cart.dart';
import 'package:food_delivery/widget/custom_drawer_ring.dart';
import 'package:food_delivery/widget/custom_text.dart';
// import 'package:food_delivery/auth/widget/custom_textformfieled.dart';

import 'package:food_delivery/core/constance.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isFavorite = false;
  bool isStar = false;
  int selectedDrawer = 0;
  List<String> favourites = [];

  void loadFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    favourites = prefs.getStringList('favourites') ?? [];
  }

  List<ProductsModel> products = [
    ProductsModel(
      image: 'assets/image/Rectangle 133 (1).png',
      price: '103.3\$',
      imageBot: 'assets/image/Frame26.png',
    ),
    ProductsModel(
      image: 'assets/image/Rectangle 134.png',
      price: '13.7\$',
      imageBot: 'assets/image/Frame27.png',
    ),
    ProductsModel(
      image: 'assets/image/Rectangle 135.png',
      price: '50\$',
      imageBot: 'assets/image/Frame28.png',
    ),
    ProductsModel(
      image: 'assets/image/Rectangle 136.png',
      price: '103.3\$',
      imageBot: 'assets/image/Frame29.png',
    ),
    ProductsModel(image: '', price: '', imageBot: 'assets/image/Frame30.png'),
  ];
  List<productModel> product = [
    productModel(images: 'assets/image/Rectangle 137 (2).png', price: '4.05\$'),
    productModel(images: 'assets/image/Rectangle 128.png', price: '10.7\$'),
  ];
  final List<Widget> myPages = [const NotifecationSetting()];
  int selectedIndex = 0;
  void loadfavourit() async {
    List<Favourite> favourite = await FavouriteStorage().getFavourites();

    setState(() {
      for (var item in favourite) {
        if (item.isFavourite) {
          item.isFavourite = favourite.any((fav) => fav.id == item.id);
          // قم بإضافة العنصر إلى القائمة إذا كان مفضلًا
          // يمكنك استخدام قائمة منفصلة لتخزين العناصر المفضلة فقط
        }
      }
    });
    void initState() {
      super.initState();
      loadFavourites();
      loadfavourit();
    }
  }

  // final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      // key: scaffoldKey,
      drawer: Drawer(
        backgroundColor: Colors.transparent,
        child: Builder(
          builder: (context) {
            if (selectedDrawer == 1) {
              return const CustomDrawerCart();
            } else if (selectedDrawer == 2) {
              return const CustomDrawerRing();
            } else {
              return const CustomDrawerProfile();
            }
          },
        ),
      ),

      endDrawer: const Drawer(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(175), // نفس ارتفاع الكونتينر
        child: AppBar(
          centerTitle: true,
          actions: const [SizedBox.shrink()],
          automaticallyImplyLeading: false,
          backgroundColor: primeryColor,
          flexibleSpace: Padding(
            padding: const EdgeInsets.only(top: 25, left: 15, right: 10),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 30,
                        child: TextFormField(
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              padding: const EdgeInsets.only(bottom: 5, top: 5),
                              onPressed: () {
                                Navigator.pushNamed(context, '/search');
                              },
                              icon: const Icon(Icons.tune_rounded, size: 19),
                              color: seconderyColor,
                            ),
                            hintText: 'Search'.tr(),
                            hintStyle: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade500,
                            ),
                            filled: true,
                            fillColor: cardColor,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            selectedDrawer = 1;
                            // Scaffold.of(context).openDrawer();

                            if (context.locale.languageCode == 'en') {
                              _scaffoldKey.currentState?.openDrawer();
                            } else {
                              _scaffoldKey.currentState?.openEndDrawer();
                            }
                            // CustomDrawer();

                            _scaffoldKey.currentState?.openDrawer();
                          },
                          icon: const Icon(
                            Icons.shopping_cart_outlined,
                            color: seconderyColor,
                          ),
                        ),
                        Builder(
                          builder: (context) {
                            return IconButton(
                              onPressed: () {
                                selectedDrawer = 2;
                                // Scaffold.of(context).openDrawer();

                                if (context.locale.languageCode == 'en') {
                                  _scaffoldKey.currentState?.openDrawer();
                                } else {
                                  _scaffoldKey.currentState?.openEndDrawer();
                                }
                                // CustomDrawer();

                                _scaffoldKey.currentState?.openDrawer();
                              },
                              icon: const Icon(
                                Icons.notifications_none_rounded,
                                color: seconderyColor,
                              ),
                            );
                          },
                        ),

                        Builder(
                          builder: (context) {
                            return IconButton(
                              onPressed: () {
                                selectedDrawer = 3;
                                // Scaffold.of(context).openDrawer();

                                if (context.locale.languageCode == 'en') {
                                  _scaffoldKey.currentState?.openDrawer();
                                } else {
                                  _scaffoldKey.currentState?.openEndDrawer();
                                }
                                // CustomDrawer();

                                _scaffoldKey.currentState?.openDrawer();
                              },
                              icon: const Icon(
                                Icons.person_outline_sharp,
                                color: seconderyColor,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.only(left: 30, right: 30),
                  child: Container(
                    alignment: Alignment.center,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 30, right: 30),
                          child: Text(
                            textAlign: TextAlign.center,
                            'Good Morning'.tr(),
                            style: TextStyle(
                              color: cardColor,
                              fontWeight: FontWeight.w700,
                              fontFamily: fonts,
                              fontSize: 24,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Rise and shine! It's breakfast time".tr(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            color: seconderyColor,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // drawer: context.locale.languageCode == 'en' ? CustomDrawer() : null,
      // endDrawer: context.locale.languageCode == 'ar' ? CustomDrawer() : null,
      backgroundColor: primeryColor,
      body: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: Stack(
          children: [
            Container(
              height: 700,
              width: double.infinity,
              color: cardColor,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // المنتجات الصغيرة الأفقية
                        SizedBox(
                          height: 120,
                          width: double.infinity,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: products.asMap().entries.map((entry) {
                              int index = entry.key;
                              var item = entry.value;
                              return Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    globalCategory = index == 0
                                        ? "Snacks"
                                        : index == 1
                                        ? "Meal"
                                        : index == 2
                                        ? "Vegan"
                                        : index == 3
                                        ? "Dessert"
                                        : "Drinks";
                                    setState(() {
                                      // selectedIndex = index;
                                    });
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => MenuFood(
                                          categoryName: globalCategory,
                                        ),
                                      ),
                                    );
                                    ListView.builder(
                                      itemBuilder: (context, index) {
                                        return ListTile(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    myPages[index],
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    );
                                    // Navigator.pushNamed(context, '/');
                                  },
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        item.imageBot,

                                        height: 60,
                                        // width: 80,
                                        fit: BoxFit.contain,
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        index == 0
                                            ? "Snacks".tr()
                                            : index == 1
                                            ? "Meal".tr()
                                            : index == 2
                                            ? "Vegan".tr()
                                            : index == 3
                                            ? "Dessert".tr()
                                            : "Drinks".tr(),
                                        style: TextStyle(
                                          fontFamily: fonts,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              text: 'Best Seller'.tr(),
                              fontsize: 19,
                              fontWeight: FontWeight.w500,
                              color: thiredColor,
                            ),
                            InkWell(
                              onTap: () {},
                              child: Row(
                                children: [
                                  CustomText(
                                    text: 'View All'.tr(),
                                    fontsize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: seconderyColor,
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.arrow_forward_ios,
                                    color: seconderyColor,
                                    size: 14,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),

                        SizedBox(
                          height: 140,
                          child: ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount: 4,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: SizedBox(
                                  width: 110,
                                  child: Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: Image.asset(
                                          products[index].image,
                                          width: 110,
                                          height: 140,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 8,
                                        left: 8,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: seconderyColor,
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          child: Text(
                                            " ${products[index].price}",
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: cardColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),

                        Stack(
                          alignment: Alignment.centerLeft,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset(
                                'assets/image/Frame 71.png',
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 20, top: 15),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    color: cardColor,
                                    fontWeight: FontWeight.bold,
                                    text: 'Experience our\ndelicious new dish'
                                        .tr(),
                                  ),
                                  const SizedBox(height: 5),
                                  CustomText(
                                    color: cardColor,
                                    fontWeight: FontWeight.bold,
                                    fontsize: 28,
                                    text: '30% OFF'.tr(),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Recommend Section
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CustomText(
                              text: 'Recommend'.tr(),
                              fontsize: 20,
                              alignment: Alignment.bottomLeft,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),

                        SizedBox(
                          height: 160,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: product.length,
                            itemBuilder: (BuildContext context, int index) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: SizedBox(
                                  width: 150,
                                  child: Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: Image.asset(
                                          product[index].images,
                                          width: 170,
                                          height: 160,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Positioned(
                                        right: 10,
                                        bottom: 10,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CircleAvatar(
                                              radius: 15,
                                              backgroundColor: cardColor,
                                              child: IconButton(
                                                padding: const EdgeInsets.all(
                                                  4,
                                                ),
                                                onPressed: () {},
                                                icon: const Icon(
                                                  Icons.star_border_rounded,
                                                  size: 20,
                                                ),

                                                color: primeryColor,
                                              ),
                                            ),
                                            const SizedBox(width: 7),
                                            IconButton(
                                              icon: Icon(
                                                allItems[index].isFavourite
                                                    ? Icons.favorite
                                                    : Icons.favorite_border,
                                                color:
                                                    allItems[index].isFavourite
                                                    ? Colors.red
                                                    : Colors.grey,
                                              ),
                                              onPressed: () async {
                                                // loadfavourit();

                                                final item = allItems[index];

                                                if (!item.isFavourite) {
                                                  // إضافة للقائمة
                                                  await FavouriteStorage()
                                                      .addFavourite(item);
                                                  setState(() {
                                                    item.isFavourite = true;
                                                  });
                                                } else {
                                                  // إزالة من القائمة
                                                  await FavouriteStorage()
                                                      .removeFavourite(
                                                        item.id.toString(),
                                                      );
                                                  setState(() {
                                                    item.isFavourite =
                                                        false; // 🔹 تحديث الـ UI فورًا
                                                  });
                                                }
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 8,
                                        left: 8,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: seconderyColor,
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          child: Text(
                                            " ${product[index].price}",
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: cardColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 40), // مسافة للصورة السفلى
                      ],
                    ),
                  ),
                ),
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: IgnorePointer(
                child: Image.asset(
                  'assets/image/Frame 56.png',
                  width: double.infinity,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
