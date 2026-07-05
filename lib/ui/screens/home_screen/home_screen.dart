import 'package:flutter/material.dart';
import 'package:foodapplication/ui/components/banner_section/banner_section.dart';
import 'package:foodapplication/ui/components/categoryItem_screens/category_items.dart';
import 'package:foodapplication/ui/components/food_card/Recommended_Item_Card.dart';
import 'package:foodapplication/ui/components/food_card/food_card.dart'
    show FoodCard;
import 'package:foodapplication/ui/screens/categoryItem_screens/dessert_screen.dart';
import 'package:foodapplication/ui/screens/categoryItem_screens/drink_Screen.dart';
import 'package:foodapplication/ui/screens/categoryItem_screens/meal_screen.dart';
import 'package:foodapplication/ui/screens/categoryItem_screens/snacks_screen.dart';
import 'package:foodapplication/ui/screens/categoryItem_screens/vege_screen.dart';
import 'package:foodapplication/utils/color_contraints.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorContraints.yellowBase,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 40,
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Search",
                              hintStyle: TextStyle(color: Colors.grey),
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.search,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.shopping_cart, color: Colors.white),
                      SizedBox(width: 10),
                      Icon(Icons.notifications, color: Colors.white),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Good Morning",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Rise and Shine! It's Breakfast Time",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: ListView(
                  children: [
                    // ============================================== Categories section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        CategoryItem(
                          "Snacks",
                          Icons.fastfood,
                          navigateTo: SnacksScreen(),
                        ),
                        CategoryItem(
                          "Meal",
                          Icons.restaurant,
                          navigateTo: MealScreen(),
                        ),
                        CategoryItem(
                          "Vegan",
                          Icons.eco,
                          navigateTo: VegeScreen(),
                        ),
                        CategoryItem(
                          "Dessert",
                          Icons.cake,
                          navigateTo: DessertScreen(),
                        ),
                        CategoryItem(
                          "Drinks",
                          Icons.local_drink,
                          navigateTo: DrinkScreen(),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),

                    // ==========================================================    Best Seller
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Best Seller",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "View All",
                          style: TextStyle(color: ColorContraints.orangeBase),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),

                    SizedBox(
                      height: 150,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          FoodCard("\$10", 'assets/images/food.png'),
                          FoodCard("\$8", 'assets/images/food.png'),
                          FoodCard("\$12", 'assets/images/food.png'),
                          FoodCard("\$10", 'assets/images/food.png'),
                          FoodCard("\$8", 'assets/images/food.png'),
                          FoodCard("\$12", 'assets/images/food.png'),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    // ========================================================== banner Section
                    BannerSection(),
                    SizedBox(height: 20),

                    // ========================================================== Recommended Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Recommended",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        RecommendedItemCard(
                          imagePath: 'assets/images/foodItem.png',
                          price: '\$10.0',
                          rating: '5.0',
                        ),
                        SizedBox(width: 20),
                        RecommendedItemCard(
                          imagePath: 'assets/images/foodItem.png',
                          price: '\$25.0',
                          rating: '5.0',
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        RecommendedItemCard(
                          imagePath: 'assets/images/foodItem.png',
                          price: '\$10.0',
                          rating: '5.0',
                        ),
                        SizedBox(width: 20),
                        RecommendedItemCard(
                          imagePath: 'assets/images/foodItem.png',
                          price: '\$25.0',
                          rating: '5.0',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
