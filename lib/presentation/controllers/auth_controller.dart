import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthController extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? user;
  bool loading = false;

  void listenAuthChanges() {
    _auth.authStateChanges().listen((event) {
      user = event;
      notifyListeners();
    });
  }

  Future<void> signInWithEmail(String email, String password) async {
    loading = true;
    notifyListeners();
    await _auth.signInWithEmailAndPassword(email: email, password: password);
    loading = false;
    notifyListeners();
  }

  Future<void> signUpWithEmail(String email, String password) async {
    loading = true;
    notifyListeners();
    await _auth.createUserWithEmailAndPassword(email: email, password: password);
    loading = false;
    notifyListeners();
  }

  Future<void> signInWithGoogle() async {
    final googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) return;
    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    await _auth.signInWithCredential(credential);
  }

  // For production, wire this with Firebase PhoneAuthProvider and verification flow.
  Future<void> signInWithOtpPlaceholder() async {}

  Future<void> logout() => _auth.signOut();
}
