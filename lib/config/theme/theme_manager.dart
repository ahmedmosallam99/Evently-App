import 'package:evently_app/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeManager {
  static final ThemeData light = ThemeData(
    primaryColorDark: ColorsManager.black,
    primaryColor: ColorsManager.blue,
    useMaterial3: false,
    iconTheme: IconThemeData(color: ColorsManager.white),
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsManager.white,
      foregroundColor: ColorsManager.blue,
      titleTextStyle: GoogleFonts.roboto(
        fontSize: 22.sp,
        color: ColorsManager.blue,
        fontWeight: FontWeight.w500,
      ),
      centerTitle: true,
    ),
    scaffoldBackgroundColor: ColorsManager.white,
    inputDecorationTheme: InputDecorationTheme(
      prefixIconColor: ColorsManager.grey,
      suffixIconColor: ColorsManager.grey,
      hintStyle: GoogleFonts.inter(
        fontSize: 16.sp,
        color: ColorsManager.grey,
        fontWeight: FontWeight.w500,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: ColorsManager.grey, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: ColorsManager.blue, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: ColorsManager.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: ColorsManager.red, width: 1),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(0,55),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        backgroundColor: ColorsManager.blue,
        foregroundColor: ColorsManager.white,
        textStyle: GoogleFonts.inter(
          fontSize: 20.sp,
          fontWeight: FontWeight.w500,
          color: ColorsManager.white,
        ),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: ColorsManager.blue,
      shape: StadiumBorder(
        side: BorderSide(color: ColorsManager.white, width: 4.w),
      ),
    ),
    cardTheme: CardThemeData(
      color: ColorsManager.white
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ColorsManager.blue,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: ColorsManager.white,
      unselectedItemColor: ColorsManager.white
    ),
    textTheme: TextTheme(
      titleMedium:  GoogleFonts.inter(fontSize: 16.sp,fontWeight: FontWeight.w500,color: ColorsManager.black),
      labelLarge:  GoogleFonts.inter(fontWeight: FontWeight.bold,color: ColorsManager.black,fontSize: 20),
      titleSmall: GoogleFonts.inter(fontSize: 14.sp,color: ColorsManager.black,fontWeight: FontWeight.bold),
      headlineSmall: GoogleFonts.inter(fontSize: 14.sp,color: ColorsManager.white,fontWeight: FontWeight.w400),
      headlineLarge:  GoogleFonts.inter(fontSize: 24.sp,color: ColorsManager.white,fontWeight: FontWeight.w700),
      labelSmall: GoogleFonts.inter(fontSize: 14,color: ColorsManager.blue,fontWeight: FontWeight.w700),
      labelMedium: GoogleFonts.inter(fontSize: 14.sp,color: ColorsManager.black,fontWeight: FontWeight.w400),
    )
  );
  static final ThemeData dark = ThemeData(
    primaryColorDark: ColorsManager.offWhite,
      primaryColor: ColorsManager.darkBlue,
      useMaterial3: false,
      iconTheme: IconThemeData(color: ColorsManager.offWhite),
      appBarTheme: AppBarTheme(
        backgroundColor: ColorsManager.darkBlue,
        foregroundColor: ColorsManager.blue,
        titleTextStyle: GoogleFonts.roboto(
          fontSize: 22.sp,
          color: ColorsManager.blue,
          fontWeight: FontWeight.w500,
        ),
        centerTitle: true,
      ),
      scaffoldBackgroundColor: ColorsManager.darkBlue,

      inputDecorationTheme: InputDecorationTheme(
        prefixIconColor: ColorsManager.offWhite,
        suffixIconColor: ColorsManager.offWhite,
        hintStyle: GoogleFonts.inter(
          fontSize: 16.sp,
          color: ColorsManager.offWhite,
          fontWeight: FontWeight.w500,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: ColorsManager.offWhite, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: ColorsManager.blue, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: ColorsManager.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: ColorsManager.red, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: Size(0,55),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          backgroundColor: ColorsManager.blue,
          foregroundColor: ColorsManager.white,
          textStyle: GoogleFonts.inter(
            fontSize: 20.sp,
            fontWeight: FontWeight.w500,
            color: ColorsManager.white,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: ColorsManager.darkBlue,
        foregroundColor: ColorsManager.offWhite,
        shape: StadiumBorder(
          side: BorderSide(color: ColorsManager.offWhite, width: 4.w),
        ),
      ),
      cardTheme: CardThemeData(
          color: ColorsManager.darkBlue
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: ColorsManager.darkBlue,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: ColorsManager.offWhite,
          unselectedItemColor: ColorsManager.offWhite
      ),
      textTheme: TextTheme(
        titleMedium:  GoogleFonts.inter(fontSize: 16.sp,fontWeight: FontWeight.w500,color: ColorsManager.offWhite),
        labelLarge:  GoogleFonts.inter(fontWeight: FontWeight.bold,color: ColorsManager.offWhite,fontSize: 20),
        titleSmall: GoogleFonts.inter(fontSize: 14.sp,color: ColorsManager.offWhite,fontWeight: FontWeight.bold),
        headlineSmall: GoogleFonts.inter(fontSize: 14.sp,color: ColorsManager.offWhite,fontWeight: FontWeight.w400),
        headlineLarge:  GoogleFonts.inter(fontSize: 24.sp,color: ColorsManager.offWhite,fontWeight: FontWeight.w700),
        labelSmall: GoogleFonts.inter(fontSize: 16,color: ColorsManager.blue,fontWeight: FontWeight.w700),
        labelMedium: GoogleFonts.inter(fontSize: 14.sp,color: ColorsManager.offWhite,fontWeight: FontWeight.w400),
      )
  );
}
