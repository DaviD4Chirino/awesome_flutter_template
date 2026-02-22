// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../language_switcher_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LanguageSwitcherViewmodel)
const languageSwitcherViewmodelProvider = LanguageSwitcherViewmodelProvider._();

final class LanguageSwitcherViewmodelProvider
    extends $NotifierProvider<LanguageSwitcherViewmodel, LanguageSettingModel> {
  const LanguageSwitcherViewmodelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'languageSwitcherViewmodelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$languageSwitcherViewmodelHash();

  @$internal
  @override
  LanguageSwitcherViewmodel create() => LanguageSwitcherViewmodel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LanguageSettingModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LanguageSettingModel>(value),
    );
  }
}

String _$languageSwitcherViewmodelHash() =>
    r'717332a2cd58f0ff961276bc02e3576441dcbd04';

abstract class _$LanguageSwitcherViewmodel
    extends $Notifier<LanguageSettingModel> {
  LanguageSettingModel build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<LanguageSettingModel, LanguageSettingModel>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LanguageSettingModel, LanguageSettingModel>,
              LanguageSettingModel,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
