import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/product_entity.dart';
import '../../data/repositories/product_repository_impl.dart';

part 'history_viewmodel.g.dart';

@riverpod
class HistoryViewModel extends _$HistoryViewModel {
  @override
  FutureOr<List<ProductEntity>> build() async {
    final repository = ref.read(productRepositoryProvider);
    return repository
        .getAllProducts(); // Assuming getAll returns history for now
  }
}
