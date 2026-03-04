// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:food_delivery/constance.dart';
import 'package:flutter/material.dart';

class QuantitySelector extends StatefulWidget {
  final int initialQuantity;
  final Function(int)? onChanged;

  const QuantitySelector({super.key, this.initialQuantity = 1, this.onChanged});

  @override
  State<QuantitySelector> createState() => _QuantitySelectorState();
}

class _QuantitySelectorState extends State<QuantitySelector> {
  late int quantity;

  @override
  void initState() {
    super.initState();
    quantity = widget.initialQuantity;
  }

  void increment() {
    setState(() => quantity++);
    widget.onChanged?.call(quantity);
  }

  void decrement() {
    if (quantity > 1) {
      setState(() => quantity--);
      widget.onChanged?.call(quantity);
    }
  }

  @override
  Widget build(BuildContext context) {
    // الألوان: برتقالي للنشط، ورمادي باهت للخامل
    final Color activeColor = seconderyColor;
    final Color inactiveColor = forthColore;

    return Row(
      mainAxisSize: MainAxisSize.min, // يمنع الـ Row من التمدد
      children: [
        // زر الناقص
        _buildActionBtn(
          icon: Icons.remove,
          color: quantity > 1 ? inactiveColor : activeColor,
          onTap: decrement,
        ),

        // الرقم مع مساحة ثابتة لمنع اهتزاز الأزرار
        Container(
          width: 30,
          alignment: Alignment.center,
          child: Text(
            "$quantity",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),

        // زر الزائد
        _buildActionBtn(icon: Icons.add, color: activeColor, onTap: increment),
      ],
    );
  }

  Widget _buildActionBtn({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(icon, size: 13, color: forthColore),
      ),
    );
  }
}
