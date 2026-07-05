import 'package:flutter/material.dart';
import 'package:foodapplication/models/order_model.dart';
import 'package:foodapplication/ui/components/order_card/order_cart.dart';
import 'package:foodapplication/utils/color_contraints.dart';

class OrdersScreen extends StatelessWidget {
  OrdersScreen({super.key});

  final List<OrderModel> orders = [
    OrderModel(
      name: "Chicken Curry",
      date: "29 Nov, 01:20 pm",
      price: "\$50.00",
      items: "2 items",
      image: "assets/images/order.png",
    ),
    OrderModel(
      name: "Bean and Vegetable Burger",
      date: "10 Nov, 06:05 pm",
      price: "\$50.00",
      items: "2 items",
      image: "assets/images/order.png",
    ),
    OrderModel(
      name: "Coffee Latte",
      date: "10 Nov, 08:30 am",
      price: "\$8.00",
      items: "1 item",
      image: "assets/images/order.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorContraints.orangeBase,
      appBar: AppBar(
        backgroundColor: ColorContraints.orangeBase,
        elevation: 0,
        centerTitle: true,
        title: Text("My Orders", style: TextStyle(color: Colors.white)),
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: ListView.builder(
          itemCount: orders.length,
          itemBuilder: (context, index) {
            return OrderCard(order: orders[index]);
          },
        ),
      ),
    );
  }
}
