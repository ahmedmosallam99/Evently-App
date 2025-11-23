import 'package:evently_app/core/resources/colors_manager.dart';
import 'package:evently_app/core/routes_manager.dart';
import 'package:evently_app/features/main_layout/favourite/favourite_screen.dart';
import 'package:evently_app/features/main_layout/home/home_screen.dart';
import 'package:evently_app/features/main_layout/location/location_screen.dart';
import 'package:evently_app/features/main_layout/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndexTab = 0;
  List<Widget> tabs = [
    HomeScreen(),
    LocationScreen(),
    SizedBox.shrink(),
    FavouriteScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, RoutesManager.createEvent);
        },
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: tabs[selectedIndexTab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndexTab,
        onTap: (newIndexTab) {
          if(newIndexTab == 2)return;
          selectedIndexTab = newIndexTab;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              selectedIndexTab == 0 ? Icons.home : Icons.home_outlined,
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              selectedIndexTab == 1
                  ? Icons.location_on
                  : Icons.location_on_outlined,
            ),
            label: "Location",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              selectedIndexTab == 2
                  ? Icons.favorite_outlined
                  : Icons.favorite_border_outlined,
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              selectedIndexTab == 3
                  ? Icons.favorite_outlined
                  : Icons.favorite_border_outlined,
            ),
            label: "Favourite",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              selectedIndexTab == 4 ? Icons.person : Icons.person_2_outlined,
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
