// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../language_setting_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LanguageSettingModel {

@LocaleListConverter() List<Locale> get supportedLocales; String get currentLocale;
/// Create a copy of LanguageSettingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LanguageSettingModelCopyWith<LanguageSettingModel> get copyWith => _$LanguageSettingModelCopyWithImpl<LanguageSettingModel>(this as LanguageSettingModel, _$identity);

  /// Serializes this LanguageSettingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LanguageSettingModel&&const DeepCollectionEquality().equals(other.supportedLocales, supportedLocales)&&(identical(other.currentLocale, currentLocale) || other.currentLocale == currentLocale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(supportedLocales),currentLocale);

@override
String toString() {
  return 'LanguageSettingModel(supportedLocales: $supportedLocales, currentLocale: $currentLocale)';
}


}

/// @nodoc
abstract mixin class $LanguageSettingModelCopyWith<$Res>  {
  factory $LanguageSettingModelCopyWith(LanguageSettingModel value, $Res Function(LanguageSettingModel) _then) = _$LanguageSettingModelCopyWithImpl;
@useResult
$Res call({
@LocaleListConverter() List<Locale> supportedLocales, String currentLocale
});




}
/// @nodoc
class _$LanguageSettingModelCopyWithImpl<$Res>
    implements $LanguageSettingModelCopyWith<$Res> {
  _$LanguageSettingModelCopyWithImpl(this._self, this._then);

  final LanguageSettingModel _self;
  final $Res Function(LanguageSettingModel) _then;

/// Create a copy of LanguageSettingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? supportedLocales = null,Object? currentLocale = null,}) {
  return _then(_self.copyWith(
supportedLocales: null == supportedLocales ? _self.supportedLocales : supportedLocales // ignore: cast_nullable_to_non_nullable
as List<Locale>,currentLocale: null == currentLocale ? _self.currentLocale : currentLocale // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LanguageSettingModel].
extension LanguageSettingModelPatterns on LanguageSettingModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LanguageSettingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LanguageSettingModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LanguageSettingModel value)  $default,){
final _that = this;
switch (_that) {
case _LanguageSettingModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LanguageSettingModel value)?  $default,){
final _that = this;
switch (_that) {
case _LanguageSettingModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@LocaleListConverter()  List<Locale> supportedLocales,  String currentLocale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LanguageSettingModel() when $default != null:
return $default(_that.supportedLocales,_that.currentLocale);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@LocaleListConverter()  List<Locale> supportedLocales,  String currentLocale)  $default,) {final _that = this;
switch (_that) {
case _LanguageSettingModel():
return $default(_that.supportedLocales,_that.currentLocale);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@LocaleListConverter()  List<Locale> supportedLocales,  String currentLocale)?  $default,) {final _that = this;
switch (_that) {
case _LanguageSettingModel() when $default != null:
return $default(_that.supportedLocales,_that.currentLocale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LanguageSettingModel implements LanguageSettingModel {
   _LanguageSettingModel({@LocaleListConverter() required final  List<Locale> supportedLocales, required this.currentLocale}): _supportedLocales = supportedLocales;
  factory _LanguageSettingModel.fromJson(Map<String, dynamic> json) => _$LanguageSettingModelFromJson(json);

 final  List<Locale> _supportedLocales;
@override@LocaleListConverter() List<Locale> get supportedLocales {
  if (_supportedLocales is EqualUnmodifiableListView) return _supportedLocales;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_supportedLocales);
}

@override final  String currentLocale;

/// Create a copy of LanguageSettingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LanguageSettingModelCopyWith<_LanguageSettingModel> get copyWith => __$LanguageSettingModelCopyWithImpl<_LanguageSettingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LanguageSettingModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LanguageSettingModel&&const DeepCollectionEquality().equals(other._supportedLocales, _supportedLocales)&&(identical(other.currentLocale, currentLocale) || other.currentLocale == currentLocale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_supportedLocales),currentLocale);

@override
String toString() {
  return 'LanguageSettingModel(supportedLocales: $supportedLocales, currentLocale: $currentLocale)';
}


}

/// @nodoc
abstract mixin class _$LanguageSettingModelCopyWith<$Res> implements $LanguageSettingModelCopyWith<$Res> {
  factory _$LanguageSettingModelCopyWith(_LanguageSettingModel value, $Res Function(_LanguageSettingModel) _then) = __$LanguageSettingModelCopyWithImpl;
@override @useResult
$Res call({
@LocaleListConverter() List<Locale> supportedLocales, String currentLocale
});




}
/// @nodoc
class __$LanguageSettingModelCopyWithImpl<$Res>
    implements _$LanguageSettingModelCopyWith<$Res> {
  __$LanguageSettingModelCopyWithImpl(this._self, this._then);

  final _LanguageSettingModel _self;
  final $Res Function(_LanguageSettingModel) _then;

/// Create a copy of LanguageSettingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? supportedLocales = null,Object? currentLocale = null,}) {
  return _then(_LanguageSettingModel(
supportedLocales: null == supportedLocales ? _self._supportedLocales : supportedLocales // ignore: cast_nullable_to_non_nullable
as List<Locale>,currentLocale: null == currentLocale ? _self.currentLocale : currentLocale // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
