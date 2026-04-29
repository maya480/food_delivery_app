// import 'package:easy_localization/easy_localization.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:food_delivery/auth/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';
// import 'package:food_delivery/core/animated_cancel_icon.dart';
import 'package:lottie/lottie.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushNamed(context, '/homescreen');
    });
  }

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

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Lottie.asset(
                  alignment: Alignment.center,
                  'assets/animation/Food loading.json',
                  width: 400,
                  height: 400,
                  fit: BoxFit.cover,
                ),

                // Spacer(),
                const SizedBox(height: 5),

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
                  padding: const EdgeInsets.only(left: 40, right: 40, bottom: 40),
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
                const Spacer(flex: 1),

                // const Spacer(flex: 1),

                // نص الدعم في الأسفل
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 80,
                    left: 40,
                    right: 40,
                  ),
                  child: Text(
                    'If you have any question reach directly to our\ncustomer support'
                        .tr(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: thiredColor,
                    ),
                  ),
                ),
              ],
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
