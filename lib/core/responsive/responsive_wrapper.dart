// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class ResponsiveWrapper extends StatelessWidget {
  // static bool isMobile(BuildContext context) =>
  //     MediaQuery.of(context).size.width < 600;

  // static bool isTablet(BuildContext context) =>
  //     MediaQuery.of(context).size.width >=600 
  //     &&
  //     MediaQuery.of(context).size.width<900;

  // static bool isDesktop(BuildContext context) =>
  //     MediaQuery.of(context).size.width < 900;
      
  //       @override
  //       Widget build(BuildContext context) {
        
  //         throw UnimplementedError();
  //       }

    final Widget mobile;
    final Widget desktop;
    final Widget tablet;
    const ResponsiveWrapper({
      Key? key,
      required this.mobile,
      required this.desktop,
      required this.tablet,
    }) : super(key: key);
    @override
    Widget build(BuildContext context) {
      final screenWidth = MediaQuery.of(context).size.width;
      if (screenWidth >= 1024) {
  return desktop??tablet??mobile;
      } else if (screenWidth >= 600) {
        return tablet??mobile;
    }
    else{
      return mobile;
    }
  }
}
