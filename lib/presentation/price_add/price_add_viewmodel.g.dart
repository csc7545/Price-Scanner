// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_add_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PriceAddViewModel)
const priceAddViewModelProvider = PriceAddViewModelProvider._();

final class PriceAddViewModelProvider
    extends $AsyncNotifierProvider<PriceAddViewModel, void> {
  const PriceAddViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'priceAddViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$priceAddViewModelHash();

  @$internal
  @override
  PriceAddViewModel create() => PriceAddViewModel();
}

String _$priceAddViewModelHash() => r'adff00a83c0d48cc53aa62caafbf734cda9e46ec';

abstract class _$PriceAddViewModel extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
