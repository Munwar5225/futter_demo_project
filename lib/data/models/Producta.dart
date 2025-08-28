class Product {
  final int id;
  final String title;
  final String category;
  final double price;
  final double rating;
  final String brand;
  final String imageUrl;
  final String stock;
  final String description;

  Product({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.rating,
    required this.brand,
    required this.imageUrl,
    required this.stock,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: (json['title'] ?? "").toString(),
      category: (json['category'] ?? "").toString(),
      price: (json['price'] ?? 0).toDouble(),
      rating: (json['rating'] ?? 0).toDouble(),
      brand: (json['brand'] ?? "").toString(),
      stock: (json['stock'] ?? "").toString(),
      description: (json['description'] ?? "").toString(),

      // Safe image handling
      imageUrl: (json['images'] as List<dynamic>?)?.isNotEmpty == true
          ? (json['images'] as List<dynamic>)[0].toString()
          : "https://via.placeholder.com/100",
    );
  }
}
