import 'package:flutter/material.dart';
import 'package:food_delivery/core/constance.dart';
import 'package:food_delivery/model/food_data.dart';
import 'package:food_delivery/model/snack_data.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';

class SnacksFood extends StatefulWidget {
  const SnacksFood({super.key});

  @override
  State<SnacksFood> createState() => _SnacksFoodState();
}

class _SnacksFoodState extends State<SnacksFood> {
  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      title: Row(
        // crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        // crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.only(top: 20, bottom: 20),
            child: Column(
              children: [
                Text(
                  '${snacks[0].name}   .',
                  style: const TextStyle(
                    color: thiredColor,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8.0),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: seconderyColor,
                    shape: BoxShape.rectangle,
                    // border: Border.all(color: primeryColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Text(
                        foods[0].rating,
                        style: const TextStyle(
                          // background: Paint()..color = seconderyColor,
                          color: cardColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          // backgroundColor: seconderyColor,
                        ),
                      ),
                      const Icon(Icons.star, color: primeryColor, size: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 40),
          Image.asset(
            filterQuality: FilterQuality.high,
            'assets/image/Favorites-Orange.png',
            height: 18,
            width: 18,
          ),
        ],
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('This is a SnackBar')),
              );
            },
            child: const Text('Show SnackBar'),
          ),
        ],
      ),
    );
  }
}
