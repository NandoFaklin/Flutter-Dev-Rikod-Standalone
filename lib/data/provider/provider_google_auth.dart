import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'dart:developer';

class GoogleAuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<GoogleAuthResult> signInForValidation() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        return GoogleAuthResult.error("Pengguna membatalkan login.");
      }

      // AMBIL DATA LANGSUNG DARI GoogleSignInAccount (Lebih stabil di mode Release)
      final String email = googleUser.email;
      final String displayName = googleUser.displayName ?? "User Google";

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Tetap lakukan sign in ke Firebase agar token valid
      await _firebaseAuth.signInWithCredential(credential);

      // Sign out agar session bersih, tapi data email & name sudah kita pegang di variabel
      await _googleSignIn.signOut();
      await _firebaseAuth.signOut();

      log("Google Auth Success: $email, $displayName");
      return GoogleAuthResult.success(email, displayName);
    } catch (e) {
      log("Error GoogleAuthService: $e");
      return GoogleAuthResult.error(e.toString());
    }
  }
}

class GoogleAuthResult {
  final String? email;
  final String? username;
  final bool isValid;
  final String? errorMessage;

  GoogleAuthResult({this.email, this.username, required this.isValid, this.errorMessage});

  factory GoogleAuthResult.success(String email, String username) =>
      GoogleAuthResult(email: email, isValid: true, username: username);
      
  factory GoogleAuthResult.error(String message) =>
      GoogleAuthResult(isValid: false, errorMessage: message);
}
