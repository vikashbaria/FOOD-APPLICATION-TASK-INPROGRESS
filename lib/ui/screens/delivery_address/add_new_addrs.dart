import 'package:flutter/material.dart';
import 'package:foodapplication/utils/color_contraints.dart';

class AddNewAddress extends StatelessWidget {
  AddNewAddress({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorContraints.orangeBase,
      appBar: AppBar(
        backgroundColor: ColorContraints.orangeBase,
        elevation: 0,
        centerTitle: true,
        title: Text("Add New Address ", style: TextStyle(color: Colors.white)),
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),

        child: Expanded(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: ListView(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 30),
                    Icon(
                      Icons.home_outlined,
                      size: 80,
                      color: ColorContraints.orangeBase,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    SizedBox(height: 30),

                    Text("Name", style: TextStyle(fontWeight: FontWeight.w600)),

                    SizedBox(height: 8),
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Home",
                        filled: true,
                        fillColor: ColorContraints.yellow,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    Text(
                      "Address",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),

                    SizedBox(height: 8),
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Home",
                        filled: true,
                        fillColor: ColorContraints.yellow,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),

                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    margin: EdgeInsets.all(40),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorContraints.orangeBase,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        ' Apply ',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
