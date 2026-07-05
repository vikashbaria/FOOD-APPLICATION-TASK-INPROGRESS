import 'package:flutter/material.dart';
import 'package:foodapplication/ui/screens/ThankYou_screen/thank_you_screen.dart';
import 'package:foodapplication/utils/color_contraints.dart';

class AddToCartScreen extends StatelessWidget {
  final String imagePath;
  final String title;
  final String price;
  final int quantity;

  const AddToCartScreen({
    super.key,
    required this.imagePath,
    required this.title,
    required this.price,
    required this.quantity,
  });

  double parsePrice(String price) {
    return double.tryParse(price.replaceAll("\$", "")) ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    double itemPrice = parsePrice(price);
    double subtotal = itemPrice * quantity;
    double deliveryCharge = 5.0; // Standard delivery charges
    double total = subtotal + deliveryCharge;

    return Scaffold(
      backgroundColor: ColorContraints.orangeBase,
      appBar: AppBar(
        backgroundColor: ColorContraints.orangeBase,
        elevation: 0,
        centerTitle: true,
        title: Text("Add To Cart", style: TextStyle(color: Colors.white)),
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            // Item Row
            Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(imagePath),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Show food name dynamically
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Quantity: $quantity",
                        style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Price: $price",
                        style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ),
                Text(
                  "\$${subtotal.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: ColorContraints.orangeBase,
                  ),
                ),
              ],
            ),
            const Divider(height: 32, thickness: 1),

            // Delivery Charges
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Delivery Charges", style: TextStyle(fontSize: 16)),
                Text(
                  "\$${deliveryCharge.toStringAsFixed(2)}",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Voucher
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Apply Voucher", style: TextStyle(fontSize: 16)),
                TextButton(
                  onPressed: () {
                    // Apply voucher logic here
                  },
                  child: Text(
                    "Apply",
                    style: TextStyle(color: ColorContraints.orangeBase),
                  ),
                ),
              ],
            ),
            const Divider(height: 32, thickness: 1),

            // Total Balance
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total Balance",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "\$${total.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ColorContraints.orangeBase,
                  ),
                ),
              ],
            ),
            const Spacer(),

            // Confirm Order Button
            // SizedBox(
            //   width: double.infinity,
            //   height: 55,
            //   child: ElevatedButton(
            //     onPressed: () {
            //       // Confirm order logic here
            //       ScaffoldMessenger.of(context).showSnackBar(
            //         const SnackBar(content: Text("Order Confirmed!")),
            //       );
            //     },
            //     style: ElevatedButton.styleFrom(
            //       backgroundColor: ColorContraints.orangeBase,
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(30),
            //       ),
            //     ),
            //     child: const Text(
            //       "Confirm Order",
            //       style: TextStyle(fontSize: 18, color: Colors.white),
            //     ),
            //   ),
            // ),
            // Confirm Order Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text("Confirm Order"),
                        content: const Text("Are you sure you want to order?"),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(); // Close dialog
                            },
                            child: const Text("No"),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(); // close dialog

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ThankYouScreen(),
                                ),
                              );
                            },
                            child: Text(
                              "Yes",
                              style: TextStyle(
                                color: ColorContraints.orangeBase,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorContraints.orangeBase,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Confirm Order",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
