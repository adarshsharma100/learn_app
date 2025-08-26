import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:learn_app/main.dart';

class FirebaseServices {
  final auth = FirebaseAuth.instance;
  final googleSignIn = GoogleSignIn();

  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleSignInAccount =
          await googleSignIn.signIn();
      if (googleSignInAccount == null) {
        print("Google Sign-In aborted by user");
        return null; // Return null if user cancels sign-in
      }

      final GoogleSignInAuthentication googleSignInAuthentication =
          await googleSignInAccount.authentication;
      if (googleSignInAuthentication.accessToken == null ||
          googleSignInAuthentication.idToken == null) {
        print("Google Sign-In failed: No access token or ID token received");
        return null; // Return null if authentication fails
      }

      final AuthCredential authCredential = GoogleAuthProvider.credential(
        accessToken: googleSignInAuthentication.accessToken,
        idToken: googleSignInAuthentication.idToken,
      );

      final UserCredential userCredential =
          await auth.signInWithCredential(authCredential);

      if (userCredential.user != null) {
        return userCredential;
      }
    } on FirebaseAuthException catch (e) {
      print("Firebase Auth Error: ${e.toString()}");
    }
    return null;
  }

  // for sign out
  Future<void> googleSignOut() async {
    await googleSignIn.signOut();
    await auth.signOut();
  }
}
