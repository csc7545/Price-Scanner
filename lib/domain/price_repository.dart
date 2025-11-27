import 'price_entity.dart';

abstract class PriceRepository {
  Future<List<PriceEntity>> getPricesForProduct(String productId);
  Future<void> savePrice(PriceEntity price);
  Future<void> deletePrice(String id);
}
