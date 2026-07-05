import 'package:flutter/material.dart';
import 'package:foodapplication/utils/color_contraints.dart';

class FavoriteItemsScreen extends StatelessWidget {
  const FavoriteItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorContraints.orangeBase,
      appBar: AppBar(
        backgroundColor: ColorContraints.orangeBase,
        elevation: 0,
        centerTitle: true,
        title: Text("My List", style: TextStyle(color: Colors.white)),
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
      ),
    );
  }
}
