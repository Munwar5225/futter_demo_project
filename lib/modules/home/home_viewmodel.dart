import 'package:get/get.dart';

class HomeViewModel extends GetxController {
  final username = 'Guest'.obs;

  @override
  void onInit() {
    super.onInit();
    username.value = "Munwar Lal"; // Placeholder
  }
}
