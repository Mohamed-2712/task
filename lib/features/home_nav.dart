import 'package:day_3/core/helpers/app_colors.dart';
import 'package:day_3/features/cart.dart';
import 'package:day_3/features/home_page_screen.dart';
import 'package:day_3/features/orders.dart';
import 'package:day_3/features/profile.dart';
import 'package:flutter/material.dart';

import 'categories.dart';

class HomeNav extends StatefulWidget {
  const HomeNav({super.key});

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {
  int currentIndex = 0;
  List<Widget> screens = [
    HomePageScreen(),
    Categories(),
    Cart(),
    Orders(),
    Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: AppColors.brownText,
        selectedFontSize: 16,
        unselectedFontSize: 12,
        elevation: 0,
        backgroundColor: Colors.transparent,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "shop"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.featured_play_list_outlined),
            label: "orders",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "profile"),
        ],
      ),

      body: screens[currentIndex],
    );
  }
}
