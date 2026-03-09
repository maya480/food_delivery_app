// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:food_delivery/auth/auth/search/search_screen.dart';

import 'package:food_delivery/auth/model/products_model.dart';
import 'package:food_delivery/auth/widget/category_buttons_filter.dart';
import 'package:food_delivery/auth/widget/custom_main_scaffold.dart';
import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/constance.dart';

class DetailFilter extends StatefulWidget {
  const DetailFilter({
    Key? key,
    required this.selectedImageIndex,
    required this.initialPrice,
    this.initialCategory,
  }) : super(key: key);

  final int selectedImageIndex; // الصورة المختارة
  final double initialPrice;
  final int? initialCategory;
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
  double rating = 0.0;
  List<int> prices = [0, 25, 50, 100];
  late int selectedImageIndex;
  late double price;
  List<String> selectedCategoryIndex = [];

  @override
  void initState() {
    super.initState();
    selectedImageIndex = widget.selectedImageIndex;
    price = widget.initialPrice;
    selectedCategoryIndex = widget.initialCategory != null
        ? [catigories[widget.initialCategory!]]
        : [];
  }

  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SearchScreen()),
        );
      },
      paddings: EdgeInsets.only(right: 20, top: 25),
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
              CustomText(
                text: 'Categories'.tr(),
                fontWeight: FontWeight.w500,
                color: thiredColor,
                fontsize: 20,
                fontFamily: fonts,
              ),
              SizedBox(height: 25),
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
                          SizedBox(height: 6),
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
              SizedBox(height: 3),
              Divider(
                thickness: 1,
                color: forthColore,
                endIndent: 8,
                indent: 8,
              ),
              SizedBox(height: 3),
              CustomText(
                text: 'Sort by'.tr(),
                fontWeight: FontWeight.bold,
                color: thiredColor,
                fontsize: 20,
                fontFamily: fonts,
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  CustomText(
                    text: 'Top Rated'.tr(),
                    fontWeight: FontWeight.w200,
                    color: thiredColor,
                    fontsize: 16,
                    fontFamily: fonts,
                  ),
                  SizedBox(width: 5),
                  RatingBar.builder(
                    allowHalfRating: true,

                    glow: false,
                    itemSize: 25,
                    glowColor: seconderyColor,
                    initialRating: 4,
                    unratedColor: seconderyColor.withOpacity(0.5),
                    itemBuilder: (BuildContext context, int index) {
                      return Icon(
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
              SizedBox(height: 3),
              Divider(
                thickness: 1,
                color: forthColore,
                endIndent: 8,
                indent: 8,
              ),
              SizedBox(height: 3),
              CustomText(
                text: 'Categories'.tr(),
                fontWeight: FontWeight.normal,
                color: thiredColor,
                fontsize: 14,
                fontFamily: fonts,
              ),
              SizedBox(height: 20),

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
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: spacing,
                      mainAxisSpacing: spacing,
                      childAspectRatio: buttonWidth / 35,
                    ),
                    itemCount: catigories.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedCategoryIndex.contains(
                        catigories,
                      );
                      // الـ categories هنا غير قابلة للضغط
                      return SizedBox(
                        width: 10,
                        child: CategoryButtonsFilter(
                          title: catigories[index],
                          isSelected: selectedCategoryIndex == index,
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                selectedCategoryIndex.remove(
                                  catigories,
                                ); // إلغاء الاختيار
                              } else {
                                selectedCategoryIndex.add(
                                  catigories[index],
                                ); // اختيار جديد
                              }
                            });
                          },
                        ),
                      );
                    },
                  );
                },
              ),
              SizedBox(height: 3),
              Divider(
                thickness: 1,
                color: forthColore,
                endIndent: 8,
                indent: 8,
              ),
              // SizedBox(height: 20),
              SizedBox(height: 5),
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
                      thumbShape: RoundSliderThumbShape(enabledThumbRadius: 12),
                    ),
                    child: Slider(
                      activeColor: seconderyColor,
                      min: prices.first.toDouble(),
                      max: prices.last.toDouble(),

                      value: price,
                      label: price.round().toString(),
                      onChanged: (value) {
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
                            child: Text('\$${p}'),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 80),

              // SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
