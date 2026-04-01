// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:food_delivery/core/constance.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    Key? key,
    String text = '',
    String validatText = '',
    this.labelText = '',
    this.hintText = '',
    this.isPassword = false,
    this.controller,
    this.validator,
    Icon? sufixIcon,
      required this.border,
    
  }) : sufixIcon = sufixIcon ?? const Icon(Icons.import_contacts),
       super(key: key);

  final String labelText;
  final String hintText;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Icon sufixIcon;
  final BorderRadius border;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late TextEditingController _controller;
  bool _isObscure = true;

  @override
  void initState() {
    super.initState();
    // استخدم الـ controller المرسل أو اعمل واحد جديد
    _controller = widget.controller ?? TextEditingController();
    if (!widget.isPassword) _isObscure = false;
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.labelText.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Text(
              widget.labelText.tr(),
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: thiredColor,
                fontFamily: fonts,
              ),
            ),
          ),
        SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: TextFormField(
            controller: _controller,
            obscureText: _isObscure,
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: TextStyle(fontSize: 15),
              filled: true,
              fillColor: const Color.fromRGBO(243, 233, 181, 1),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              suffixIcon: widget.isPassword
                  ? IconButton(
                      onPressed: () {
                        setState(() {
                          _isObscure = !_isObscure;
                        });
                      },
                      icon: Icon(
                        _isObscure
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: seconderyColor,
                      ),
                    )
                  : null,
            ),
            validator: widget.validator,
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
