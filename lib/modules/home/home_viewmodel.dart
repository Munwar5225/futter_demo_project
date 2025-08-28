import 'package:get/get.dart';

class HomeViewModel extends GetxController {
  final username = 'Guest'.obs;
  var selectedIndex = 0.obs;

  // Labels for each tab
  final List<String> tabLabels = [
    "Products",
    "Categories",
    "Favourites",
    "Profile",
  ];

  @override
  void onInit() {
    super.onInit();
    username.value = "Sumera Gul"; // Placeholder
  }

  void changeTab(int index) {
    selectedIndex.value = index;
  }

  // computed property for current screen label
  String get currentLabel => tabLabels[selectedIndex.value];
}
