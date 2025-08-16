import 'package:e_book/Config/Messages.dart';
import 'package:e_book/Pages/Homepage/HomePage.dart';
import 'package:e_book/Pages/WelcomePage/WelcomePage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthController extends GetxController {
  RxBool isLoading = false.obs;

  final auth = FirebaseAuth.instance;

  // Initialize GoogleSignIn with the clientId for web
  final GoogleSignIn googleSignIn = GoogleSignIn(
    clientId: '504331264262-llthavc31jfukdjb4obom55jg1h920gr.apps.googleusercontent.com',
 // Replace with your actual clientId from Firebase Console
  );

  void loginWithEmail() async {
    isLoading.value = true;
    try {
      // Use the initialized googleSignIn object
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );
      await auth.signInWithCredential(credential);
      successMessage('Login Success');
      Get.offAll(const HomePage());
    } catch (ex) {
      print(ex);
      errorMessage("Error ! Try Again");
    }
    isLoading.value = false;
  }

  void signout() async {
    await auth.signOut();
    successMessage('Logout');
    Get.offAll(const WelcomePage());
  }
}
