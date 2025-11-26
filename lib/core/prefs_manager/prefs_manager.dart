import 'package:evently_app/core/resources/constants.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager{
  static late SharedPreferences prefs;
  static Future<void> init()async{
    prefs = await SharedPreferences.getInstance();
  }
  static void saveTheme(ThemeMode themeMode){
    String  theme =themeMode == ThemeMode.light ? "Light":"Dark";
    prefs.setString(CacheConstant.themeKey, theme);
  }

  static ThemeMode? getSavedTheme(){
    String? savedTheme =  prefs.getString(CacheConstant.themeKey);
    if(savedTheme != null){
      if(savedTheme == "Light"){
        return ThemeMode.light;
      }else{
        return ThemeMode.dark;
      }
    }
    return null;

  }
}