import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/product_entity.dart';
import '../../data/repositories/product_repository_impl.dart';

part 'product_detail_viewmodel.g.dart';

@riverpod
class ProductDetailViewModel extends _$ProductDetailViewModel {
  @override
  FutureOr<ProductEntity?> build(String productId) async {
    final repository = ref.read(productRepositoryProvider);
    return repository.getProductById(productId);
  }

  Future<void> deleteProduct() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(productRepositoryProvider);
      await repository.deleteProduct(productId);
      return null;
    });
  }
}
