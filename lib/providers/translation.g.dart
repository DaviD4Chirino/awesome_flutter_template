// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'translation.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(Translation)
const translationProvider = TranslationProvider._();

final class TranslationProvider extends $NotifierProvider<Translation, Locale> {
  const TranslationProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'translationProvider',
          isAutoDispose: false,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$translationHash();

  @$internal
  @override
  Translation create() => Translation();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Locale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Locale>(value),
    );
  }
}

String _$translationHash() => r'6752167784656d36b66fb4f27bb8d8fc36b11052';

abstract class _$Translation extends $Notifier<Locale> {
  Locale build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Locale, Locale>;
    final element = ref.element as $ClassProviderElement<
        AnyNotifier<Locale, Locale>, Locale, Object?, Object?>;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
