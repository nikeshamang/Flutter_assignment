import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weatherapp/feature/login/controller/login_controller.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the LoginController instance
    final LoginController controller = Get.find<LoginController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Homepage'),
        backgroundColor: Colors.blueGrey.shade900,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await controller.logout();
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      backgroundColor: Colors.blueGrey.shade900,
      body: Center(
        child: Obx(() {
          final user = controller.firebaseUser.value;
          if (user == null) {
            return const Text(
              'No user logged in',
              style: TextStyle(color: Colors.white, fontSize: 18),
            );
          } else {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Welcome,',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.tealAccent.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  user.email ?? 'No Email',
                  style: const TextStyle(color: Colors.white, fontSize: 20),
                ),
              ],
            );
          }
        }),
      ),
    );
  }
}
