// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';

import 'package:food_delivery/core/constance.dart';
import 'package:food_delivery/model/cart_data.dart';
import 'package:food_delivery/services/cart_storage.dart';
class QuantitySelector extends StatefulWidget {
  late  int quantity;
  final Function(int) onChanged;

   QuantitySelector({
    Key? key,
    required this.quantity,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<QuantitySelector> createState() => _QuantitySelectorState();
}

class _QuantitySelectorState extends State<QuantitySelector> {
void increment() {
  setState(() {
    widget.quantity++; // 🔥 هذا المتغير المحلي في الـ State
  });
  widget.onChanged.call(widget.quantity); // 🔥 إرسال القيمة للparent
}

void decrement() {
  if (widget.quantity > 1) {
    setState(() {
      widget.quantity--;
    });
    widget.onChanged.call(widget.quantity);
  }
}

  @override
  Widget build(BuildContext context) {
    final Color activeColor = seconderyColor;
    final Color inactiveColor = forthColore;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildActionBtn(
          icon: Icons.remove,
          color: widget.quantity > 1 ? activeColor : inactiveColor,
          onTap: decrement,
        ),

        Container(
          width: 30,
          alignment: Alignment.center,
          child: Text(
            "${widget.quantity}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),

        _buildActionBtn(
          icon: Icons.add,
          color: activeColor,
          onTap: increment,
        ),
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
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 13, color: forthColore),
      ),
    );
  }
}