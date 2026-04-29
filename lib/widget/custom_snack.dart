import 'package:flutter/material.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';

class CustomSnack extends StatefulWidget {
  const CustomSnack({super.key});

  @override
  State<CustomSnack> createState() => _CustomSnackState();
}

class _CustomSnackState extends State<CustomSnack> {
  @override
  Widget build(BuildContext context) {
    return CustomMainScaffold(
      
      
      child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text('This is a SnackBar'),
            ));
          },
          child: const Text('Show SnackBar'),
        ),
      ],
    ));
  }
}