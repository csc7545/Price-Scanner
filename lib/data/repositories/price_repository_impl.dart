import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/price_entity.dart';
import '../../domain/price_repository.dart';
import '../datasources/price_local_datasource.dart';
import '../mappers/price_mapper.dart';

part 'price_repository_impl.g.dart';

class PriceRepositoryImpl implements PriceRepository {
  final PriceLocalDataSource dataSource;

  PriceRepositoryImpl(this.dataSource);

  @override
  Future<List<PriceEntity>> getPricesForProduct(String productId) async {
    final prices = await dataSource.getPricesForProduct(productId);
    return prices.map((p) => p.toEntity()).toList();
  }

  @override
  Future<void> savePrice(PriceEntity price) async {
    await dataSource.savePrice(price.toCompanion());
  }

  @override
  Future<void> deletePrice(String id) async {
    await dataSource.deletePrice(id);
  }
}

@riverpod
PriceRepository priceRepository(Ref ref) {
  final dataSource = ref.watch(priceLocalDataSourceProvider);
  return PriceRepositoryImpl(dataSource);
}
