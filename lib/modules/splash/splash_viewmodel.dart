import 'package:get/get.dart';

class SplashViewmodel extends GetxController {
  final username = 'Guest'.obs;

  @override
  void onInit() {
    super.onInit();
    username.value = "Sumera Gul"; // Placeholder
  }
}
