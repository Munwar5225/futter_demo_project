import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/modules/login/login_viewmodel.dart';

class LoginView extends StatelessWidget {
  final controller = Get.find<LoginViewModel>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              onChanged: (val) => controller.email.value = val,
              decoration: InputDecoration(labelText: 'Email'),
            ),
            TextField(
              onChanged: (val) => controller.password.value = val,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            Obx(() => controller.isLoading.value
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: controller.login,
                    child: Text('Login'),
                  )),
          ],
        ),
      ),
    );
  }
}
