// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

// import 'package:food_delivery/auth/widget/quantity_selector.dart';

// import 'package:food_delivery/auth/widget/custom_text.dart' show CustomText;
import 'package:food_delivery/core/constance.dart';

class CustomCardActive extends StatefulWidget {
  const CustomCardActive({
    super.key,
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
    this.onPressed2, this.onpressed2,
  });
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
    final VoidCallback? onpressed2;


  @override
  State<CustomCardActive> createState() => _CustomCardActiveState();
}

class _CustomCardActiveState extends State<CustomCardActive> {
  int quantity = 0;
  @override
  Widget build(BuildContext context) {
    return
    // Container(
    //   height: 170,
    //   width: double.infinity,
    //   // height: height,
    //   // width: width,
    //   margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    //   padding: EdgeInsets.all(12),
    //   decoration: BoxDecoration(
    //     color: widget.cardColor,
    //     borderRadius: BorderRadius.circular(20),
    //   ),
    // child:
    Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image(
              alignment: Alignment.centerLeft,
              image: widget.image,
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
                  if (widget.iconButton != null
                  ) widget.iconButton!,
                  

                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // if (widget.iconButton != null) widget.iconButton!,
                        // SizedBox(width: 40),
                        Expanded(
                          child: Text(
                            widget.title1,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: thiredColor,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          widget.title2,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: seconderyColor,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 3),

                  /// Date + Items
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.date,
                            style: TextStyle(
                              fontSize: 12,
                              color: thiredColor.withOpacity(.7),
                            ),
                          ),
                        ),
                        const SizedBox(width: 70),
                        Expanded(
                          child: Text(
                            textAlign: TextAlign.end,
                            widget.items,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(
                        widget.icon,
                        color: seconderyColor.withOpacity(0.7),
                        size: 15,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        widget.subtitle.tr(),
                        style: TextStyle(
                          fontSize: 14,
                          color: seconderyColor.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 5),

                  /// Buttons
                  /// Buttons Row
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (widget.buttonText1.isNotEmpty)
                          Expanded(
                            // بدل Expanded استخدم Flexible
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: widget.isSelected
                                    ? seconderyColor
                                    : forthColore, // تغيير اللون بناءً على الحالة
                              ),
                              onPressed: widget.onPressed,
                              child: Text(
                                style: TextStyle(
                                  color: widget.isSelected
                                      ? forthColore
                                      : seconderyColor, // تغيير لون النص بناءً على الحالة
                                ),
                                widget.buttonText1,
                                // maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        const SizedBox(width: 12),
                        if (widget.buttonText2.isNotEmpty)
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: widget.isSelected
                                    ? forthColore
                                    : seconderyColor, // تغيير اللون بناءً على الحالة
                              ),
                              // ... باقي كود الستايل الخاص بك
                              onPressed: widget.onPressed2,
                              child: Text(
                                widget.buttonText2,
                                style: TextStyle(
                                  color: widget.isSelected
                                      ? seconderyColor
                                      : forthColore, // تغيير لون النص بناءً على الحالة
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        // جزء العداد
                        // if (widget.quantityWidget != null)
                        //   Flexible(
                        //     fit: FlexFit.loose,
                        //     child: widget.quantityWidget!,
                        //   ),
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
