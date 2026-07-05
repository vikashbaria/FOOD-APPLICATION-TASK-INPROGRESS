import 'package:flutter/material.dart';
import 'package:foodapplication/ui/screens/addToCart/addToCart_screen.dart';
import 'package:foodapplication/utils/color_contraints.dart';

class FoodDetailScreen extends StatefulWidget {
  final String imagePath;
  final String description;
  final String price;
  final String title;

  const FoodDetailScreen({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    required this.price,
  });

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  int quantity = 1;

  //  Radio selection
  String? selectedOption;
  final List<String> options = [
    "Vegan Mayo",
    "Sliced Tomatoes",
    "Whole Wheat Buns",
    "Bell Peppers",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorContraints.yellowBase,
      appBar: AppBar(
        backgroundColor: ColorContraints.yellowBase,
        elevation: 0,
        iconTheme: IconThemeData(color: ColorContraints.orangeBase),
        title: Text(
          widget.title,
          style: TextStyle(color: ColorContraints.orangeBase),
        ),
      ),

      body: Column(
        children: [
          ///  IMAGE
          Container(
            color: ColorContraints.yellowBase,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 230,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                  image: DecorationImage(
                    image: AssetImage(widget.imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          ///  WHITE DETAILS CARD
          Expanded(
            child: Container(
              width: double.infinity,
              height: double.infinity,

              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// PRICE + QTY
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.price,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: ColorContraints.orangeBase,
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.remove_circle,
                                color: ColorContraints.orangeBase,
                              ),
                              onPressed: () {
                                setState(() {
                                  if (quantity > 1) {
                                    quantity--;
                                  }
                                });
                              },
                            ),
                            Text(
                              quantity.toString(),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: ColorContraints.orangeBase,
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.add_circle,
                                color: ColorContraints.orangeBase,
                              ),
                              onPressed: () {
                                setState(() {
                                  quantity++;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    /// TITLE
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// DESCRIPTION
                    Text(
                      widget.description,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey.shade700,
                      ),
                    ),

                    const SizedBox(height: 45),

                    /// ADD selection
                    const Text(
                      "Add on ingredients",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Column(
                      children: options.map((option) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(option),
                            Radio<String>(
                              value: option,
                              groupValue: selectedOption,
                              activeColor: ColorContraints.orangeBase,
                              onChanged: (value) {
                                setState(() {
                                  selectedOption = value;
                                });
                              },
                            ),
                          ],
                        );
                      }).toList(),
                    ),

                    SizedBox(height: 15),

                    ///  ADD TO CART BUTTON
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: SizedBox(
                          width: 300,
                          height: 50,
                          child: ElevatedButton.icon(
                            icon: Icon(
                              Icons.shopping_bag,
                              color: ColorContraints.yellow,
                            ),
                            label: Text(
                              "Add to Cart",
                              style: TextStyle(
                                fontSize: 18,
                                color: ColorContraints.yellow,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorContraints.orangeBase,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AddToCartScreen(
                                    imagePath: widget.imagePath,
                                    title: widget.title,
                                    price: widget.price,
                                    quantity: quantity,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
