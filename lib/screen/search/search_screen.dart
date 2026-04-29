import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:food_delivery/screen/home/home_screen.dart';
// import 'package:food_delivery/auth/auth/search/categories1_screen.dart';
// import 'package:food_delivery/auth/model/products_model.dart';
import 'package:food_delivery/widget/category_buttons_filter.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/screen/search/detail_filter.dart';
import 'package:food_delivery/core/constance.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.initialPrice});

  final double? initialPrice;
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // final bool isSelectedcategories = false;
  final bool isSelected = true;
  List<String> image = [
    'assets/image/Frame26.png',
    'assets/image/Frame27.png',
    'assets/image/Frame28.png',
    'assets/image/Frame29.png',
    'assets/image/Frame30.png',
  ];
  List<String> catigories = [
    "Bruschetta".tr(),
    "Spring Rolls".tr(),
    "Crepes".tr(),
    "Wings".tr(),
    "Skewers".tr(),
    "Salmon".tr(),
    "Mexican".tr(),
    "Baked".tr(),
    "Appetizer".tr(),
  ];
  List<int> prices = [0, 25, 50, 100];
  double rating = 0.0;
  late double price = 0;
  int selectedIndex = -1;
  int? selectedImageIndex;

  @override
  void initState() {
    super.initState();

    price = widget.initialPrice ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: AppBar(
          leadingWidth: 50,
          backgroundColor: primeryColor,
          leading: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
              );
            },
            icon: const Padding(
              padding: EdgeInsets.only(left: 20, top: 30, right: 45),
              child: Icon(
                Icons.arrow_back_ios,
                color: seconderyColor,
                size: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          // IconButton(
          //   padding: EdgeInsets.only(left: 45, top: 30, right: 40),
          //   onPressed: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(builder: (_) => HomeScreen()),
          //     );
          //   },
          //   icon: Icon(
          //     Icons.arrow_back_ios_new_rounded,
          //     size: 16,
          //     color: seconderyColor,
          //     fontWeight: FontWeight.w500,
          //   ),
          // ),
          title: Row(
            spacing: 25,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 45, top: 28, left: 45),
                child: Center(
                  child: Text(
                    // textAlign: TextAlign.center,
                    // textAlign: TextAlign.center,
                    'Filter'.tr(),
                    style: TextStyle(
                      color: cardColor,
                      fontWeight: FontWeight.w700,
                      fontFamily: fonts,
                      fontSize: 24,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Padding(
                padding: const EdgeInsets.only(top: 28),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/image/Frame 74.png',
                      height: 25,
                      width: 25,
                    ),
                    const SizedBox(width: 7),
                    Image.asset(
                      'assets/image/Component 44.png',
                      height: 25,
                      width: 25,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: CustomMainScaffold(
        appBar: false,

        child: Padding(
          padding: const EdgeInsets.only(
            top: 10,
            left: 20,
            right: 20,
            // bottom: 10,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Categories'.tr(),
                      fontWeight: FontWeight.w500,
                      color: thiredColor,
                      fontsize: 20,
                      fontFamily: fonts,
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: image.asMap().entries.map((entry) {
                    int index = entry.key;
                    String img = entry.value;
                    bool isSelected = selectedImageIndex == index;

                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedImageIndex = index;
                          });
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailFilter(
                                selectedImageIndex: index,
                                initialPrice: 50,
                              ),
                            ),
                          );
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: selectedImageIndex == index
                                      ? primeryColor
                                      : Colors.transparent,
                                  width: 3,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                children: [
                                  ClipOval(
                                    child: Stack(
                                      children: [
                                        Image.asset(
                                          img,
                                          height: 60,
                                          fit: BoxFit.contain,
                                        ),
                                        if (isSelected)
                                          Positioned.fill(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: seconderyColor
                                                    .withValues(alpha: 0.3),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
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
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 3),
                const Divider(
                  thickness: 1,
                  color: forthColore,
                  endIndent: 8,
                  indent: 8,
                ),
                const SizedBox(height: 3),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomText(
                        text: 'Sort by'.tr(),
                        fontWeight: FontWeight.bold,
                        color: thiredColor,
                        fontsize: 20,
                        fontFamily: fonts,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    CustomText(
                      text: 'Top Rated'.tr(),
                      fontWeight: FontWeight.w200,
                      color: thiredColor,
                      fontsize: 15,
                      fontFamily: fonts,
                    ),
                    const SizedBox(width: 5),
                    RatingBar.builder(
                      allowHalfRating: true,

                      glow: false,
                      itemSize: 25,
                      glowColor: seconderyColor,
                      initialRating: 4,
                      unratedColor: seconderyColor.withOpacity(0.5),
                      itemBuilder: (BuildContext context, int index) {
                        return const Icon(
                          Icons.star_rounded,
                          color: seconderyColor,
                          size: 8,
                        );
                      },
                      onRatingUpdate: (newRating) {
                        setState(() {
                          rating = newRating; // المستخدم اختار التقييم
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                const Divider(
                  thickness: 1,
                  color: forthColore,
                  endIndent: 8,
                  indent: 8,
                ),
                const SizedBox(height: 3),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Categories'.tr(),
                      fontWeight: FontWeight.normal,
                      color: thiredColor,
                      fontsize: 14,
                      fontFamily: fonts,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LayoutBuilder(
                  builder: (context, constraints) {
                    double spacing = 10; // المسافة بين الأزرار
                    int columns = 3; // عدد الأزرار في كل صف
                    double totalSpacing =
                        spacing * (columns - 1); // إجمالي المسافة بين الأزرار
                    double buttonWidth =
                        (constraints.maxWidth - totalSpacing) / columns;

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: spacing,
                        mainAxisSpacing: spacing,
                        childAspectRatio: buttonWidth / 35,
                      ),
                      itemCount: catigories.length,
                      itemBuilder: (context, index) {
                        // الـ categories هنا غير قابلة للضغط
                        return SizedBox(
                          width: 10,
                          child: CategoryButtonsFilter(
                            title: catigories[index],
                            isSelected: selectedIndex == index,
                            onTap: () {
                              // فارغ تماماً، غير فعال في HomePage
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 3),
                const Divider(
                  thickness: 1,
                  color: forthColore,
                  endIndent: 8,
                  indent: 8,
                ),
                // SizedBox(height: 3),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomText(
                      alignment: Alignment.topLeft,
                      color: seconderyColor,
                      fontWeight: FontWeight.bold,
                      fontsize: 17,
                      fontFamily: fonts,
                      text: "Price".tr(),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Column(
                  children: [
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        showValueIndicator: ShowValueIndicator.never,
                        overlayShape: SliderComponentShape.noOverlay,
                        trackHeight: 8,
                        thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 12,
                        ),
                      ),
                      child: Slider(
                        // autofocus: true,
                        // mouseCursor: SystemMouseCursors.click,
                        thumbColor: seconderyColor,
                        divisions: 3,
                        activeColor: seconderyColor,
                        min: prices.first.toDouble(),
                        max: prices.last.toDouble(),

                        value: price,
                        label: price.round().toString(),
                        onChanged: (value) {
                          double closest = prices
                              .reduce(
                                (a, b) => (value - a).abs() < (value - b).abs()
                                    ? a
                                    : b,
                              )
                              .toDouble();
                          setState(() {
                            price = closest;
                          });
                        },
                      ),
                    ),
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ...prices.map((p) {
                          return Expanded(
                            child: Container(
                              alignment: p == prices.first
                                  ? Alignment.centerLeft
                                  : p == prices.last
                                  ? Alignment.centerRight
                                  : Alignment.center,
                              child: Text('\$$p'),
                            ),
                          );
                        }),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
