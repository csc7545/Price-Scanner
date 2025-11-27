import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/product_repository_impl.dart';

part 'scan_viewmodel.g.dart';

@riverpod
class ScanViewModel extends _$ScanViewModel {
  @override
  FutureOr<void> build() {
    // Initial state is void
  }

  Future<void> onBarcodeScanned(String barcode) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(productRepositoryProvider);
      final product = await repository.getProductByBarcode(barcode);
      if (product != null) {
        // Navigate to detail or handle existing product
        // For now just log or return
      } else {
        // Navigate to add new product
      }
    });
  }
}
