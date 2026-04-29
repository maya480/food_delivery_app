// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:food_delivery/core/constance.dart';
// import 'package:food_delivery/constance.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
       this.alignment=Alignment.bottomCenter,
    // required this.pageController,
    // required this.currentIndex,
    // required this.pageCount,
  });

  final String title;
  final String description;
  final String imagePath;
  final Alignment alignment ;
  // final PageController pageController;
  // final int currentIndex;
  // final int pageCount;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.45,

        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),

        child: Column(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(child: Image.asset(imagePath, height: 40, width: 40)),

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color.fromRGBO(233, 83, 34, 1),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 20),
           
               
              ],
            ),
          ],
        ),
      ),
    );
  }
}
