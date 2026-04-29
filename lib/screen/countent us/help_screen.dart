import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  @override
  Widget build(BuildContext context) {
    return const CustomMainScaffold(child: Center(child: Text('Help Screen')));
  }
}