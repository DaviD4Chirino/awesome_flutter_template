// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../home_vm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomeViewModel)
const homeViewModelProvider = HomeViewModelProvider._();

final class HomeViewModelProvider
    extends $NotifierProvider<HomeViewModel, HomeModel> {
  const HomeViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeViewModelHash();

  @$internal
  @override
  HomeViewModel create() => HomeViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeModel>(value),
    );
  }
}

String _$homeViewModelHash() => r'5f399b088ceeb6ee542e859b6c1ee070a2052ebf';

abstract class _$HomeViewModel extends $Notifier<HomeModel> {
  HomeModel build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<HomeModel, HomeModel>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HomeModel, HomeModel>,
              HomeModel,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
