import 'package:firebase_auth/firebase_auth.dart';

FirebaseAuth _auth = FirebaseAuth.instance;

void sendOTP(String phoneNumber, context) async {
  await _auth.verifyPhoneNumber(
    phoneNumber: phoneNumber, // +91XXXXXXXXXX
    timeout: const Duration(seconds: 60),
    verificationCompleted: (PhoneAuthCredential credential) async {
      // Auto verification (Android)
      await _auth.signInWithCredential(credential);
    },
    verificationFailed: (FirebaseAuthException e) {
      print("Error: ${e.message}");
    },
    codeSent: (String verificationId, int? resendToken) {
      print("OTP Sent");
      // Save verificationId for later use
    },
    codeAutoRetrievalTimeout: (String verificationId) {
      print("Timeout");
    },
  );
}

void verifyOTP(String verificationId, String smsCode) async {
  PhoneAuthCredential credential = PhoneAuthProvider.credential(
    verificationId: verificationId,
    smsCode: smsCode,
  );

  await _auth.signInWithCredential(credential);
  print("Phone number verified");
}
