// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'year_stats_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$YearStatsState {

 int get year; DateTime get today;/// Месяцы года и итог; `null` — ещё считается.
 YearStats? get stats;
/// Create a copy of YearStatsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$YearStatsStateCopyWith<YearStatsState> get copyWith => _$YearStatsStateCopyWithImpl<YearStatsState>(this as YearStatsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YearStatsState&&(identical(other.year, year) || other.year == year)&&(identical(other.today, today) || other.today == today)&&(identical(other.stats, stats) || other.stats == stats));
}


@override
int get hashCode => Object.hash(runtimeType,year,today,stats);

@override
String toString() {
  return 'YearStatsState(year: $year, today: $today, stats: $stats)';
}


}

/// @nodoc
abstract mixin class $YearStatsStateCopyWith<$Res>  {
  factory $YearStatsStateCopyWith(YearStatsState value, $Res Function(YearStatsState) _then) = _$YearStatsStateCopyWithImpl;
@useResult
$Res call({
 int year, DateTime today, YearStats? stats
});


$YearStatsCopyWith<$Res>? get stats;

}
/// @nodoc
class _$YearStatsStateCopyWithImpl<$Res>
    implements $YearStatsStateCopyWith<$Res> {
  _$YearStatsStateCopyWithImpl(this._self, this._then);

  final YearStatsState _self;
  final $Res Function(YearStatsState) _then;

/// Create a copy of YearStatsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? today = null,Object? stats = freezed,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as YearStats?,
  ));
}
/// Create a copy of YearStatsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$YearStatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $YearStatsCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [YearStatsState].
extension YearStatsStatePatterns on YearStatsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _YearStatsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _YearStatsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _YearStatsState value)  $default,){
final _that = this;
switch (_that) {
case _YearStatsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _YearStatsState value)?  $default,){
final _that = this;
switch (_that) {
case _YearStatsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  DateTime today,  YearStats? stats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _YearStatsState() when $default != null:
return $default(_that.year,_that.today,_that.stats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  DateTime today,  YearStats? stats)  $default,) {final _that = this;
switch (_that) {
case _YearStatsState():
return $default(_that.year,_that.today,_that.stats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  DateTime today,  YearStats? stats)?  $default,) {final _that = this;
switch (_that) {
case _YearStatsState() when $default != null:
return $default(_that.year,_that.today,_that.stats);case _:
  return null;

}
}

}

/// @nodoc


class _YearStatsState extends YearStatsState {
  const _YearStatsState({required this.year, required this.today, this.stats}): super._();
  

@override final  int year;
@override final  DateTime today;
/// Месяцы года и итог; `null` — ещё считается.
@override final  YearStats? stats;

/// Create a copy of YearStatsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$YearStatsStateCopyWith<_YearStatsState> get copyWith => __$YearStatsStateCopyWithImpl<_YearStatsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _YearStatsState&&(identical(other.year, year) || other.year == year)&&(identical(other.today, today) || other.today == today)&&(identical(other.stats, stats) || other.stats == stats));
}


@override
int get hashCode => Object.hash(runtimeType,year,today,stats);

@override
String toString() {
  return 'YearStatsState(year: $year, today: $today, stats: $stats)';
}


}

/// @nodoc
abstract mixin class _$YearStatsStateCopyWith<$Res> implements $YearStatsStateCopyWith<$Res> {
  factory _$YearStatsStateCopyWith(_YearStatsState value, $Res Function(_YearStatsState) _then) = __$YearStatsStateCopyWithImpl;
@override @useResult
$Res call({
 int year, DateTime today, YearStats? stats
});


@override $YearStatsCopyWith<$Res>? get stats;

}
/// @nodoc
class __$YearStatsStateCopyWithImpl<$Res>
    implements _$YearStatsStateCopyWith<$Res> {
  __$YearStatsStateCopyWithImpl(this._self, this._then);

  final _YearStatsState _self;
  final $Res Function(_YearStatsState) _then;

/// Create a copy of YearStatsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? today = null,Object? stats = freezed,}) {
  return _then(_YearStatsState(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as YearStats?,
  ));
}

/// Create a copy of YearStatsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$YearStatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $YearStatsCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}

// dart format on
