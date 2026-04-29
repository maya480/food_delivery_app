// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:food_delivery/auth/auth/search/detail_filter.dart' as widget;
import 'package:food_delivery/screen/search/search_screen.dart';

import 'package:food_delivery/widget/category_buttons_filter.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';

class DetailFilter extends StatefulWidget {
  const DetailFilter({
    super.key,
    required this.selectedImageIndex,
    required this.initialPrice,
    this.initialCategory,
  });

  final int selectedImageIndex; // الصورة المختارة
  final double initialPrice;
  final int? initialCategory;
  @override
  @override
  State<DetailFilter> createState() => _DetailFilterState();
}

class _DetailFilterState extends State<DetailFilter> {
  List<String> image = [
    'assets/image/Frame26.png',
    'assets/image/Frame27.png',
    'assets/image/Frame28.png',
    'assets/image/Frame29.png',
    'assets/image/Frame30.png',
  ];
  List<String> categories = [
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
  double rating = 0.0;
  List<int> prices = [0, 25, 50, 100];
  late int selectedImageIndex;
  double ratings = 0;
  double price = 0.0;
  Map<int, double> ratingsPerCategory = {};
  Map<int, double> pricePerCategory = {};
  Map<int, List<String>> selectedCategoriesPerImage = {};
  Map<String, List<String>> selectedCategoryIndex = {};

  @override
  void initState() {
    super.initState();
    selectedImageIndex = widget.selectedImageIndex;
    price = widget.initialPrice;
    ratings = ratingsPerCategory[selectedImageIndex] ?? 0.0;
    price = pricePerCategory[selectedImageIndex] ?? widget.initialPrice;
    if (widget.initialCategory != null) {
      selectedCategoryIndex = {
        categories[widget.initialCategory!]: [
          categories[widget.initialCategory!],
        ],
      };
    }
  }

  void toggleCategorySelection(String category, String item) {
    setState(() {
      if (selectedCategoryIndex.containsKey(category)) {
        selectedCategoryIndex[category] = [];
      }
      if (selectedCategoryIndex[category]!.contains(item)) {
        selectedCategoryIndex[category]!.remove(item);
      } else {
        selectedCategoryIndex[category]!.add(item);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SearchScreen()),
        );
      },
      paddings: const EdgeInsets.only(right: 20, top: 25),
      appbarTitle: 'Filter'.tr(),
      child: Padding(
        padding: const EdgeInsets.only(
          top: 10,
          left: 20,
          right: 20,
          bottom: 10,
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
              const SizedBox(height: 25),
              // الصور مع Highlight متحرك
              Row(
                children: image.asMap().entries.map((entry) {
                  int index = entry.key;
                  String img = entry.value;
                  bool isSelected = selectedImageIndex == index;

                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedImageIndex = index; // يتحرك highlight
                        });
                      },
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              ClipOval(
                                child: Image.asset(
                                  img,

                                  height: 60,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              if (isSelected)
                                Positioned.fill(
                                  child: ClipOval(
                                    child: Container(
                                      color: seconderyColor.withOpacity(
                                        0.3,
                                      ), // overlay دائري
                                    ),
                                  ),
                                ),
                            ],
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
                    text: 'Sort by'.tr(),
                    fontWeight: FontWeight.bold,
                    color: thiredColor,
                    fontsize: 20,
                    fontFamily: fonts,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Top Rated'.tr(),
                    fontWeight: FontWeight.w200,
                    color: thiredColor,
                    fontsize: 16,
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
                    onRatingUpdate: (double ratings) {
                      setState(() {
                        rating = ratings; // المستخدم اختار التقييم
                        ratingsPerCategory[selectedImageIndex] = ratings;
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
              CustomText(
                text: 'Categories'.tr(),
                fontWeight: FontWeight.normal,
                color: thiredColor,
                fontsize: 14,
                fontFamily: fonts,
              ),
              const SizedBox(height: 20),

              // السعر قابل للتغيير عبر Slider

              // Categories قابلة للاختيار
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
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      String currentCategories = categories[index];
                      String currentCategoryKey =
                          categories[widget.initialCategory ?? 0];
                      bool isSelected =
                          selectedCategoryIndex[currentCategoryKey]?.contains(
                            currentCategories,
                          ) ??
                          false;
                      return SizedBox(
                        width: 10,
                        child: CategoryButtonsFilter(
                          title: categories[index],
                          isSelected: isSelected,
                          onTap: () {
                            setState(() {
                              selectedCategoryIndex.putIfAbsent(
                                currentCategoryKey,
                                () => [],
                              );
                              // if (selectedCategoryIndex[currentCategoryKey] ==
                              //     null) {
                              //   selectedCategoryIndex[currentCategoryKey] = [];
                              // }
                              if (isSelected) {
                                selectedCategoryIndex[currentCategoryKey]!
                                    .remove(currentCategories);
                              } else {
                                selectedCategoryIndex[currentCategoryKey]!.add(
                                  currentCategories,
                                );
                              }
                            });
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
              // SizedBox(height: 20),
              const SizedBox(height: 5),
              CustomText(
                alignment: Alignment.topLeft,
                color: seconderyColor,
                fontWeight: FontWeight.bold,
                fontsize: 17,
                fontFamily: fonts,
                text: "Price".tr(),
              ),

              Column(
                children: [
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      showValueIndicator: ShowValueIndicator.never,
                      overlayShape: SliderComponentShape.noOverlay,
                      trackHeight: 8,
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                    ),
                    child: Slider(
                      activeColor: seconderyColor,
                      min: prices.first.toDouble(),
                      max: prices.last.toDouble(),

                      value: price,
                      label: price.round().toString(),
                      onChanged: (value) {
                        pricePerCategory[selectedImageIndex] = value;
                        double closest = prices
                            .reduce(
                              (a, b) =>
                                  (value - a).abs() < (value - b).abs() ? a : b,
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
                            child: Text('$p'),
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 80),

              // SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
