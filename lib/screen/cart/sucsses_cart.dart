import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/screen/cart/track.dart';
import 'package:food_delivery/core/constance.dart';
import 'package:lottie/lottie.dart';

class SucssesCart extends StatefulWidget {
  const SucssesCart({super.key});

  @override
  State<SucssesCart> createState() => _SucssesCartState();
}

class _SucssesCartState extends State<SucssesCart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primeryColor,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // زر الرجوع في الأعلى
            Positioned(
              top: 20,
              left: 20,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: seconderyColor),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Lottie.asset(
                        alignment: Alignment.center,
                        'assets/animation/Food loading.json',
                        width: 300,
                        height: 300,
                        fit: BoxFit.cover,
                      ),

                      // Spacer(),
                      // const SizedBox(height: 5),

                      // العنوان
                      Text(
                        textAlign: TextAlign.center,
                        '¡Order Cancelled!'.tr(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: thiredColor,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // النص الفرعي
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 40,
                          right: 40,
                          bottom: 40,
                        ),
                        child: Text(
                          'Your order has been successfully\ncancelled'.tr(),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            color: thiredColor.withOpacity(0.9),
                            height: 1.4,
                          ),
                        ),
                      ),
                      // SizedBox(height: 4),
                      Text(
                        'Delivery by Thu, 29th, 4:00 PM'.tr(),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const Track()),
                          );
                        },
                        child: Text(
                          'Track Your Order'.tr(),
                          style: const TextStyle(fontSize: 17, color: seconderyColor),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 60),

                  // const Spacer(flex: 1),

                  // نص الدعم في الأسفل
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: 120,
                      left: 40,
                      right: 40,
                    ),
                    child: Text(
                      'If you have any question reach directly to our\ncustomer support'
                          .tr(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: thiredColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: Image.asset(
                'assets/image/Frame 56.png',
                // height: 500,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
