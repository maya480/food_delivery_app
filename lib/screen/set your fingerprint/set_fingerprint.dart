import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';

class SetFingerprint extends StatelessWidget {
  const SetFingerprint({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: AppBar(
          backgroundColor: primeryColor,
          centerTitle: true,

          leading: Padding(
            padding: const EdgeInsets.only(left: 25, top: 25),
            child: IconButton(
              onPressed: () {
                Navigator.pushNamed(context, '/welcome');
              },
              icon: Icon(
                Icons.arrow_forward_ios,
                size: 18,

                fontWeight: FontWeight.w500,
                color: seconderyColor,
              ),
            ),
          ),
          title: Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              // textAlign: TextAlign.center,
              'Set Your Fingerprint '.tr(),
              style: TextStyle(
                color: cardColor,
                fontWeight: FontWeight.w700,
                fontFamily: fonts,
                fontSize: 22,
              ),
            ),
          ),
        ),
      ),
      backgroundColor: primeryColor,
      body: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
            child: Container(
              color: cardColor,
              margin: EdgeInsets.only(top: 0),
              child: SingleChildScrollView(
                padding: EdgeInsets.only(bottom: 200),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: CustomText(
                        alignment: Alignment.topCenter,
                        fontsize: 12,
                        fontFamily: fonts,
                        fontWeight: FontWeight.bold,
                        text:
                            'Place your finger on the sensor to set up fingerprint login'
                                .tr(),
                      ),
                    ),
                    SizedBox(height: 40),
                    Icon(Icons.fingerprint, size: 300, color: forthColore),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: seconderyColor,
                                padding: EdgeInsets.all(10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pushNamed(context, '/homescreen');
                              },
                              child: Text(
                                'Continue'.tr(),
                                style: TextStyle(
                                  fontSize: 15,
                                  color: forthColore,
                                  fontFamily: fonts,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 20),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: forthColore,
                                padding: EdgeInsets.all(10),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pushNamed(context, '/login');
                              },
                              child: Text(
                                'Skip'.tr(),
                                style: TextStyle(
                                  fontSize: 15,
                                  fontFamily: fonts,
                                  color: seconderyColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              'assets/image/Frame 56.png',
              width: double.infinity,
              fit: BoxFit.cover,
              // height: 200, // ممكن تغيري الارتفاع حسب التصميم
            ),
          ),
        ],
      ),
    );
  }
}
