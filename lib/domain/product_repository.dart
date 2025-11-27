import 'product_entity.dart';

abstract class ProductRepository {
  Future<List<ProductEntity>> getAllProducts();
  Future<ProductEntity?> getProductByBarcode(String barcode);
  Future<ProductEntity?> getProductById(String id);
  Future<void> saveProduct(ProductEntity product);
  Future<void> deleteProduct(String id);
}
