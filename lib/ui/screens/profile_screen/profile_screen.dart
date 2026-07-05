import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:foodapplication/ui/components/logout_func/logout_func.dart';
import 'package:foodapplication/ui/components/my_profile/my_profile_screen.dart';

import 'package:foodapplication/ui/components/my_profile/profile_item/profile_item.dart';
import 'package:foodapplication/ui/screens/delivery_address/delivery_order.dart';
import 'package:foodapplication/ui/screens/orders_screen/orders_screen.dart';
import 'package:foodapplication/utils/color_contraints.dart';

class ProfileScreen extends StatefulWidget {
  ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;
    //  Agar user null ho
    if (user == null) {
      return const Scaffold(body: Center(child: Text("User not logged in")));
    }
    return Scaffold(
      backgroundColor: ColorContraints.orangeBase,
      body: SafeArea(
        child: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
              .collection("users")
              .doc(user.uid) // user is non-null here, so ! is not needed
              .snapshots(),
          builder: (context, snapshot) {
            // Show loading spinner while waiting for data
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            // Check if data exists and is not null
            if (!snapshot.hasData ||
                snapshot.data == null ||
                !snapshot.data!.exists) {
              return const Center(child: Text("Profile data not found"));
            }

            final data = snapshot.data!.data() as Map<String, dynamic>;
            return Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundImage: AssetImage("assets/images/logo.png"),
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data['name']?.toString() ?? 'No Name',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            data['email']?.toString() ?? 'No Email',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                //==============================  profileItems
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: ColorContraints.orangeBase,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                      ),
                    ),
                    child: ListView(
                      padding: EdgeInsets.all(20),
                      children: [
                        ProfileItem(
                          icon: Icons.person,
                          title: "My Profile",
                          navigateTo: EditProfileScreen(),
                        ),
                        ProfileItem(
                          icon: Icons.shopping_bag,
                          title: "My Orders",
                          navigateTo: OrdersScreen(),
                        ),

                        ProfileItem(
                          icon: Icons.location_on,
                          title: "Delivery Address",
                          navigateTo: DeliveryAddressScreen(),
                        ),
                        ProfileItem(
                          icon: Icons.credit_card,
                          title: "Payment Methods",
                          navigateTo: OrdersScreen(),
                        ),
                        ProfileItem(
                          icon: Icons.phone,
                          title: "Contact Us",
                          navigateTo: OrdersScreen(),
                        ),
                        ProfileItem(
                          icon: Icons.settings,
                          title: "Settings",
                          navigateTo: OrdersScreen(),
                        ),
                        ProfileItem(
                          icon: Icons.help_outline,
                          title: "Help & FAQs",
                          navigateTo: OrdersScreen(),
                        ),
                        ProfileItem(
                          icon: Icons.logout,
                          title: "Log Out",
                          onTap: () {
                            showLogoutDialog(context);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
