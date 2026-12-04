// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_lock_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppLockState {

/// Блокировка включена в настройках.
 bool get enabled;/// Показан экран блокировки.
 bool get locked;/// Приложение в фоне или неактивно — содержимое под заглушкой.
 bool get obscured;/// Идёт системная проверка.
 bool get authenticating; DeviceUnlockKind get kind;/// Растёт, когда экран блокировки должен сам попросить проверку
/// (вернулись из фона и снова закрыто).
 int get prompt; AppLockNotice? get notice;
/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockStateCopyWith<AppLockState> get copyWith => _$AppLockStateCopyWithImpl<AppLockState>(this as AppLockState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockState&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.locked, locked) || other.locked == locked)&&(identical(other.obscured, obscured) || other.obscured == obscured)&&(identical(other.authenticating, authenticating) || other.authenticating == authenticating)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode => Object.hash(runtimeType,enabled,locked,obscured,authenticating,kind,prompt,notice);

@override
String toString() {
  return 'AppLockState(enabled: $enabled, locked: $locked, obscured: $obscured, authenticating: $authenticating, kind: $kind, prompt: $prompt, notice: $notice)';
}


}

/// @nodoc
abstract mixin class $AppLockStateCopyWith<$Res>  {
  factory $AppLockStateCopyWith(AppLockState value, $Res Function(AppLockState) _then) = _$AppLockStateCopyWithImpl;
@useResult
$Res call({
 bool enabled, bool locked, bool obscured, bool authenticating, DeviceUnlockKind kind, int prompt, AppLockNotice? notice
});




}
/// @nodoc
class _$AppLockStateCopyWithImpl<$Res>
    implements $AppLockStateCopyWith<$Res> {
  _$AppLockStateCopyWithImpl(this._self, this._then);

  final AppLockState _self;
  final $Res Function(AppLockState) _then;

/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? locked = null,Object? obscured = null,Object? authenticating = null,Object? kind = null,Object? prompt = null,Object? notice = freezed,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,obscured: null == obscured ? _self.obscured : obscured // ignore: cast_nullable_to_non_nullable
as bool,authenticating: null == authenticating ? _self.authenticating : authenticating // ignore: cast_nullable_to_non_nullable
as bool,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DeviceUnlockKind,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as int,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as AppLockNotice?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppLockState].
extension AppLockStatePatterns on AppLockState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppLockState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppLockState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppLockState value)  $default,){
final _that = this;
switch (_that) {
case _AppLockState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppLockState value)?  $default,){
final _that = this;
switch (_that) {
case _AppLockState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  bool locked,  bool obscured,  bool authenticating,  DeviceUnlockKind kind,  int prompt,  AppLockNotice? notice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppLockState() when $default != null:
return $default(_that.enabled,_that.locked,_that.obscured,_that.authenticating,_that.kind,_that.prompt,_that.notice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  bool locked,  bool obscured,  bool authenticating,  DeviceUnlockKind kind,  int prompt,  AppLockNotice? notice)  $default,) {final _that = this;
switch (_that) {
case _AppLockState():
return $default(_that.enabled,_that.locked,_that.obscured,_that.authenticating,_that.kind,_that.prompt,_that.notice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  bool locked,  bool obscured,  bool authenticating,  DeviceUnlockKind kind,  int prompt,  AppLockNotice? notice)?  $default,) {final _that = this;
switch (_that) {
case _AppLockState() when $default != null:
return $default(_that.enabled,_that.locked,_that.obscured,_that.authenticating,_that.kind,_that.prompt,_that.notice);case _:
  return null;

}
}

}

/// @nodoc


class _AppLockState implements AppLockState {
  const _AppLockState({required this.enabled, required this.locked, this.obscured = false, this.authenticating = false, this.kind = DeviceUnlockKind.other, this.prompt = 0, this.notice});
  

/// Блокировка включена в настройках.
@override final  bool enabled;
/// Показан экран блокировки.
@override final  bool locked;
/// Приложение в фоне или неактивно — содержимое под заглушкой.
@override@JsonKey() final  bool obscured;
/// Идёт системная проверка.
@override@JsonKey() final  bool authenticating;
@override@JsonKey() final  DeviceUnlockKind kind;
/// Растёт, когда экран блокировки должен сам попросить проверку
/// (вернулись из фона и снова закрыто).
@override@JsonKey() final  int prompt;
@override final  AppLockNotice? notice;

/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppLockStateCopyWith<_AppLockState> get copyWith => __$AppLockStateCopyWithImpl<_AppLockState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppLockState&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.locked, locked) || other.locked == locked)&&(identical(other.obscured, obscured) || other.obscured == obscured)&&(identical(other.authenticating, authenticating) || other.authenticating == authenticating)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode => Object.hash(runtimeType,enabled,locked,obscured,authenticating,kind,prompt,notice);

@override
String toString() {
  return 'AppLockState(enabled: $enabled, locked: $locked, obscured: $obscured, authenticating: $authenticating, kind: $kind, prompt: $prompt, notice: $notice)';
}


}

/// @nodoc
abstract mixin class _$AppLockStateCopyWith<$Res> implements $AppLockStateCopyWith<$Res> {
  factory _$AppLockStateCopyWith(_AppLockState value, $Res Function(_AppLockState) _then) = __$AppLockStateCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, bool locked, bool obscured, bool authenticating, DeviceUnlockKind kind, int prompt, AppLockNotice? notice
});




}
/// @nodoc
class __$AppLockStateCopyWithImpl<$Res>
    implements _$AppLockStateCopyWith<$Res> {
  __$AppLockStateCopyWithImpl(this._self, this._then);

  final _AppLockState _self;
  final $Res Function(_AppLockState) _then;

/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? locked = null,Object? obscured = null,Object? authenticating = null,Object? kind = null,Object? prompt = null,Object? notice = freezed,}) {
  return _then(_AppLockState(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,obscured: null == obscured ? _self.obscured : obscured // ignore: cast_nullable_to_non_nullable
as bool,authenticating: null == authenticating ? _self.authenticating : authenticating // ignore: cast_nullable_to_non_nullable
as bool,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DeviceUnlockKind,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as int,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as AppLockNotice?,
  ));
}


}

// dart format on
