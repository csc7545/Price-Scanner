import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../drift_database.dart';

part 'product_local_datasource.g.dart';

abstract class ProductLocalDataSource {
  Future<List<Product>> getAllProducts();
  Future<Product?> getProductByBarcode(String barcode);
  Future<Product?> getProductById(String id);
  Future<void> saveProduct(ProductsCompanion product);
  Future<void> deleteProduct(String id);
}

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  final AppDatabase db;

  ProductLocalDataSourceImpl(this.db);

  @override
  Future<List<Product>> getAllProducts() => db.select(db.products).get();

  @override
  Future<Product?> getProductByBarcode(String barcode) {
    return (db.select(
      db.products,
    )..where((tbl) => tbl.barcode.equals(barcode))).getSingleOrNull();
  }

  @override
  Future<Product?> getProductById(String id) {
    return (db.select(
      db.products,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  @override
  Future<void> saveProduct(ProductsCompanion product) {
    return db.into(db.products).insertOnConflictUpdate(product);
  }

  @override
  Future<void> deleteProduct(String id) {
    return (db.delete(db.products)..where((tbl) => tbl.id.equals(id))).go();
  }
}

@riverpod
ProductLocalDataSource productLocalDataSource(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return ProductLocalDataSourceImpl(db);
}
