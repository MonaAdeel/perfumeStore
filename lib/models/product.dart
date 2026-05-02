class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String category;

  bool isFavorite;
  int quantity;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
    this.isFavorite = false,
    this.quantity = 1,
  });
}
