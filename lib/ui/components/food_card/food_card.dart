import 'package:flutter/material.dart';
import 'package:foodapplication/utils/color_contraints.dart';

// bestSeller Section
class FoodCard extends StatelessWidget {
  final String price;
  final String imagePath;

  const FoodCard(this.price, this.imagePath, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      margin: const EdgeInsets.only(right: 12),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              imagePath,
              width: 100,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),

          // Price Badge
          Positioned(
            bottom: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
              decoration: BoxDecoration(
                color: ColorContraints.orangeBase,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                price,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
