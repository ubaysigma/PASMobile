import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Mytextfield extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final bool numericOnly;
  final bool isPassword;
  
  const Mytextfield({
    super.key,
    required this.hint,
    required this.controller,
    this.numericOnly = false,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
      ),
      keyboardType: numericOnly ? TextInputType.number : TextInputType.text,
      inputFormatters: numericOnly ? [FilteringTextInputFormatter.digitsOnly] : null,
    );
  }
}