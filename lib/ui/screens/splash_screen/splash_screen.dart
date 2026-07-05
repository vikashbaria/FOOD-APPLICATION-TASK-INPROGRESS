import 'package:flutter/material.dart';
import 'package:foodapplication/ui/screens/authentications/login_screen.dart';
import 'package:foodapplication/ui/screens/authentications/signup_screen.dart';
import 'package:foodapplication/utils/color_contraints.dart';
import 'package:foodapplication/utils/font_contraints.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorContraints.orangeBase,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', width: 120),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: FontContraints.paragraph,
                  color: ColorContraints.orange,
                ),
              ),
            ),
            const SizedBox(height: 40),

            // LogIn Button
            SizedBox(
              width: 200,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorContraints.yellowBase,
                  foregroundColor: ColorContraints.fontPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text('Log In', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 15),

            // SignUp Button
            SizedBox(
              width: 200,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => SignUpScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorContraints.yellow,
                  foregroundColor: ColorContraints.orangeBase,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text('Sign Up', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
