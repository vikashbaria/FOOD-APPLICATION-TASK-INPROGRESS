import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:foodapplication/utils/color_contraints.dart';

import '../favorite_screen/favorite_screen.dart';
import '../home_screen/home_screen.dart';
import '../items_screen/items_screen.dart';
import '../orders_screen/orders_screen.dart';
import '../profile_screen/profile_screen.dart';

class BottomNavigationScreen extends StatefulWidget {
  final int initialIndex;

  const BottomNavigationScreen({super.key, this.initialIndex = 0});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  late int selectedIndex;

  final List<Widget> screens = [
    const HomeScreen(),
    const ItemsScreen(),
    const FavoriteItemsScreen(),
    OrdersScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: screens),
      bottomNavigationBar: CurvedNavigationBar(
        index: selectedIndex,
        height: 60,
        backgroundColor: Colors.transparent,
        color: ColorContraints.orangeBase,
        buttonBackgroundColor: ColorContraints.orangeBase,
        animationDuration: const Duration(milliseconds: 300),
        items: const [
          Icon(Icons.home, color: Colors.white),
          Icon(Icons.restaurant_menu, color: Colors.white),
          Icon(Icons.favorite, color: Colors.white),
          Icon(Icons.receipt_long, color: Colors.white),
          Icon(Icons.person, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
