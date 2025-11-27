// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_repository_impl.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(priceRepository)
const priceRepositoryProvider = PriceRepositoryProvider._();

final class PriceRepositoryProvider
    extends
        $FunctionalProvider<PriceRepository, PriceRepository, PriceRepository>
    with $Provider<PriceRepository> {
  const PriceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'priceRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$priceRepositoryHash();

  @$internal
  @override
  $ProviderElement<PriceRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PriceRepository create(Ref ref) {
    return priceRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PriceRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PriceRepository>(value),
    );
  }
}

String _$priceRepositoryHash() => r'de7d621837b8051586c4e5991044f2b7ef544b77';
