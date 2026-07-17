import 'package:flutter/material.dart';

class CustomFormTextField extends StatelessWidget {
  const CustomFormTextField({
    super.key,
    this.hintText,
    this.onChanged,
    this.obscureText = false,
    this.keyboardType,
    this.labelText,
    this.prefixIcon,
    this.enabled = true,
    this.initialValue,
    this.suffixIcon,
    this.isRegisterField = false,
  });
  final Function(String)? onChanged;
  final String? hintText;
  final TextInputType? keyboardType;
  final String? labelText;
  final bool? obscureText;
  final bool? enabled;
  final Icon? prefixIcon;
  final String? initialValue;
  final IconButton? suffixIcon;
  final bool? isRegisterField;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: TextFormField(
        initialValue: initialValue,
        enabled: enabled,
        keyboardType: keyboardType,
        obscureText: obscureText!,
        onChanged: onChanged,
        validator: (data) {
          if (data!.isEmpty) {
            return 'هذا الحقل مطلوب';
          }
          if (keyboardType == TextInputType.emailAddress &&
              !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(data)) {
            return 'البريد الإلكتروني غير صالح';
          }
          if (data.length < 8 &&
              obscureText != null &&
              isRegisterField == true) {
            return 'يجب أن تكون كلمة المرور مكونة من 8 خانات على الأقل';
          }
          return null;
        },

        decoration: InputDecoration(
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          hintText: hintText,
          labelText: labelText,
          enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            borderSide: BorderSide(color: Colors.black38),
          ),
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
      ),
    );
  }
}
