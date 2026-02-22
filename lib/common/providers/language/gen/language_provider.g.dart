// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../language_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LanguageNotifier)
const languageProvider = LanguageNotifierProvider._();

final class LanguageNotifierProvider
    extends $NotifierProvider<LanguageNotifier, LanguageSettingModel> {
  const LanguageNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'languageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$languageNotifierHash();

  @$internal
  @override
  LanguageNotifier create() => LanguageNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LanguageSettingModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LanguageSettingModel>(value),
    );
  }
}

String _$languageNotifierHash() => r'be7205c0902dc9b349e2d042df9821aec60074f3';

abstract class _$LanguageNotifier extends $Notifier<LanguageSettingModel> {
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
