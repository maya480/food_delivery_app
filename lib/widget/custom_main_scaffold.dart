// ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/core/constance.dart';

class CustomMainScaffold extends StatelessWidget {
  const CustomMainScaffold({
    super.key,
    required this.child,
    this.appbarTitle,
    this.title,
    this.onPressed,
    this.padding,
    this.appBar = true,
    this.paddings,
    this.childs,
    //  this.appBar
  });
  final Widget? childs;
  final EdgeInsets? paddings;
  final Widget child;
  final String? appbarTitle;
  final Widget? title;
  final VoidCallback? onPressed;
  final EdgeInsets? padding;
  final bool? appBar;
  // final PreferredSizeWidget? appBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: appBar == true
          ? PreferredSize(
              preferredSize: const Size.fromHeight(120),
              child: AppBar(
                backgroundColor: primeryColor,
                leadingWidth: 40,
                centerTitle: true,
                leading: IconButton(
                  padding: const EdgeInsets.only(left: 25, top: 30, right: 40),
                  onPressed:
                      onPressed ??
                      () {
                        Navigator.pushNamed(context, '/homescreen');
                      },
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 16,
                    color: seconderyColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                title: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: paddings ?? EdgeInsets.zero,
                      child: Text(
                        // textAlign: TextAlign.center,
                        appbarTitle ?? "",
                        style: TextStyle(
                          color: cardColor,
                          fontWeight: FontWeight.w700,
                          fontFamily: fonts,
                          fontSize: 22,
                        ),
                      ),
                    ),
                    // SizedBox(height: 1),
                    if (title != null)
                      Padding(
                        padding: padding ?? const EdgeInsets.only(top: 1),
                        child: title!,
                      ),
                  ],
                ),
                automaticallyImplyLeading: false,
              ),
            )
          : null,
      backgroundColor: primeryColor,
      body: SafeArea(
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: Container(
            // height:
            //     MediaQuery.of(context).size.height -
            //     AppBar().preferredSize.height,
            decoration: const BoxDecoration(color: cardColor),
            child: Material(
              color: cardColor,
              child: Stack(
                children: [
                  child,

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
