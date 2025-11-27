class ProductEntity {
  final String id;
  final String barcode;
  final String name;
  final String? brand;
  final String? category;
  final String? image;
  final DateTime createdAt;

  const ProductEntity({
    required this.id,
    required this.barcode,
    required this.name,
    this.brand,
    this.category,
    this.image,
    required this.createdAt,
  });
}
