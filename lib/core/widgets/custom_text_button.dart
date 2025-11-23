import 'package:evently_app/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.onPress,
    required this.text,
    this.textAlign =TextAlign.center,
    this.underline = true,
  });

  final VoidCallback onPress;
  final String text;
  final TextAlign textAlign;
  final bool underline;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Text(text,textAlign: textAlign,style: GoogleFonts.inter(
        fontWeight: FontWeight.bold,
        fontSize: 16.sp,
        color: ColorsManager.purple,
        decoration: underline? TextDecoration.underline :TextDecoration.none,
        decorationColor: ColorsManager.purple,
        fontStyle: FontStyle.italic
      ),),
    );
  }
}
