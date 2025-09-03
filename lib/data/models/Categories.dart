class Categories {
  final String slug;
  final String name;
  final String url;

  Categories({
    required this.slug,
    required this.name,
    required this.url,
  });

  factory Categories.fromJson(Map<String, dynamic> json) {
    return Categories(
      slug: (json['slug'] ?? "").toString(),
      name: (json['name'] ?? "").toString(),
      url: (json['url'] ?? "https://via.placeholder.com/150").toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'url': url,
    };
  }
}
