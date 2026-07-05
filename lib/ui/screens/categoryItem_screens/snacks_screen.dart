import 'package:flutter/material.dart';
import 'package:foodapplication/models/food_model.dart';
import 'package:foodapplication/ui/components/categoryItem_screens/category_items.dart';
import 'package:foodapplication/ui/components/food_detail_screen/food_detail_screen.dart';
import 'package:foodapplication/ui/components/menu_card/menuCard.dart';
import 'package:foodapplication/ui/screens/bottom_navigation/bottomNavigation_screen.dart';
import 'package:foodapplication/ui/screens/categoryItem_screens/drink_Screen.dart';
import 'package:foodapplication/utils/color_contraints.dart';

import 'dessert_screen.dart';
import 'meal_screen.dart';
import 'vege_screen.dart';

class SnacksScreen extends StatelessWidget {
  SnacksScreen({super.key});

  final List<FoodModel> foodList = [
    FoodModel(
      foodimage: "assets/images/food1.png",
      foodtitle: "Mexican Appetizer",
      fooddescription: "Tortilla Chips With Toppings",
      foodprice: "\$15.00",
      foodrating: "5.0",
    ),
    FoodModel(
      foodimage: "assets/images/mushroom.png",
      foodtitle: "Mexican Pizza",
      fooddescription:
          "Creamy mushroom risotto, cooked to perfection with arborio rice, wild mushrooms, Parmesan cheese, and white wine.",
      foodprice: "\$25.00",
      foodrating: "5.0",
    ),
    FoodModel(
      foodimage: "assets/images/burger.png",
      foodtitle: "Burger",
      fooddescription:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore.",
      foodprice: "\$5.00",
      foodrating: "5.0",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorContraints.yellowBase,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ColorContraints.orangeBase),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => BottomNavigationScreen()),
          ),
        ),
        backgroundColor: ColorContraints.yellowBase,

        title: Text(
          "Snacks",
          style: TextStyle(color: ColorContraints.orangeBase),
        ),
      ),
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
                          padding: const EdgeInsets.symmetric(horizontal: 12),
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
                ],
              ),
            ),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: ListView(
                  children: [
                    // Categories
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
                    Column(
                      children: [
                        ListView(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(16),
                          children: [
                            // MenuCard(
                            //   imagePath: "assets/images/food1.png",
                            //   title: "Mexican Appetizer",
                            //   subtitle: "Tortilla Chips With Toppings",
                            //   rating: "5.0",
                            //   price: "\$15.00",
                            //   onTap: () {
                            //     Navigator.push(
                            //       context,
                            //       MaterialPageRoute(
                            //         builder: (context) => FoodDetailScreen(
                            //           imagePath: "assets/images/food1.png",
                            //           title: "Mexican Appetizer",
                            //           description:
                            //               "Tortilla Chips With Toppings",
                            //           price: "\$15.00",
                            //         ),
                            //       ),
                            //     );
                            //   },
                            // ),
                            // SizedBox(height: 16),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: foodList.length,
                              itemBuilder: (context, index) {
                                final food = foodList[index];

                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: MenuCard(
                                    imagePath: food.foodimage,
                                    title: food.foodtitle,
                                    subtitle: food.fooddescription,
                                    rating: food.foodrating,
                                    price: food.foodprice,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              FoodDetailScreen(
                                                imagePath: food.foodimage,
                                                title: food.foodtitle,
                                                description:
                                                    food.fooddescription,
                                                price: food.foodprice,
                                              ),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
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
