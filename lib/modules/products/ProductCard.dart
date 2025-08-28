import 'package:flutter/material.dart';
import 'package:my_app/modules/products/productDetailScreen.dart';
import '../../data/models/Producta.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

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

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Full-width product image
              SizedBox(
                width: double.infinity,
                height: 200,
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.contain, // avoids clipping
                ),
              ),
              const SizedBox(height: 12),

              // Name and Price in same row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      product.title,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    "\$${product.price.toStringAsFixed(2)}",
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Rating
              Row(
                children: [
                  Text(product.rating.toString(),
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold)),
                  buildRatingStars(product.rating),
                ],
              ),
              const SizedBox(height: 6),

              // Company & Category
              Text(" ${product.brand}",
                  style: const TextStyle(fontSize: 14, color: Colors.grey)),
              Text(" ${product.category}",
                  style: const TextStyle(fontSize: 14, color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}
