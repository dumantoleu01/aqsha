// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'overall_budget_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OverallBudgetFormState {

/// Текущий лимит прочитан из БД.
 bool get loaded;/// Лимит общего бюджета сейчас; не задан — `null`.
 int? get currentLimitMinor;/// Ввод — не сумма больше нуля.
 bool get invalid; bool get saving;/// Сохранено или удалено — форму можно закрывать.
 bool get saved;
/// Create a copy of OverallBudgetFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverallBudgetFormStateCopyWith<OverallBudgetFormState> get copyWith => _$OverallBudgetFormStateCopyWithImpl<OverallBudgetFormState>(this as OverallBudgetFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverallBudgetFormState&&(identical(other.loaded, loaded) || other.loaded == loaded)&&(identical(other.currentLimitMinor, currentLimitMinor) || other.currentLimitMinor == currentLimitMinor)&&(identical(other.invalid, invalid) || other.invalid == invalid)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.saved, saved) || other.saved == saved));
}


@override
int get hashCode => Object.hash(runtimeType,loaded,currentLimitMinor,invalid,saving,saved);

@override
String toString() {
  return 'OverallBudgetFormState(loaded: $loaded, currentLimitMinor: $currentLimitMinor, invalid: $invalid, saving: $saving, saved: $saved)';
}


}

/// @nodoc
abstract mixin class $OverallBudgetFormStateCopyWith<$Res>  {
  factory $OverallBudgetFormStateCopyWith(OverallBudgetFormState value, $Res Function(OverallBudgetFormState) _then) = _$OverallBudgetFormStateCopyWithImpl;
@useResult
$Res call({
 bool loaded, int? currentLimitMinor, bool invalid, bool saving, bool saved
});




}
/// @nodoc
class _$OverallBudgetFormStateCopyWithImpl<$Res>
    implements $OverallBudgetFormStateCopyWith<$Res> {
  _$OverallBudgetFormStateCopyWithImpl(this._self, this._then);

  final OverallBudgetFormState _self;
  final $Res Function(OverallBudgetFormState) _then;

/// Create a copy of OverallBudgetFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loaded = null,Object? currentLimitMinor = freezed,Object? invalid = null,Object? saving = null,Object? saved = null,}) {
  return _then(_self.copyWith(
loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as bool,currentLimitMinor: freezed == currentLimitMinor ? _self.currentLimitMinor : currentLimitMinor // ignore: cast_nullable_to_non_nullable
as int?,invalid: null == invalid ? _self.invalid : invalid // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OverallBudgetFormState].
extension OverallBudgetFormStatePatterns on OverallBudgetFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverallBudgetFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverallBudgetFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverallBudgetFormState value)  $default,){
final _that = this;
switch (_that) {
case _OverallBudgetFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverallBudgetFormState value)?  $default,){
final _that = this;
switch (_that) {
case _OverallBudgetFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loaded,  int? currentLimitMinor,  bool invalid,  bool saving,  bool saved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverallBudgetFormState() when $default != null:
return $default(_that.loaded,_that.currentLimitMinor,_that.invalid,_that.saving,_that.saved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loaded,  int? currentLimitMinor,  bool invalid,  bool saving,  bool saved)  $default,) {final _that = this;
switch (_that) {
case _OverallBudgetFormState():
return $default(_that.loaded,_that.currentLimitMinor,_that.invalid,_that.saving,_that.saved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loaded,  int? currentLimitMinor,  bool invalid,  bool saving,  bool saved)?  $default,) {final _that = this;
switch (_that) {
case _OverallBudgetFormState() when $default != null:
return $default(_that.loaded,_that.currentLimitMinor,_that.invalid,_that.saving,_that.saved);case _:
  return null;

}
}

}

/// @nodoc


class _OverallBudgetFormState implements OverallBudgetFormState {
  const _OverallBudgetFormState({this.loaded = false, this.currentLimitMinor, this.invalid = false, this.saving = false, this.saved = false});
  

/// Текущий лимит прочитан из БД.
@override@JsonKey() final  bool loaded;
/// Лимит общего бюджета сейчас; не задан — `null`.
@override final  int? currentLimitMinor;
/// Ввод — не сумма больше нуля.
@override@JsonKey() final  bool invalid;
@override@JsonKey() final  bool saving;
/// Сохранено или удалено — форму можно закрывать.
@override@JsonKey() final  bool saved;

/// Create a copy of OverallBudgetFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverallBudgetFormStateCopyWith<_OverallBudgetFormState> get copyWith => __$OverallBudgetFormStateCopyWithImpl<_OverallBudgetFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverallBudgetFormState&&(identical(other.loaded, loaded) || other.loaded == loaded)&&(identical(other.currentLimitMinor, currentLimitMinor) || other.currentLimitMinor == currentLimitMinor)&&(identical(other.invalid, invalid) || other.invalid == invalid)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.saved, saved) || other.saved == saved));
}


@override
int get hashCode => Object.hash(runtimeType,loaded,currentLimitMinor,invalid,saving,saved);

@override
String toString() {
  return 'OverallBudgetFormState(loaded: $loaded, currentLimitMinor: $currentLimitMinor, invalid: $invalid, saving: $saving, saved: $saved)';
}


}

/// @nodoc
abstract mixin class _$OverallBudgetFormStateCopyWith<$Res> implements $OverallBudgetFormStateCopyWith<$Res> {
  factory _$OverallBudgetFormStateCopyWith(_OverallBudgetFormState value, $Res Function(_OverallBudgetFormState) _then) = __$OverallBudgetFormStateCopyWithImpl;
@override @useResult
$Res call({
 bool loaded, int? currentLimitMinor, bool invalid, bool saving, bool saved
});




}
/// @nodoc
class __$OverallBudgetFormStateCopyWithImpl<$Res>
    implements _$OverallBudgetFormStateCopyWith<$Res> {
  __$OverallBudgetFormStateCopyWithImpl(this._self, this._then);

  final _OverallBudgetFormState _self;
  final $Res Function(_OverallBudgetFormState) _then;

/// Create a copy of OverallBudgetFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loaded = null,Object? currentLimitMinor = freezed,Object? invalid = null,Object? saving = null,Object? saved = null,}) {
  return _then(_OverallBudgetFormState(
loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as bool,currentLimitMinor: freezed == currentLimitMinor ? _self.currentLimitMinor : currentLimitMinor // ignore: cast_nullable_to_non_nullable
as int?,invalid: null == invalid ? _self.invalid : invalid // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
