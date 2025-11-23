import 'package:flutter/material.dart';

class CategoryModel{
  String id;
  String name;
  IconData iconData;
  String imagePath;
  CategoryModel({required this.iconData,required this.name,required this.id,required this.imagePath});

  static List<CategoryModel> categoriesWithAll=[
    CategoryModel(iconData: Icons.all_inclusive_rounded, name: "All", id: "0", imagePath: "I"),
    CategoryModel(iconData: Icons.sports_soccer, name: "Sport", id: "1", imagePath: "I"),
    CategoryModel(iconData: Icons.cake_outlined, name: "Birthday", id: "2", imagePath: "I"),
    CategoryModel(iconData: Icons.laptop_mac_outlined, name: "Meeting", id: "3", imagePath: "I"),
    CategoryModel(iconData: Icons.sports_esports_outlined, name: "Gaming", id: "4", imagePath: "I"),
    CategoryModel(iconData: Icons.food_bank_outlined, name: "Eating", id: "5", imagePath: "I"),
    CategoryModel(iconData: Icons.holiday_village_outlined, name: "Holiday", id: "6", imagePath: "I"),
    CategoryModel(iconData: Icons.water_drop_outlined, name: "Exhibition", id: "7", imagePath: "I"),
    CategoryModel(iconData: Icons.workspace_premium_outlined, name: "Work shop", id: "8", imagePath: "I"),
    CategoryModel(iconData: Icons.book_outlined, name: "Book club", id: "9", imagePath: "I"),
  ];
  static List<CategoryModel> categories=[
    CategoryModel(iconData: Icons.sports_soccer, name: "Sport", id: "0", imagePath: "I"),
    CategoryModel(iconData: Icons.cake_outlined, name: "Birthday", id: "1", imagePath: "I"),
    CategoryModel(iconData: Icons.laptop_mac_outlined, name: "Meeting", id: "2", imagePath: "I"),
    CategoryModel(iconData: Icons.sports_esports_outlined, name: "Gaming", id: "3", imagePath: "I"),
    CategoryModel(iconData: Icons.food_bank_outlined, name: "Eating", id: "4", imagePath: "I"),
    CategoryModel(iconData: Icons.holiday_village_outlined, name: "Holiday", id: "5", imagePath: "I"),
    CategoryModel(iconData: Icons.water_drop_outlined, name: "Exhibition", id: "6", imagePath: "I"),
    CategoryModel(iconData: Icons.workspace_premium_outlined, name: "Work shop", id: "7", imagePath: "I"),
    CategoryModel(iconData: Icons.book_outlined, name: "Book club", id: "8", imagePath: "I"),
  ];
}