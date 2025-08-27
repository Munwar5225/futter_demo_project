import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/modules/home/home_viewmodel.dart';
import 'package:my_app/routes/app_routes.dart';

class HomeView extends StatelessWidget {
  final controller = Get.find<HomeViewModel>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Obx(() => Text('Welcome ${controller.username.value}'))),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => Get.toNamed(AppRoutes.profile),
              child: Text("Go to Profile"),
            ),
          ],
        ),
      ),
    );
  }
}
