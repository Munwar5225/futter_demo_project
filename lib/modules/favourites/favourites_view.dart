import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../products/product_viewmodel.dart';
import 'favouriteCard.dart';
import 'favouritesController.dart';

class FavoritesScreen extends StatelessWidget {
  final controller = Get.put(FavoritesController()); // ensure ViewModel is available
  final ProductsViewModel controller2 = Get.put(ProductsViewModel());



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        // 🔎 Search Bar
        TextField(
        decoration: InputDecoration(
        hintText: "Search products...",
          prefixIcon: const Icon(Icons.search),
          border:
          OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onChanged: (value) => controller.searchQuery.value = value,
      ),
      const SizedBox(height: 10),
            // 📊 Product counte
            Obx(() => Text(
              "${controller.filteredFavorites.length} result found",
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold),
            )),
            const SizedBox(height: 10),

      Expanded(child:
      Obx(() {
        if (controller.filteredFavorites.isEmpty) {
          return const Center(child: Text("No favorites yet."));
        }
        return ListView.builder(
          itemCount: controller.filteredFavorites.length,
          itemBuilder: (context, index) {
            final product = controller.filteredFavorites[index];
            return FavoriteProductCard(product: product);

          },
        );
      }),
      )
    ],
    )));

  }
}
