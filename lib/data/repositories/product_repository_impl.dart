import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/product_entity.dart';
import '../../domain/product_repository.dart';
import '../datasources/product_local_datasource.dart';
import '../mappers/product_mapper.dart';

part 'product_repository_impl.g.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource dataSource;

  ProductRepositoryImpl(this.dataSource);

  @override
  Future<List<ProductEntity>> getAllProducts() async {
    final products = await dataSource.getAllProducts();
    return products.map((p) => p.toEntity()).toList();
  }

  @override
  Future<ProductEntity?> getProductByBarcode(String barcode) async {
    final product = await dataSource.getProductByBarcode(barcode);
    return product?.toEntity();
  }

  @override
  Future<ProductEntity?> getProductById(String id) async {
    final product = await dataSource.getProductById(id);
    return product?.toEntity();
  }

  @override
  Future<void> saveProduct(ProductEntity product) async {
    await dataSource.saveProduct(product.toCompanion());
  }

  @override
  Future<void> deleteProduct(String id) async {
    await dataSource.deleteProduct(id);
  }
}

@riverpod
ProductRepository productRepository(Ref ref) {
  final dataSource = ref.watch(productLocalDataSourceProvider);
  return ProductRepositoryImpl(dataSource);
}
