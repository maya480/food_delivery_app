import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_buttons_order.dart';
import 'package:food_delivery/widget/custom_text.dart';
import 'package:food_delivery/core/constance.dart';

class LeaveReview extends StatefulWidget {
  const LeaveReview({
    super.key,
    required this.itemName,
    required this.itemImage,
  });
  final String itemName;
  final String itemImage;

  @override
  State<LeaveReview> createState() => _LeaveReviewState();
}

class _LeaveReviewState extends State<LeaveReview> {
  double rating = 0.0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: AppBar(
          backgroundColor: primeryColor,
          leadingWidth: 40,
          centerTitle: true,
          leading: IconButton(
            padding: const EdgeInsets.only(left: 25, top: 15, right: 30),
            onPressed: () {
              Navigator.pushNamed(context, '/myordercompletedscreen');
            },
            icon: const Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: seconderyColor,
            ),
          ),

          title: Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              // textAlign: TextAlign.center,
              'Leave a Review'.tr(),
              style: TextStyle(
                color: cardColor,
                fontWeight: FontWeight.w700,
                fontFamily: fonts,
                fontSize: 24,
              ),
            ),
          ),
          automaticallyImplyLeading: false,
        ),
      ),

      backgroundColor: primeryColor,
      body: SafeArea(
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: Container(
            width: double.infinity,
            // height:
            //     MediaQuery.of(context).size.height -
            //     AppBar().preferredSize.height,
            decoration: const BoxDecoration(color: cardColor),
            child: Material(
              color: cardColor,
              child: Stack(
                children: [
                  Center(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 20),
                            Image(
                              height: 130,
                              width: 130,
                              image: AssetImage(widget.itemImage),
                              alignment: Alignment.center,
                            ),
                            const SizedBox(height: 18),
                            CustomText(
                              alignment: Alignment.center,
                              text: widget.itemName.tr(),
                              fontsize: 25,
                              fontWeight: FontWeight.w700,
                              color: thiredColor,
                            ),
                            const SizedBox(height: 30),
                            CustomText(
                              alignment: Alignment.center,
                              text:
                                  "We'd love to know what you \n        think of your dish!"
                                      .tr(),
                              fontsize: 18,
                              fontWeight: FontWeight.w100,
                              color: thiredColor,
                            ),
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
                                  size: 25,
                                );
                              },
                              onRatingUpdate: (newRating) {
                                setState(() {
                                  rating = newRating; // المستخدم اختار التقييم
                                });
                              },
                            ),
                            const SizedBox(height: 10),
                            CustomText(
                              alignment: Alignment.center,
                              text: 'Leave us your comment!'.tr(),
                              fontsize: 18,
                              fontWeight: FontWeight.w100,
                              color: thiredColor,
                            ),
                            const SizedBox(height: 20),
                            TextField(
                              decoration: InputDecoration(
                                hintText: 'Write your review here'.tr(),
                                hintStyle: TextStyle(
                                  color: thiredColor.withOpacity(0.5),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w100,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: drwColor,
                              ),
                              maxLines: 2,
                            ),
                            const SizedBox(height: 10),
                            Row(
                              // mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: CustomButtonsOrder(
                                    backgroundcolor: forthColore,
                                    text: 'Cancel'.tr(),
                                    onPressed: () {
                                      Navigator.pushNamed(
                                        context,
                                        '/homescreen',
                                      );
                                    },
                                    color: seconderyColor,
                                    size: 15,
                                  ),
                                ),
                                const SizedBox(width: 25),
                                Flexible(
                                  child: CustomButtonsOrder(
                                    backgroundcolor: seconderyColor,
                                    text: 'Submit'.tr(),
                                    onPressed: () {},
                                    color: forthColore,
                                    size: 15,
                                    isSelected: true,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 70),
                          ],
                        ),
                      ),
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
          ),
        ),
      ),
    );
  }
}
