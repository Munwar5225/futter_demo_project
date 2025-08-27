import 'package:get/get.dart';
import 'package:my_app/routes/app_routes.dart';

class LoginViewModel extends GetxController {
  final email = ''.obs;
  final password = ''.obs;
  final isLoading = false.obs;


  Future<void> login() async {
    isLoading.value = true;
    try {
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
