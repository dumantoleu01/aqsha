// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_spend.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DailySpend {

/// Расход дня в тиынах: `[0]` — 1-е число; длина — дней в месяце.
 List<int> get byDayMinor;/// Сегодняшнее число (с 1).
 int get today;
/// Create a copy of DailySpend
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailySpendCopyWith<DailySpend> get copyWith => _$DailySpendCopyWithImpl<DailySpend>(this as DailySpend, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailySpend&&const DeepCollectionEquality().equals(other.byDayMinor, byDayMinor)&&(identical(other.today, today) || other.today == today));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(byDayMinor),today);

@override
String toString() {
  return 'DailySpend(byDayMinor: $byDayMinor, today: $today)';
}


}

/// @nodoc
abstract mixin class $DailySpendCopyWith<$Res>  {
  factory $DailySpendCopyWith(DailySpend value, $Res Function(DailySpend) _then) = _$DailySpendCopyWithImpl;
@useResult
$Res call({
 List<int> byDayMinor, int today
});




}
/// @nodoc
class _$DailySpendCopyWithImpl<$Res>
    implements $DailySpendCopyWith<$Res> {
  _$DailySpendCopyWithImpl(this._self, this._then);

  final DailySpend _self;
  final $Res Function(DailySpend) _then;

/// Create a copy of DailySpend
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? byDayMinor = null,Object? today = null,}) {
  return _then(_self.copyWith(
byDayMinor: null == byDayMinor ? _self.byDayMinor : byDayMinor // ignore: cast_nullable_to_non_nullable
as List<int>,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DailySpend].
extension DailySpendPatterns on DailySpend {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailySpend value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailySpend() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailySpend value)  $default,){
final _that = this;
switch (_that) {
case _DailySpend():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailySpend value)?  $default,){
final _that = this;
switch (_that) {
case _DailySpend() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> byDayMinor,  int today)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailySpend() when $default != null:
return $default(_that.byDayMinor,_that.today);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> byDayMinor,  int today)  $default,) {final _that = this;
switch (_that) {
case _DailySpend():
return $default(_that.byDayMinor,_that.today);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> byDayMinor,  int today)?  $default,) {final _that = this;
switch (_that) {
case _DailySpend() when $default != null:
return $default(_that.byDayMinor,_that.today);case _:
  return null;

}
}

}

/// @nodoc


class _DailySpend extends DailySpend {
  const _DailySpend({required final  List<int> byDayMinor, required this.today}): _byDayMinor = byDayMinor,super._();
  

/// Расход дня в тиынах: `[0]` — 1-е число; длина — дней в месяце.
 final  List<int> _byDayMinor;
/// Расход дня в тиынах: `[0]` — 1-е число; длина — дней в месяце.
@override List<int> get byDayMinor {
  if (_byDayMinor is EqualUnmodifiableListView) return _byDayMinor;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byDayMinor);
}

/// Сегодняшнее число (с 1).
@override final  int today;

/// Create a copy of DailySpend
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailySpendCopyWith<_DailySpend> get copyWith => __$DailySpendCopyWithImpl<_DailySpend>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailySpend&&const DeepCollectionEquality().equals(other._byDayMinor, _byDayMinor)&&(identical(other.today, today) || other.today == today));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_byDayMinor),today);

@override
String toString() {
  return 'DailySpend(byDayMinor: $byDayMinor, today: $today)';
}


}

/// @nodoc
abstract mixin class _$DailySpendCopyWith<$Res> implements $DailySpendCopyWith<$Res> {
  factory _$DailySpendCopyWith(_DailySpend value, $Res Function(_DailySpend) _then) = __$DailySpendCopyWithImpl;
@override @useResult
$Res call({
 List<int> byDayMinor, int today
});




}
/// @nodoc
class __$DailySpendCopyWithImpl<$Res>
    implements _$DailySpendCopyWith<$Res> {
  __$DailySpendCopyWithImpl(this._self, this._then);

  final _DailySpend _self;
  final $Res Function(_DailySpend) _then;

/// Create a copy of DailySpend
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? byDayMinor = null,Object? today = null,}) {
  return _then(_DailySpend(
byDayMinor: null == byDayMinor ? _self._byDayMinor : byDayMinor // ignore: cast_nullable_to_non_nullable
as List<int>,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
