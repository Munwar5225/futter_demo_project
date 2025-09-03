import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/modules/categories/categores_view.dart';
import 'package:my_app/modules/home/home_viewmodel.dart';
import 'package:my_app/routes/app_routes.dart';

import '../../data/models/Categories.dart';
import '../../data/models/Producta.dart';
import '../favourites/favourites_view.dart';
import '../products/product_vieew.dart';

class HomeView extends StatelessWidget {
  final controller = Get.put(HomeViewModel()); // ensure ViewModel is available

  HomeView({super.key});

  final List<Widget> _pages = [
    ProductsScreen(), // now uses GetX ViewModel
    CategoriesScreen(),
    FavoritesScreen()

  ];

  @override
  Widget build(BuildContext context) {

    return Obx(() => Scaffold(
      appBar: AppBar(title: Text('${controller.currentLabel}')),
      body: IndexedStack(
        index: controller.selectedIndex.value,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: controller.selectedIndex.value,
        onTap: (index) {
          controller.changeTab(index);
          // if profile tab clicked, navigate via routes (optional)
          if (index == 3) {
            Get.toNamed(AppRoutes.profile);
          }
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag), label: "Products"),
          BottomNavigationBarItem(
              icon: Icon(Icons.category), label: "Categories"),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: "Favourites"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    ));
  }
}
