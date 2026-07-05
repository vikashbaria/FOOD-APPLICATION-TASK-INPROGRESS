import 'package:flutter/material.dart';
import 'package:foodapplication/utils/color_contraints.dart';

class SocialIcons extends StatelessWidget {
  const SocialIcons({super.key, required this.socialIconImag});
  final String socialIconImag;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: ColorContraints.orange,
        shape: BoxShape.circle,
      ),
      // child: Center(
      //   child: Text(
      //     iconText,
      //     style: TextStyle(
      //       fontWeight: FontWeight.bold,
      //       color: ColorContraints.orangeBase,
      //     ),
      //   ),
      // ),
      child: Center(child: Image(image: AssetImage(socialIconImag))),
    );
  }
}
