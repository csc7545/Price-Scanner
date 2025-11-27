class PriceEntity {
  final String id;
  final String productId;
  final String storeName;
  final int price;
  final String? url;
  final DateTime createdAt;

  const PriceEntity({
    required this.id,
    required this.productId,
    required this.storeName,
    required this.price,
    this.url,
    required this.createdAt,
  });
}
