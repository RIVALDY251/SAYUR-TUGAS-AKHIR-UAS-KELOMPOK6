class Product {
  final String id;
  final String name;
  final String unit; // e.g. 1kg, 500g, 1 pack
  final double price;
  final double rating; // 0-5
  final List<String> images; // multiple images for carousel
  final String description;
  final bool isFavorite;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.unit,
    required this.price,
    required this.rating,
    required this.images,
    required this.description,
    required this.category,
    this.isFavorite = false,
  });
}


