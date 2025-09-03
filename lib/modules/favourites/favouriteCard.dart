import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/Producta.dart';
import 'favouritesController.dart';

class FavoriteProductCard extends StatelessWidget {
  final Product product;
  const FavoriteProductCard({super.key, required this.product});


  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FavoritesController()); // ensure ViewModel is available


    Row buildRatingStars(double rating) {
      int fullStars = rating.floor();
      bool hasHalfStar = (rating - fullStars) >= 0.5;
      int emptyStars = 5 - fullStars - (hasHalfStar ? 1 : 0);

      List<Widget> stars = [];
      for (int i = 0; i < fullStars; i++) {
        stars.add(const Icon(Icons.star, color: Colors.amber, size: 16));
      }
      if (hasHalfStar) {
        stars.add(const Icon(Icons.star_half, color: Colors.amber, size: 16));
      }
      for (int i = 0; i < emptyStars; i++) {
        stars.add(const Icon(Icons.star_border, color: Colors.amber, size: 16));
      }
      return Row(children: stars);
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // Product Image
            ClipOval(
              child: Image.network(
                product.imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),

            // Title + Rating
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "\$${product.price.toStringAsFixed(2)}",
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                  const SizedBox(height: 4),

                  Row(
                    children: [
                      Text(product.rating.toStringAsFixed(1),
                          style: const TextStyle(fontSize: 14)),
                      const SizedBox(width: 6),
                      buildRatingStars(product.rating),
                    ],
                  ),
                ],
              ),
            ),

            // Favorite Icon
            Obx(() {
              bool isFav = controller.isFavorite(product);
              return IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : Colors.grey,
                ),
                onPressed: () {
                  controller.toggleFavorite(product);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
