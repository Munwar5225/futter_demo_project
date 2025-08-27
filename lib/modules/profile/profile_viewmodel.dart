import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ProfileViewmodel extends GetxController {
  final username = 'Guest'.obs;

  @override
  void onInit() {
    super.onInit();
    username.value = "Munwar Lal"; // Placeholder
  }
}
