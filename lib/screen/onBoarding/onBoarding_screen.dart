import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_card.dart';

import 'package:food_delivery/widget/custom_onboarding_buttons.dart';
import 'package:food_delivery/core/constance.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import 'package:food_delivery/constance.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();
  int currentPage = 0;
  final List<Map<String, String>> data = [
    {
      "image": "assets/image/1 On Boarding.png",
      "title": "Order for Food".tr(),
      "description": "Discover delicious food delivered to your doorstep".tr(),
      "icon": "assets/image/Trans.png",
    },
    {
      "image": "assets/image/2 On Boarding.png",
      "title": "Easy Ordering".tr(),
      "description": "Order your favorite meals with just a few taps".tr(),
      "icon": "assets/image/Card icon.png",
    },
    {
      "image": "assets/image/3 On Boarding.png",
      "title": "Fast Delivery".tr(),
      "description": "Get your food delivered quickly and safely".tr(),
      "icon": "assets/image/Deliver Boy Icon.png",
    },
  ];

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primeryColor,
      body: PageView.builder(
        controller: pageController,
        itemCount: data.length,

        onPageChanged: (index) {
          setState(() {
            currentPage = index;
          });
        },
        itemBuilder: (context, index) {
          return buildPage(data[index], index);
        },
      ),
    );
  }

  Widget buildPage(Map<String, String> item, int index) {
    return Stack(
      children: [
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Image.asset(
              item['image']!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),

        Positioned(
          top: 40,
          right: 20,
          child: currentPage != data.length - 1
              ? GestureDetector(
                  onTap: () {
                    pageController.animateToPage(
                      data.length - 1,
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Skip".tr(),
                        style: const TextStyle(
                          color: seconderyColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Icon(
                        Icons.arrow_forward,
                        color: seconderyColor,
                        size: 18,
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),

        CustomCard(
          title: item['title'.tr()]!,
          description: item['description'.tr()]!,
          imagePath: item['icon']!,
        ),

        const SizedBox(height: 28),

        SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 120),
            child: Align(
              alignment: AlignmentGeometry.bottomCenter,
              child: SmoothPageIndicator(
                controller: pageController,
                count: data.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: seconderyColor,
                  dotColor: Colors.grey.shade300,
                  dotHeight: 8,
                  dotWidth: 8,
                  spacing: 10,
                ),
                onDotClicked: (index) {
                  pageController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 5),

        Positioned(
          bottom: 50,
          left: 60,
          right: 40,
          child: Center(
            child: CustomOnboardingButtons(
              text: currentPage == data.length - 1
                  ? "Get Started".tr()
                  : "Next".tr(),
              onPressed: () async {
                try {
                  SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  await prefs.setBool('seenOnboarding', true);

                  if (currentPage == data.length - 1) {
                    Navigator.pushReplacementNamed(context, '/welcome');
                  } else {
                    pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.ease,
                    );
                  }
                } on Exception catch (e) {
                  print("Error in Onboarding button: $e");
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
