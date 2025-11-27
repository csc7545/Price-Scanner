// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_detail_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductDetailViewModel)
const productDetailViewModelProvider = ProductDetailViewModelFamily._();

final class ProductDetailViewModelProvider
    extends $AsyncNotifierProvider<ProductDetailViewModel, ProductEntity?> {
  const ProductDetailViewModelProvider._({
    required ProductDetailViewModelFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'productDetailViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productDetailViewModelHash();

  @override
  String toString() {
    return r'productDetailViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ProductDetailViewModel create() => ProductDetailViewModel();

  @override
  bool operator ==(Object other) {
    return other is ProductDetailViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productDetailViewModelHash() =>
    r'2d7eb8743c8e859f1b5d46e4cac1716a56ca1add';

final class ProductDetailViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          ProductDetailViewModel,
          AsyncValue<ProductEntity?>,
          ProductEntity?,
          FutureOr<ProductEntity?>,
          String
        > {
  const ProductDetailViewModelFamily._()
    : super(
        retry: null,
        name: r'productDetailViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProductDetailViewModelProvider call(String productId) =>
      ProductDetailViewModelProvider._(argument: productId, from: this);

  @override
  String toString() => r'productDetailViewModelProvider';
}

abstract class _$ProductDetailViewModel extends $AsyncNotifier<ProductEntity?> {
  late final _$args = ref.$arg as String;
  String get productId => _$args;

  FutureOr<ProductEntity?> build(String productId);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<AsyncValue<ProductEntity?>, ProductEntity?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ProductEntity?>, ProductEntity?>,
              AsyncValue<ProductEntity?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
