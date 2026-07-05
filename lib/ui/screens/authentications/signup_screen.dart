import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodapplication/ui/components/social_icons/social_icons.dart';
import 'package:foodapplication/ui/screens/authentications/login_screen.dart';
import 'package:foodapplication/ui/screens/splash_screen/splash_screen.dart'
    show SplashScreen;
import 'package:foodapplication/utils/color_contraints.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController nameTextControl = TextEditingController();
  final TextEditingController passwordTextControl = TextEditingController();
  final TextEditingController emailTextControl = TextEditingController();
  final TextEditingController mobTextControl = TextEditingController();
  final TextEditingController dobTextControl = TextEditingController();
  TextEditingController otpController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String verificationId = "";
  bool otpSent = false;

  bool isPasswordHide = true;

  void hideUnhidePass() {
    setState(() {
      isPasswordHide = !isPasswordHide;
    });
  }

  SignUpFun(context) async {
    if (nameTextControl.text == "" ||
        passwordTextControl.text == "" ||
        emailTextControl.text == "" ||
        mobTextControl.text == "" ||
        dobTextControl.text == "") {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please fill all fields")));
    } else {
      try {
        final credential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
              email: emailTextControl.text.trim(),
              password: passwordTextControl.text.trim(),
            );
        // SAVE DATA TO FIRESTORE
        await FirebaseFirestore.instance
            .collection("users")
            .doc(credential.user!.uid)
            .set({
              "name": nameTextControl.text.trim(),
              "email": emailTextControl.text.trim(),
              "mobile": mobTextControl.text.trim(),
              "dob": dobTextControl.text.trim(),
              "uid": credential.user!.uid,
            });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User Created Successfully")),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("User Created")));
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          print('The password provided is too weak.');
        } else if (e.code == 'email-already-in-use') {
          print('The account already exists for that email.');
        }
      } catch (e) {
        print(e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorContraints.yellowBase,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SplashScreen()),
                      );
                    },
                  ),
                  const Spacer(),
                  const Text(
                    'New Account',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(flex: 2),
                ],
              ),
            ),

            // White Container
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Full Name',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 8),

                      TextField(
                        controller: nameTextControl,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          filled: true,
                          hintText: "Full Name",
                          fillColor: ColorContraints.yellow,

                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      // email
                      Text(
                        'Email',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 8),

                      TextField(
                        controller: emailTextControl,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          filled: true,
                          hintText: "Email",
                          fillColor: ColorContraints.yellow,

                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      // Password
                      SizedBox(height: 20),
                      Text(
                        'Password',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 8),

                      TextField(
                        controller: passwordTextControl,
                        obscureText: isPasswordHide,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          filled: true,
                          hintText: "Password",
                          fillColor: ColorContraints.yellow,
                          suffixIcon: IconButton(
                            onPressed: hideUnhidePass,
                            icon: Icon(
                              isPasswordHide
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.grey,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      // mob
                      Text(
                        'Mobile Number',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 8),

                      TextField(
                        controller: mobTextControl,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          filled: true,
                          hintText: "Mobile Number",
                          fillColor: ColorContraints.yellow,

                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          // suffixIcon: TextButton(
                          //   onPressed: () {},
                          //   child: Text(
                          //     otpSent ? "Resend" : "OPT send",
                          //     style: TextStyle(color: ColorContraints.yellow),
                          //   ),
                          // ),
                          suffixIcon: InkWell(
                            onTap: () {
                              // sendOTP();
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: Text(
                                otpSent ? "Resend" : "Send OTP",
                                style: TextStyle(
                                  color: ColorContraints.orangeBase,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      // DOB
                      Text(
                        'Date Of Birth',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 8),

                      TextField(
                        controller: dobTextControl,
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: "Date Of Birth",
                          filled: true,
                          fillColor: ColorContraints.yellow,
                          suffixIcon: Icon(Icons.calendar_today),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2000),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );

                          if (pickedDate != null) {
                            dobTextControl.text =
                                "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                          }
                        },
                      ),

                      const SizedBox(height: 10),

                      Center(
                        child: Text(
                          'By continuing, you agree to\nTerms of Use and Privacy Policy.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            color: ColorContraints.orangeBase,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Sign Up Button
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            SignUpFun(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorContraints.orangeBase,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          child: Text(
                            'Sign Up',
                            style: TextStyle(
                              fontSize: 16,
                              color: ColorContraints.yellow,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Center(
                        child: Text(
                          'or sign up with',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Social Icons (Assets)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SocialIcons(
                            socialIconImag: "assets/images/gmail.png",
                          ),
                          SocialIcons(
                            socialIconImag: "assets/images/Facebook.png",
                          ),
                          SocialIcons(socialIconImag: "assets/images/mark.png"),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: 'Already have an account? ',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                            ),
                            children: [
                              TextSpan(
                                text: 'Log in',
                                style: TextStyle(
                                  color: ColorContraints.yellow,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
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
      ),
    );
  }
}
