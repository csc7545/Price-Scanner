import 'package:drift/drift.dart';
import '../../domain/product_entity.dart';
import '../drift_database.dart';

extension ProductMapper on Product {
  ProductEntity toEntity() {
    return ProductEntity(
      id: id,
      barcode: barcode,
      name: name,
      brand: brand,
      category: category,
      image: image,
      createdAt: createdAt,
    );
  }
}

extension ProductEntityMapper on ProductEntity {
  ProductsCompanion toCompanion() {
    return ProductsCompanion(
      id: Value(id),
      barcode: Value(barcode),
      name: Value(name),
      brand: Value(brand),
      category: Value(category),
      image: Value(image),
      createdAt: Value(createdAt),
    );
  }
}
