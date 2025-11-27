import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/product_entity.dart';
import '../../data/repositories/product_repository_impl.dart';

part 'wishlist_viewmodel.g.dart';

@riverpod
class WishlistViewModel extends _$WishlistViewModel {
  @override
  FutureOr<List<ProductEntity>> build() async {
    // Placeholder for wishlist logic, currently just fetching all products
    final repository = ref.read(productRepositoryProvider);
    return repository.getAllProducts();
  }
}
