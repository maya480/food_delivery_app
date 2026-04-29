import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/model/food_data.dart';
import 'package:food_delivery/model/food_model.dart';
import 'package:food_delivery/screen/menu/snacks_food.dart';
// import 'package:food_delivery/auth/model/products_model.dart';
import 'package:food_delivery/widget/custom_text.dart';
// import 'package:food_delivery/auth/model/food_data.dart';
// import 'package:food_delivery/auth/model/food_model.dart';
import 'package:food_delivery/core/constance.dart';
// import 'package:food_delivery/auth/widget/custom_main_scaffold.dart';

class MenuFood extends StatefulWidget {
  const MenuFood({
    super.key,
    this.selectedImageIndex,
    required this.categoryName,
  });

  final int? selectedImageIndex;
  final String categoryName;
  @override
  State<MenuFood> createState() => _MenuFoodState();
}

class _MenuFoodState extends State<MenuFood> {
  List<CategoryModel> images = [
    CategoryModel(
      price: '',
      images: 'assets/image/Frame26.png',
      rating: '',
      name: '',
      category: '',
      image: 'assets/image/Snacks1.png',
      title: '',
    ),
    CategoryModel(
      price: '',
      images: 'assets/image/Frame27.png',
      rating: '',
      name: '',
      category: '',
      image: 'assets/image/Snacks2.png',
      title: '',
    ),
    CategoryModel(
      price: '',
      images: 'assets/image/Frame28.png',
      rating: '',
      name: '',
      category: '',
      image: 'assets/image/Snacks3.png',
      title: '',
    ),
    CategoryModel(
      price: '',
      images: 'assets/image/Frame29.png',
      rating: '',
      name: '',
      category: '',
      image: 'assets/image/Snacks4.png',
      title: '',
    ),
    CategoryModel(
      price: '',
      images: 'assets/image/Frame30.png',
      rating: '',
      name: '',
      category: '',
      image: 'assets/image/Snacks5.png',
      title: '',
    ),
  ];
  List<String> categories = ["Snacks", "Meal", "Vegan", "Dessert", "Drinks"];
  int selectedIndex = 0;
  String selectedCategory = "Snacks";
  late int selectedImageIndex;

  List<CategoryModel> filteredFood = [];

  @override
  void initState() {
    super.initState();
    selectedCategory = globalCategory;
    selectedImageIndex = 0;
    selectedIndex = categories.indexOf(globalCategory);
    if (selectedIndex == -1) selectedIndex = 0;

    // selectedCategory = globalCategory[selectedIndex];
    applyFilter();
  }

  void applyFilter() {
    setState(() {
      filteredFood = foods
          .where(
            (food) =>
                food.title.toLowerCase() == selectedCategory.toLowerCase(),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(110),
        child: Padding(
          padding: const EdgeInsets.only(top: 15, left: 5, right: 5),
          child: AppBar(
            actions: const [SizedBox.shrink()],
            automaticallyImplyLeading: false,
            backgroundColor: primeryColor,
            flexibleSpace: Padding(
              padding: const EdgeInsets.only(top: 25, left: 15, right: 10),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 25,
                          width: 25,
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
                              hintText: 'Search',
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
                      const SizedBox(width: 50),
                      Image.asset(
                        'assets/image/Frame 74.png',
                        height: 30,
                        width: 30,
                      ),
                      const SizedBox(width: 3),
                      Image.asset(
                        'assets/image/noti.png',
                        height: 30,
                        width: 30,
                      ),
                      const SizedBox(width: 3),
                      Image.asset(
                        'assets/image/person.png',
                        height: 30,
                        width: 30,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      backgroundColor: primeryColor,
      body: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: Stack(
          children: [
            Container(
              height: 800,
              width: double.infinity,
              color: seconderyColor,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(right: 5, left: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // المنتجات الصغيرة الأفقية
                      SizedBox(
                        height: 130,
                        width: double.infinity,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: images.asMap().entries.map((entry) {
                            int index = entry.key;
                            // bool isSelected = selectedImageIndex == index;
                            bool isSelected = selectedIndex == index;
                            // var item = entry.value;
                            return Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  print('done tap');
                                  setState(() {
                                    selectedIndex = index;
                                    selectedCategory = categories[index];
                                    applyFilter();
                                  });
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(
                                  //     builder: (context) => HomeScreen(),
                                  //   ),
                                  // );
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  // height: 50,
                                  width: 70,
                                  margin: const EdgeInsets.only(top: 5),
                                  decoration: BoxDecoration(
                                    color: selectedIndex == index
                                        ? cardColor
                                        : Colors.transparent,
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(30),
                                      topRight: Radius.circular(30),
                                      // bottomLeft: Radius.circular(5),
                                    ),
                                  ),

                                  padding: const EdgeInsets.only(
                                    top: 8,
                                    bottom: 25,
                                    left: 8,
                                    right: 8,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ClipOval(
                                        child: Stack(
                                          children: [
                                            Image.asset(
                                              images[index].images,
                                              height: 60,
                                              fit: BoxFit.none,
                                            ),
                                            if (isSelected)
                                              Positioned.fill(
                                                child: ClipOval(
                                                  child: Container(
                                                    height: 60,
                                                    color: seconderyColor
                                                        .withOpacity(0.4),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),

                                      const SizedBox(height: 2),
                                      Text(
                                        maxLines: 1,
                                        categories[index].tr(),

                                        style: TextStyle(
                                          color: selectedIndex == index
                                              ? thiredColor
                                              : thiredColor,
                                          fontFamily: fonts,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 110),
              child: Container(
                height: double.infinity,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  color: cardColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 15, right: 30, left: 30),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CustomText(
                              fontsize: 12,
                              text: 'Sort By'.tr(),
                              color: thiredColor,
                            ),
                            const SizedBox(width: 5),
                            CustomText(
                              fontsize: 12,
                              text: 'Popular'.tr(),
                              color: seconderyColor,
                            ),
                            const SizedBox(width: 70),
                            Padding(
                              padding: const EdgeInsets.only(left: 100),
                              child: CircleAvatar(
                                radius: 12,
                                backgroundColor: seconderyColor,
                                child: IconButton(
                                  highlightColor: seconderyColor,
                                  padding: const EdgeInsets.only(bottom: 5, top: 5),
                                  onPressed: () {
                                    Navigator.pushNamed(context, '/search');
                                  },
                                  icon: const Icon(
                                    Icons.tune_rounded,
                                    size: 15,
                                    color: cardColor,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ListView.builder(
                          itemCount: filteredFood.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            // final foods = filteredFood[index];

                            return Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                       const SnacksFood(),
                                      ),
                                    );
                                  },
                                  child: Image.asset(
                                    filteredFood[index].image,
                                    height: 150,
                                    // width: 150,
                                  ),
                                ),
                                ListTile(
                                  title: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          filteredFood[index].name,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),

                                      const SizedBox(width: 5),

                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: seconderyColor,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              filteredFood[index].rating,
                                              style: const TextStyle(
                                                fontSize: 11,
                                                color: cardColor,
                                              ),
                                            ),
                                            const SizedBox(width: 2),
                                            const Icon(
                                              Icons.star,
                                              size: 12,
                                              color: Color.fromARGB(
                                                255,
                                                252,
                                                190,
                                                7,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  subtitle: Text(
                                    filteredFood[index].category,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  trailing: Text(
                                    '\$${filteredFood[index].price}',

                                    style: const TextStyle(
                                      color: seconderyColor,
                                      fontSize: 17,
                                    ),
                                  ),
                                  onTap: () {
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(
                                    //     builder: (context) =>
                                    //     HomeScreen(),
                                    //   ),
                                    // );
                                  },
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 50),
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
