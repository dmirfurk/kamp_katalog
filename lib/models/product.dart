class Product {
  final int id;
  final String name;
  final String category;
  final double price;
  final String tagline;
  final String description;
  final String image;
  final Map<String, String> specs;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.tagline,
    required this.description,
    required this.image,
    required this.specs,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      price: (json['price'] as num).toDouble(),
      tagline: json['tagline'],
      description: json['description'],
      image: json['image'],
      specs: Map<String, String>.from(json['specs']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'tagline': tagline,
      'description': description,
      'image': image,
      'specs': specs,
    };
  }
}
