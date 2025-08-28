import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:my_app/core/bindings/app_binding.dart';
import 'package:my_app/routes/app_routes.dart';

void main() {
  runApp(GetMaterialApp(
    debugShowCheckedModeBanner: false,
    initialBinding: AppBinding(),
    initialRoute: AppRoutes.splash,
    getPages: AppRoutes.routes,
  ));
}

