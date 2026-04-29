import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/core/constance.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 185,
      decoration: const BoxDecoration(color: primeryColor),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 25, left: 15, right: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  // flex: 5,
                  child: SizedBox(
                    height: 30,
                    child: TextFormField(
                      decoration: InputDecoration(
                        suffixIcon: const Icon(
                          Icons.swap_horizontal_circle_rounded,
                          color: seconderyColor,
                        ),
                        hintText: 'Search',
                        hintStyle: TextStyle(color: Colors.grey.shade500),
                        filled: true,
                        fillColor: cardColor,
                        // contentPadding: const EdgeInsets.symmetric(
                        //   horizontal: 10,
                        // ),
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
                      onPressed: () {},
                      icon: const Icon(
                        Icons.shopping_cart_outlined,
                        color: seconderyColor,
                      ),
                    ),
                    IconButton(
                      // style: ButtonStyle(
                      //   shadowColor: WidgetStateProperty.all(cardColor)),
                      onPressed: () {},
                      icon: const Icon(
                        Icons.notifications_none_rounded,
                        color: seconderyColor,
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.person_outline_sharp,
                        color: seconderyColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Container(
              alignment: Alignment.topLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                // mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Good Morning'.tr(),
                    style: TextStyle(
                      color: cardColor,
                      fontWeight: FontWeight.w700,
                      fontFamily: fonts,
                      fontSize: 24,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Rise and shine! It's breakfast time",
                    style: TextStyle(color: seconderyColor, fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
