import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Import Get package
import 'package:weatherapp/feature/login/controller/login_controller.dart'; // Import your controller
import 'package:weatherapp/feature/register/register_screen.dart';
import 'package:weatherapp/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Put LoginController here once before runApp
  Get.put(LoginController());

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(
      home: RegisterPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
