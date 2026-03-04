// ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/constance.dart';

class CustomMainScaffold extends StatelessWidget {
  const CustomMainScaffold({
    Key? key,
    required this.child,
    required this.appbarTitle,
    this.title = '',
    this.onPressed,
    //  this.appBar
  }) : super(key: key);

  final Widget child;
  final String appbarTitle;
  final String title;
  final VoidCallback? onPressed;
  // final PreferredSizeWidget? appBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: AppBar(
          backgroundColor: primeryColor,
          leadingWidth: 40,
          centerTitle: true,
          leading: IconButton(
            padding: EdgeInsets.only(left: 25, top: 15, right: 30),
            onPressed:
                onPressed ??
                () {
                  Navigator.pushNamed(context, '/homescreen');
                },
            icon: Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: seconderyColor,
              fontWeight: FontWeight.w500,
            ),
          ),

          title: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 28),
                  child: Text(
                    // textAlign: TextAlign.center,
                    appbarTitle,
                    style: TextStyle(
                      color: cardColor,
                      fontWeight: FontWeight.w700,
                      fontFamily: fonts,
                      fontSize: 24,
                    ),
                  ),
                ),
                // SizedBox(height: 1),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8, top: 9),
                  child: Text(
                    title,
                    textAlign: TextAlign.start,
                    style: TextStyle(color: seconderyColor, fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          automaticallyImplyLeading: false,
        ),
      ),
      backgroundColor: primeryColor,
      body: SafeArea(
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: Container(
            // height:
            //     MediaQuery.of(context).size.height -
            //     AppBar().preferredSize.height,
            decoration: BoxDecoration(color: cardColor),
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
