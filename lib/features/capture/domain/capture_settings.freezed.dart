// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'capture_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CaptureSettings {

 CapturePopupMode get popupMode;/// Показывать короткое «Записано», когда место знакомое.
 bool get showRecordedToast;
/// Create a copy of CaptureSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptureSettingsCopyWith<CaptureSettings> get copyWith => _$CaptureSettingsCopyWithImpl<CaptureSettings>(this as CaptureSettings, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptureSettings&&(identical(other.popupMode, popupMode) || other.popupMode == popupMode)&&(identical(other.showRecordedToast, showRecordedToast) || other.showRecordedToast == showRecordedToast));
}


@override
int get hashCode => Object.hash(runtimeType,popupMode,showRecordedToast);

@override
String toString() {
  return 'CaptureSettings(popupMode: $popupMode, showRecordedToast: $showRecordedToast)';
}


}

/// @nodoc
abstract mixin class $CaptureSettingsCopyWith<$Res>  {
  factory $CaptureSettingsCopyWith(CaptureSettings value, $Res Function(CaptureSettings) _then) = _$CaptureSettingsCopyWithImpl;
@useResult
$Res call({
 CapturePopupMode popupMode, bool showRecordedToast
});




}
/// @nodoc
class _$CaptureSettingsCopyWithImpl<$Res>
    implements $CaptureSettingsCopyWith<$Res> {
  _$CaptureSettingsCopyWithImpl(this._self, this._then);

  final CaptureSettings _self;
  final $Res Function(CaptureSettings) _then;

/// Create a copy of CaptureSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? popupMode = null,Object? showRecordedToast = null,}) {
  return _then(_self.copyWith(
popupMode: null == popupMode ? _self.popupMode : popupMode // ignore: cast_nullable_to_non_nullable
as CapturePopupMode,showRecordedToast: null == showRecordedToast ? _self.showRecordedToast : showRecordedToast // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CaptureSettings].
extension CaptureSettingsPatterns on CaptureSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CaptureSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CaptureSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CaptureSettings value)  $default,){
final _that = this;
switch (_that) {
case _CaptureSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CaptureSettings value)?  $default,){
final _that = this;
switch (_that) {
case _CaptureSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CapturePopupMode popupMode,  bool showRecordedToast)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptureSettings() when $default != null:
return $default(_that.popupMode,_that.showRecordedToast);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CapturePopupMode popupMode,  bool showRecordedToast)  $default,) {final _that = this;
switch (_that) {
case _CaptureSettings():
return $default(_that.popupMode,_that.showRecordedToast);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CapturePopupMode popupMode,  bool showRecordedToast)?  $default,) {final _that = this;
switch (_that) {
case _CaptureSettings() when $default != null:
return $default(_that.popupMode,_that.showRecordedToast);case _:
  return null;

}
}

}

/// @nodoc


class _CaptureSettings implements CaptureSettings {
  const _CaptureSettings({this.popupMode = CapturePopupMode.snippet, this.showRecordedToast = true});
  

@override@JsonKey() final  CapturePopupMode popupMode;
/// Показывать короткое «Записано», когда место знакомое.
@override@JsonKey() final  bool showRecordedToast;

/// Create a copy of CaptureSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptureSettingsCopyWith<_CaptureSettings> get copyWith => __$CaptureSettingsCopyWithImpl<_CaptureSettings>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptureSettings&&(identical(other.popupMode, popupMode) || other.popupMode == popupMode)&&(identical(other.showRecordedToast, showRecordedToast) || other.showRecordedToast == showRecordedToast));
}


@override
int get hashCode => Object.hash(runtimeType,popupMode,showRecordedToast);

@override
String toString() {
  return 'CaptureSettings(popupMode: $popupMode, showRecordedToast: $showRecordedToast)';
}


}

/// @nodoc
abstract mixin class _$CaptureSettingsCopyWith<$Res> implements $CaptureSettingsCopyWith<$Res> {
  factory _$CaptureSettingsCopyWith(_CaptureSettings value, $Res Function(_CaptureSettings) _then) = __$CaptureSettingsCopyWithImpl;
@override @useResult
$Res call({
 CapturePopupMode popupMode, bool showRecordedToast
});




}
/// @nodoc
class __$CaptureSettingsCopyWithImpl<$Res>
    implements _$CaptureSettingsCopyWith<$Res> {
  __$CaptureSettingsCopyWithImpl(this._self, this._then);

  final _CaptureSettings _self;
  final $Res Function(_CaptureSettings) _then;

/// Create a copy of CaptureSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? popupMode = null,Object? showRecordedToast = null,}) {
  return _then(_CaptureSettings(
popupMode: null == popupMode ? _self.popupMode : popupMode // ignore: cast_nullable_to_non_nullable
as CapturePopupMode,showRecordedToast: null == showRecordedToast ? _self.showRecordedToast : showRecordedToast // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
