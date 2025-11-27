import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../domain/price_entity.dart';
import '../../data/repositories/price_repository_impl.dart';

part 'price_add_viewmodel.g.dart';

@riverpod
class PriceAddViewModel extends _$PriceAddViewModel {
  @override
  FutureOr<void> build() {}

  Future<void> addPrice({
    required String productId,
    required String storeName,
    required int price,
    String? url,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(priceRepositoryProvider);
      final newPrice = PriceEntity(
        id: const Uuid().v4(),
        productId: productId,
        storeName: storeName,
        price: price,
        url: url,
        createdAt: DateTime.now(),
      );
      await repository.savePrice(newPrice);
    });
  }
}
