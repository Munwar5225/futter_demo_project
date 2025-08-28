import 'package:flutter/material.dart';
import '../../data/models/Producta.dart';
import '../../helpers/DetailRow.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    Row buildRatingStars(double rating) {
      int fullStars = rating.floor();
      bool hasHalfStar = (rating - fullStars) >= 0.5;
      int emptyStars = 5 - fullStars - (hasHalfStar ? 1 : 0);

      List<Widget> stars = [];
      for (int i = 0; i < fullStars; i++) {
        stars.add(const Icon(Icons.star, color: Colors.amber, size: 18));
      }
      if (hasHalfStar) {
        stars.add(const Icon(Icons.star_half, color: Colors.amber, size: 18));
      }
      for (int i = 0; i < emptyStars; i++) {
        stars.add(const Icon(Icons.star_border, color: Colors.amber, size: 18));
      }
      return Row(children: stars);
    }
    return Scaffold(
      appBar: AppBar(title: Text("Product Details",style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(product.imageUrl, height: 250, fit: BoxFit.contain),
            ),
            const SizedBox(height: 16),
            // Name and Price in same row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Product Title
                Expanded(
                  child: Text(
                    "Product Details:",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Row(
                  children: [
                    const SizedBox(width: 8), // spacing between price and heart
                    IconButton(
                      icon: const Icon(
                        Icons.favorite_border, // use Icons.favorite if filled
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        // TODO: Handle wishlist/favorite action
                      },
                    ),
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DetailRow(label: "Name", value: product.title),
                DetailRow(label: "Price", value: "\$${product.price.toStringAsFixed(2)}"),
                DetailRow(
                  label: "Rating",
                  value: Row(
                    children: [
                      Text(product.rating.toStringAsFixed(1)),
                      const SizedBox(width: 6),
                      buildRatingStars(product.rating),
                    ],
                  ),
                ),                DetailRow(label: "Brand", value: product.brand),
                DetailRow(label: "Category", value: product.category),
                DetailRow(label: "Stock", value: product.stock.toString()),
                DetailRow(label: "Description", value: product.description),
              ],
            )


          ],
        ),
      ),
    );
  }
}
