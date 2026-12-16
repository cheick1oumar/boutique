class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final double rate;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.image,
    this.description = '',
    this.rate = 0,
  });

  /// JSON -> objet Dart (désérialisation)
  factory Product.fromJson(Map<String, dynamic> j) {
    final rating = j['rating'] as Map<String, dynamic>?;
    return Product(
      id: j['id'] as int,
      title: j['title'] as String? ?? '',
      price: (j['price'] as num).toDouble(),
      description: j['description'] as String? ?? '',
      category: j['category'] as String? ?? '',
      image: j['image'] as String? ?? '',
      rate: (rating?['rate'] as num?)?.toDouble() ?? 0,
    );
  }

  /// Objet Dart -> JSON (utilisé pour sauvegarder le panier)
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'price': price,
        'description': description,
        'category': category,
        'image': image,
        'rating': {'rate': rate},
      };
}
