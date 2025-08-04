import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import 'package:weatherapp/feature/login/login_screen.dart';
import 'package:weatherapp/feature/weather/weather_page.dart';

class LoginController extends GetxController {
  final FirebaseAuth auth = FirebaseAuth.instance;
  
  late Rx<User?> firebaseUser;

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  @override
  void onReady() {
    super.onReady();
    firebaseUser = Rx<User?>(auth.currentUser);
    firebaseUser.bindStream(auth.userChanges());
    // Removed auth state navigation for manual control
  }

  Future<void> register(String email, String password) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      Get.snackbar(
        "Success",
        "Account created successfully. Please login.",
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
      await Future.delayed(const Duration(seconds: 2));
      Get.offAll(() => const LoginPage());
    } on FirebaseAuthException catch (e) {
      errorMessage.value = e.message ?? "Registration failed";
      Get.snackbar("Error", errorMessage.value);
    } catch (e) {
      errorMessage.value = "An unexpected error occurred";
      Get.snackbar("Error", errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      Get.snackbar(
        "Success",
        "Login successful",
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
      await Future.delayed(const Duration(seconds: 2));
      Get.offAll(() =>  WeatherPage());
    } on FirebaseAuthException catch (e) {
      errorMessage.value = e.message ?? "Login failed";
      Get.snackbar("Error", errorMessage.value);
    } catch (e) {
      errorMessage.value = "An unexpected error occurred";
      Get.snackbar("Error", errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await auth.signOut();
    Get.snackbar("Logged Out", "You have been logged out");
    Get.offAll(() => const LoginPage());
  }
}
