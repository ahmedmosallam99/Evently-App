import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({super.key ,this.lines=1, required this.hintText,required this.prefixIcon,this.controller,this.suffixIcon,this.keyboardType = TextInputType.text,this.secureText =false,this.validator});
  final String hintText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType keyboardType;
  final bool secureText;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final int lines ;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: lines,
      controller: controller,
      validator: validator,
      obscureText: secureText,
      keyboardType:keyboardType ,
      decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
        suffixIcon: suffixIcon
      ),
    );
  }
}
