// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_local_datasource.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(priceLocalDataSource)
const priceLocalDataSourceProvider = PriceLocalDataSourceProvider._();

final class PriceLocalDataSourceProvider
    extends
        $FunctionalProvider<
          PriceLocalDataSource,
          PriceLocalDataSource,
          PriceLocalDataSource
        >
    with $Provider<PriceLocalDataSource> {
  const PriceLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'priceLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$priceLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<PriceLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PriceLocalDataSource create(Ref ref) {
    return priceLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PriceLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PriceLocalDataSource>(value),
    );
  }
}

String _$priceLocalDataSourceHash() =>
    r'71c10c10a82f919e7374a0ff9bbe5d4b349d8b77';
