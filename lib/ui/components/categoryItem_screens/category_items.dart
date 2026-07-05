import 'package:flutter/material.dart';
import 'package:foodapplication/utils/color_contraints.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget navigateTo;

  const CategoryItem(
    this.title,
    this.icon, {
    required this.navigateTo,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => navigateTo));
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: ColorContraints.orange,
            child: Icon(icon, color: ColorContraints.orangeBase),
          ),
          const SizedBox(height: 5),
          Text(title),
        ],
      ),
    );
  }
}
