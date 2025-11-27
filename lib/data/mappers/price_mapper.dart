import 'package:drift/drift.dart';
import '../../domain/price_entity.dart';
import '../drift_database.dart';

extension PriceMapper on Price {
  PriceEntity toEntity() {
    return PriceEntity(
      id: id,
      productId: productId,
      storeName: storeName,
      price: price,
      url: url,
      createdAt: createdAt,
    );
  }
}

extension PriceEntityMapper on PriceEntity {
  PricesCompanion toCompanion() {
    return PricesCompanion(
      id: Value(id),
      productId: Value(productId),
      storeName: Value(storeName),
      price: Value(price),
      url: Value(url),
      createdAt: Value(createdAt),
    );
  }
}
