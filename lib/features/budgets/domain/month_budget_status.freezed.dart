// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'month_budget_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthBudgetStatus {

 int get limitMinor; int get spentMinor;/// Сегодняшнее число (с 1).
 int get day; int get daysInMonth;
/// Create a copy of MonthBudgetStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthBudgetStatusCopyWith<MonthBudgetStatus> get copyWith => _$MonthBudgetStatusCopyWithImpl<MonthBudgetStatus>(this as MonthBudgetStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthBudgetStatus&&(identical(other.limitMinor, limitMinor) || other.limitMinor == limitMinor)&&(identical(other.spentMinor, spentMinor) || other.spentMinor == spentMinor)&&(identical(other.day, day) || other.day == day)&&(identical(other.daysInMonth, daysInMonth) || other.daysInMonth == daysInMonth));
}


@override
int get hashCode => Object.hash(runtimeType,limitMinor,spentMinor,day,daysInMonth);

@override
String toString() {
  return 'MonthBudgetStatus(limitMinor: $limitMinor, spentMinor: $spentMinor, day: $day, daysInMonth: $daysInMonth)';
}


}

/// @nodoc
abstract mixin class $MonthBudgetStatusCopyWith<$Res>  {
  factory $MonthBudgetStatusCopyWith(MonthBudgetStatus value, $Res Function(MonthBudgetStatus) _then) = _$MonthBudgetStatusCopyWithImpl;
@useResult
$Res call({
 int limitMinor, int spentMinor, int day, int daysInMonth
});




}
/// @nodoc
class _$MonthBudgetStatusCopyWithImpl<$Res>
    implements $MonthBudgetStatusCopyWith<$Res> {
  _$MonthBudgetStatusCopyWithImpl(this._self, this._then);

  final MonthBudgetStatus _self;
  final $Res Function(MonthBudgetStatus) _then;

/// Create a copy of MonthBudgetStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? limitMinor = null,Object? spentMinor = null,Object? day = null,Object? daysInMonth = null,}) {
  return _then(_self.copyWith(
limitMinor: null == limitMinor ? _self.limitMinor : limitMinor // ignore: cast_nullable_to_non_nullable
as int,spentMinor: null == spentMinor ? _self.spentMinor : spentMinor // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,daysInMonth: null == daysInMonth ? _self.daysInMonth : daysInMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthBudgetStatus].
extension MonthBudgetStatusPatterns on MonthBudgetStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthBudgetStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthBudgetStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthBudgetStatus value)  $default,){
final _that = this;
switch (_that) {
case _MonthBudgetStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthBudgetStatus value)?  $default,){
final _that = this;
switch (_that) {
case _MonthBudgetStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int limitMinor,  int spentMinor,  int day,  int daysInMonth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthBudgetStatus() when $default != null:
return $default(_that.limitMinor,_that.spentMinor,_that.day,_that.daysInMonth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int limitMinor,  int spentMinor,  int day,  int daysInMonth)  $default,) {final _that = this;
switch (_that) {
case _MonthBudgetStatus():
return $default(_that.limitMinor,_that.spentMinor,_that.day,_that.daysInMonth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int limitMinor,  int spentMinor,  int day,  int daysInMonth)?  $default,) {final _that = this;
switch (_that) {
case _MonthBudgetStatus() when $default != null:
return $default(_that.limitMinor,_that.spentMinor,_that.day,_that.daysInMonth);case _:
  return null;

}
}

}

/// @nodoc


class _MonthBudgetStatus extends MonthBudgetStatus {
  const _MonthBudgetStatus({required this.limitMinor, required this.spentMinor, required this.day, required this.daysInMonth}): super._();
  

@override final  int limitMinor;
@override final  int spentMinor;
/// Сегодняшнее число (с 1).
@override final  int day;
@override final  int daysInMonth;

/// Create a copy of MonthBudgetStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthBudgetStatusCopyWith<_MonthBudgetStatus> get copyWith => __$MonthBudgetStatusCopyWithImpl<_MonthBudgetStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthBudgetStatus&&(identical(other.limitMinor, limitMinor) || other.limitMinor == limitMinor)&&(identical(other.spentMinor, spentMinor) || other.spentMinor == spentMinor)&&(identical(other.day, day) || other.day == day)&&(identical(other.daysInMonth, daysInMonth) || other.daysInMonth == daysInMonth));
}


@override
int get hashCode => Object.hash(runtimeType,limitMinor,spentMinor,day,daysInMonth);

@override
String toString() {
  return 'MonthBudgetStatus(limitMinor: $limitMinor, spentMinor: $spentMinor, day: $day, daysInMonth: $daysInMonth)';
}


}

/// @nodoc
abstract mixin class _$MonthBudgetStatusCopyWith<$Res> implements $MonthBudgetStatusCopyWith<$Res> {
  factory _$MonthBudgetStatusCopyWith(_MonthBudgetStatus value, $Res Function(_MonthBudgetStatus) _then) = __$MonthBudgetStatusCopyWithImpl;
@override @useResult
$Res call({
 int limitMinor, int spentMinor, int day, int daysInMonth
});




}
/// @nodoc
class __$MonthBudgetStatusCopyWithImpl<$Res>
    implements _$MonthBudgetStatusCopyWith<$Res> {
  __$MonthBudgetStatusCopyWithImpl(this._self, this._then);

  final _MonthBudgetStatus _self;
  final $Res Function(_MonthBudgetStatus) _then;

/// Create a copy of MonthBudgetStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? limitMinor = null,Object? spentMinor = null,Object? day = null,Object? daysInMonth = null,}) {
  return _then(_MonthBudgetStatus(
limitMinor: null == limitMinor ? _self.limitMinor : limitMinor // ignore: cast_nullable_to_non_nullable
as int,spentMinor: null == spentMinor ? _self.spentMinor : spentMinor // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,daysInMonth: null == daysInMonth ? _self.daysInMonth : daysInMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
