import 'package:flutter/material.dart';

import 'custom_tab_item.dart';
import '../../models/category_model.dart';
import '../resources/colors_manager.dart';

class CustomTabBar extends StatefulWidget {
  const CustomTabBar({super.key,required this.categories
  ,required this.unselectedFgColor,required this.selectedFgColor,required this.selectedBgColor, required this.unselectedBgColor});
  final List<CategoryModel> categories;
  final Color selectedBgColor;
  final Color selectedFgColor;
  final Color unselectedBgColor;
  final Color unselectedFgColor;

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  int selectedIndex= 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.categories.length,
      child: TabBar(
        onTap: (index){
          setState(() {
            selectedIndex =index;
          });
        },
        isScrollable: true,
        indicatorColor: Colors.transparent,
        tabs: CategoryModel.categoriesWithAll
            .map(
              (category) => CustomTabItem(
            category: category,
            isSelected: selectedIndex == CategoryModel.categoriesWithAll.indexOf(category),
            selectedBgColor: widget.selectedBgColor,
            selectedFgColor: widget.selectedFgColor,
            unselectedBgColor: widget.unselectedBgColor,
            unselectedFgColor: widget.unselectedFgColor,
          ),
        )
            .toList(),
      ),
    );
  }
}
