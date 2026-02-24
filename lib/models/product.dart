class Product {
  final String name;
  final String description;
  final double price;
  final String image;
  final String unit;
  final double rating;

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.unit,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] as String,
      description: json['description'] as String,
      price: json['price'].toDouble(),
      image: json['image'] as String,
      unit: json['unit'] as String ,
      rating: json['rating'].toDouble(),
    );
  }
}