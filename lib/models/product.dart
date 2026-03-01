class Product {
  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final String brand;
  final double rating;
  final int reviews;
  final int price; // in Rupiah/Currency
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.brand,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.stock,
  });
}
