import 'package:flutter/material.dart';
import '/helper/constants.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.onPressed,
    required this.text,
    this.backgroundColor = kPrimaryColor,
    this.textColor = kTextColor,
    this.height = 48,
    this.width = double.infinity,
  });
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final String text;
  final double? height;
  final double? width;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        fixedSize: WidgetStatePropertyAll(Size(width!, height!)),
        backgroundColor: WidgetStatePropertyAll(backgroundColor),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
      ),
    );
  }
}
