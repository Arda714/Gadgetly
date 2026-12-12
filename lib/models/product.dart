class Product {
  final int id;
  final String name;
  final String subtitle;
  final double price;
  final String image;
  final String description;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.image,
    required this.description,
    required this.specs,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      subtitle: json['subtitle'] as String,
      price: (json['price'] as num).toDouble(),
      image: json['image'] as String,
      description: json['description'] as String,
      specs: Map<String, String>.from(json['specs'] as Map),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'subtitle': subtitle,
    'price': price,
    'image': image,
    'description': description,
    'specs': specs,
  };
}
