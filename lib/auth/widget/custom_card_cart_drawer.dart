import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/constance.dart';
import 'package:food_delivery/constance.dart' as widget;

class CustomCardCartDrawer extends StatelessWidget {
  const CustomCardCartDrawer({
    Key? key,
    this.quantityWidget,
    this.height,
    this.width = double.infinity,
    required this.image,
    required this.title1,
    required this.title2,
    required this.date,
    required this.items,
    this.icon,
    this.subtitle = '',
    this.onPressed,
    this.buttonText1 = '',
    this.buttonText2 = '',
    this.isSelected = false,
    this.iconButton,
    this.images,
    this.cardColor,
    this.onPressed2,
  }) : super(key: key);
  final Widget? quantityWidget;
  final double? height;
  final double width;
  final ImageProvider image;
  final String title1;
  final String title2;
  final String date;
  final String items;
  final IconData? icon;
  final String subtitle;
  final VoidCallback? onPressed;
  final VoidCallback? onPressed2;
  final String buttonText1;
  final String buttonText2;
  final bool isSelected;
  final IconButton? iconButton;
  final ImageProvider? images;
  final Color? cardColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      width: double.infinity,
      // height: height,
      // width: width,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: widget.cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image(
              alignment: Alignment.centerLeft,
              image: image,
              height: 100,
              width: 70,
              // fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 6),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  /// Title + Price
                  if (iconButton != null) iconButton!,

                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // if (widget.iconButton != null) widget.iconButton!,
                        // SizedBox(width: 40),
                        Expanded(
                          child: Text(
                            title1,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: thiredColor,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          title2,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: seconderyColor,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 7),

                  /// Date + Items
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            date,
                            style: TextStyle(
                              fontSize: 13,
                              color: thiredColor.withOpacity(.7),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            items,
                            style: TextStyle(fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(
                        icon,
                        color: seconderyColor.withOpacity(0.7),
                        size: 15,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        subtitle.tr(),
                        style: TextStyle(
                          fontSize: 16,
                          color: seconderyColor.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(width: 15),

                  /// Buttons
                  /// Buttons Row
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (buttonText1.isNotEmpty)
                          Expanded(
                            // بدل Expanded استخدم Flexible
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isSelected
                                    ? seconderyColor
                                    : forthColore, // تغيير اللون بناءً على الحالة
                              ),
                              onPressed: onPressed,
                              child: Text(
                                style: TextStyle(
                                  color: isSelected
                                      ? forthColore
                                      : seconderyColor, // تغيير لون النص بناءً على الحالة
                                ),
                                buttonText1,
                                // maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        const SizedBox(width: 12),
                        if (buttonText2.isNotEmpty)
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isSelected
                                    ? forthColore
                                    : seconderyColor, // تغيير اللون بناءً على الحالة
                              ),
                              // ... باقي كود الستايل الخاص بك
                              onPressed: onPressed2,
                              child: Text(
                                buttonText2,
                                style: TextStyle(
                                  color: isSelected
                                      ? seconderyColor
                                      : forthColore, // تغيير لون النص بناءً على الحالة
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        // جزء العداد
                        SizedBox(width: 19),
                        Image.asset(
                          'assets/image/Write icon.png',
                          height: 20,
                          width: 20,
                        ),
                        if (quantityWidget != null)
                          SizedBox(child: quantityWidget!),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
