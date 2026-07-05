import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:foodapplication/utils/color_contraints.dart';
import 'package:flutter/services.dart';
import 'package:foodapplication/utils/font_contraints.dart';

class EditProfileScreen extends StatefulWidget {
  EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final user = FirebaseAuth.instance.currentUser;
  final TextEditingController nameTextControl = TextEditingController();
  final TextEditingController emailTextControl = TextEditingController();
  final TextEditingController mobTextControl = TextEditingController();
  final TextEditingController dobTextControl = TextEditingController();

  TextEditingController otpController = TextEditingController();

  String verificationId = "";
  bool otpSent = false;

  @override
  void initState() {
    super.initState();
    if (user != null) {
      // Prefill fields
      nameTextControl.text = user!.displayName ?? '';
      emailTextControl.text = user!.email ?? '';

      // Fetch Firestore data for dob and mobile
      FirebaseFirestore.instance.collection('users').doc(user!.uid).get().then((
        doc,
      ) {
        if (doc.exists) {
          dobTextControl.text = doc.data()?['dob'] ?? '';
          mobTextControl.text = doc.data()?['mobile'] ?? '';
          // If you want to update name & email from Firestore too:
          nameTextControl.text = doc.data()?['name'] ?? nameTextControl.text;
          emailTextControl.text = doc.data()?['email'] ?? emailTextControl.text;
        }
      });
    }
  }

  Future<void> updateProfile() async {
    if (user == null) return;

    try {
      // Update display name in Firebase Auth
      await user!.updateDisplayName(nameTextControl.text.trim());

      // Update email in Firebase Auth (requires re-auth if email changed)
      if (emailTextControl.text.trim() != user!.email) {
        await user!.verifyBeforeUpdateEmail(emailTextControl.text.trim());
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //     content: Text(
        //       'Verification email sent. Please check your inbox to verify.',
        //     ),
        //   ),
        // );
      }

      // Update Firestore document with all fields
      await FirebaseFirestore.instance.collection('users').doc(user!.uid).set({
        'name': nameTextControl.text.trim(),
        'email': emailTextControl.text.trim(),
        'dob': dobTextControl.text.trim(),
        'mobile': mobTextControl.text.trim(),
        'uid': user!.uid,
      }, SetOptions(merge: true));

      await user!.reload();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Profile updated successfully!')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error updating profile: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorContraints.yellowBase,
      appBar: AppBar(
        backgroundColor: ColorContraints.yellowBase,
        elevation: 0,
        centerTitle: true,

        title: Text(
          "My Profile",
          style: TextStyle(
            color: Colors.white,
            fontSize: FontContraints.titleScreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 40),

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
                    Row(mainAxisAlignment: MainAxisAlignment.spaceAround),
                    SizedBox(height: 20),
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

                    // DOB
                    SizedBox(height: 20),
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
                    SizedBox(height: 20),
                    Text(
                      'Mobile Number',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 8),

                    TextField(
                      controller: mobTextControl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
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

                    SizedBox(height: 50),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: updateProfile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorContraints.orangeBase,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        child: Text(
                          'Update Profile',
                          style: TextStyle(
                            fontSize: 16,
                            color: ColorContraints.yellow,
                          ),
                        ),
                      ),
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
