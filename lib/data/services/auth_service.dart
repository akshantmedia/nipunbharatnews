import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<void> signInWithEmail(String email, String password) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signUpWithEmail(String email, String password) async {
    final UserCredential cred =
        await _auth.createUserWithEmailAndPassword(email: email, password: password);
    await _upsertProfile(cred.user);
  }

  Future<void> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) return;
    final GoogleSignInAuthentication auth = await googleUser.authentication;

    final AuthCredential credential = GoogleAuthProvider.credential(
      accessToken: auth.accessToken,
      idToken: auth.idToken,
    );

    final UserCredential cred = await _auth.signInWithCredential(credential);
    await _upsertProfile(cred.user);
  }

  Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required void Function(String verificationId) codeSent,
  }) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (_) {},
      codeSent: (String verificationId, int? _) => codeSent(verificationId),
      codeAutoRetrievalTimeout: (_) {},
    );
  }

  Future<void> signInWithOtp(String verificationId, String otp) async {
    final PhoneAuthCredential credential =
        PhoneAuthProvider.credential(verificationId: verificationId, smsCode: otp);
    final UserCredential cred = await _auth.signInWithCredential(credential);
    await _upsertProfile(cred.user);
  }

  Future<void> logout() => _auth.signOut();

  Future<void> _upsertProfile(User? user) async {
    if (user == null) return;
    await _firestore.collection('users').doc(user.uid).set(
      <String, dynamic>{
        'uid': user.uid,
        'email': user.email,
        'phoneNumber': user.phoneNumber,
        'displayName': user.displayName,
        'updatedAt': DateTime.now().toIso8601String(),
      },
      SetOptions(merge: true),
    );
  }
}
