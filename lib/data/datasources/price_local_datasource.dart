import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../drift_database.dart';

part 'price_local_datasource.g.dart';

abstract class PriceLocalDataSource {
  Future<List<Price>> getPricesForProduct(String productId);
  Future<void> savePrice(PricesCompanion price);
  Future<void> deletePrice(String id);
}

class PriceLocalDataSourceImpl implements PriceLocalDataSource {
  final AppDatabase db;

  PriceLocalDataSourceImpl(this.db);

  @override
  Future<List<Price>> getPricesForProduct(String productId) {
    return (db.select(
      db.prices,
    )..where((tbl) => tbl.productId.equals(productId))).get();
  }

  @override
  Future<void> savePrice(PricesCompanion price) {
    return db.into(db.prices).insertOnConflictUpdate(price);
  }

  @override
  Future<void> deletePrice(String id) {
    return (db.delete(db.prices)..where((tbl) => tbl.id.equals(id))).go();
  }
}

@riverpod
PriceLocalDataSource priceLocalDataSource(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return PriceLocalDataSourceImpl(db);
}
