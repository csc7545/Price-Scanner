// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scan_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ScanViewModel)
const scanViewModelProvider = ScanViewModelProvider._();

final class ScanViewModelProvider
    extends $AsyncNotifierProvider<ScanViewModel, void> {
  const ScanViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scanViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scanViewModelHash();

  @$internal
  @override
  ScanViewModel create() => ScanViewModel();
}

String _$scanViewModelHash() => r'b7d2ffcf0ec2f5efb85a8e03875303f2c05b7126';

abstract class _$ScanViewModel extends $AsyncNotifier<void> {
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
