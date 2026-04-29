// import 'package:easy_localization/easy_localization.dart';
// import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:food_delivery/auth/widget/custom_buttons.dart';
import 'package:food_delivery/widget/custom_buttons_order.dart';
import 'package:food_delivery/core/constance.dart';
// import 'package:food_delivery/constance.dart';

class CardImage extends StatelessWidget {
  const CardImage({super.key, required this.image, this.height = 120, this.width = 80});

  final ImageProvider image;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        image: DecorationImage(image: image, fit: BoxFit.fitHeight),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}

class CardContent extends StatefulWidget {
  const CardContent({super.key, 
    required this.title1,
    required this.title2,
    required this.date,
    required this.items,
    // this.icon,
    this.subtitle = '',
    this.buttonText1 = '',
    this.buttonText2 = '',
    this.onPressed,
    this.onPressed2,
    this.isSelected = false,
    this.quantityWidget,
    this.isColor = false,
    required this.showIcon,
    required this.isCard,
    this.CardImage,
    this.onpressed,
    this.onQuantityChanged,
    // required this.cardImage,
  });
  final Widget? CardImage;
  final String title1;
  final String title2;
  final String date;
  final String items;
  // final IconData? icon;
  final String subtitle;
  final String buttonText1;
  final String buttonText2;
  final VoidCallback? onPressed;
  final bool isCard;
  final VoidCallback? onPressed2;
  final bool isSelected;
  final Widget? quantityWidget;
  final bool isColor;
  final bool showIcon;
  final VoidCallback? onpressed;
  final VoidCallback? onQuantityChanged;

  @override
  State<CardContent> createState() => _CardContentState();
}

class _CardContentState extends State<CardContent> {
  // final Widget cardImage;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: widget.CardImage,
          ),

          const SizedBox(width: 14),

          /// TEXT CONTENT
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 9),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: widget.showIcon
                        ? IconButton(
                            icon: const Icon(
                              Icons.delete,
                              size: 20,
                              color: seconderyColor,
                            ),
                            onPressed: widget.onpressed,
                            //    () async {
                            //     await CartStorage().removeFromCart(0);
                            //     setState(() {});
                            //     await loadcart();
                            //   },
                          )
                        : const SizedBox.shrink(),
                  ),
                ),

                const SizedBox(width: 10),

                /// TITLE + DATE
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title1,
                        // overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: fonts,
                          fontSize: 15,
                          color: thiredColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(width: 70),
                    Expanded(
                      child: Text(
                        widget.title2,
                        // overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          color: seconderyColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                /// SUBTITLE + QUANTITY
                Row(
                  children: [
                    Text(
                      widget.date,
                      style: const TextStyle(color: thiredColor, fontSize: 12),
                    ),
                    const SizedBox(width: 45),
                    Text(
                      widget.items,
                      style: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: CustomButtonsOrder(
                        backgroundcolor: forthColore,
                        text: widget.buttonText1,
                        size: 14,
                        onPressed: () {},
                      ),
                    ),
                    const SizedBox(width: 30),
                    if (widget.quantityWidget != null) widget.quantityWidget!,
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomCartDrawer extends StatelessWidget {
  const CustomCartDrawer({
    super.key,
    this.height,
    this.quantityWidget,
    required this.image,
    required this.title1,
    required this.title2,
    required this.date,

    this.icon,
    this.subtitle = '',
    this.buttonText1 = '',
    this.buttonText2 = '',
    this.onPressed,
    this.onPressed2,
    this.isSelected = false,
    this.cardColor,
    this.isColor = false,
    required this.showIcon,
  });

  final double? height;
  final Widget? quantityWidget;
  final ImageProvider image;
  final String title1;
  final String title2;
  final String date;

  final IconData? icon;
  final String subtitle;
  final String buttonText1;
  final String buttonText2;
  final VoidCallback? onPressed;
  final VoidCallback? onPressed2;
  final bool isSelected;
  final Color? cardColor;
  final bool isColor;
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CardImage(image: image, height: 90, width: 90),
          ),

          const SizedBox(width: 10),

          /// TEXT CONTENT
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TITLE + DATE
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 17,
                          color: cardColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(width: 6),

                    Text(
                      date,
                      style: TextStyle(color: cardColor, fontSize: 14),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                /// SUBTITLE + QUANTITY
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          color: cardColor,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(Icons.remove, size: 20, color: cardColor),
                    const SizedBox(width: 6),
                    Text(
                      "${quantityWidget ?? 0}",
                      style: TextStyle(color: cardColor, fontSize: 14),
                    ),
                    const SizedBox(width: 6),
                    Icon(Icons.add, size: 20, color: cardColor),

                    // if (quantityWidget != null) quantityWidget!,
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
