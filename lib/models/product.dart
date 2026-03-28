class Product {
  final String id;
  final String name;
  final double price;
  final String? imagePath;
  final String? description;
  final String category;
  final double modalPrice;
  final String? sku;
  final String? barcode;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.imagePath,
    this.description,
    required this.category,
    required this.modalPrice,
    this.sku,
    this.barcode,
  });
}
