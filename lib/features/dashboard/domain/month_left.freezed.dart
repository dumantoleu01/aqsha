// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'month_left.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthLeft {

 int get incomeMinor; int get expenseMinor;/// Дней до конца месяца, включая сегодня.
 int get daysLeft;
/// Create a copy of MonthLeft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthLeftCopyWith<MonthLeft> get copyWith => _$MonthLeftCopyWithImpl<MonthLeft>(this as MonthLeft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthLeft&&(identical(other.incomeMinor, incomeMinor) || other.incomeMinor == incomeMinor)&&(identical(other.expenseMinor, expenseMinor) || other.expenseMinor == expenseMinor)&&(identical(other.daysLeft, daysLeft) || other.daysLeft == daysLeft));
}


@override
int get hashCode => Object.hash(runtimeType,incomeMinor,expenseMinor,daysLeft);

@override
String toString() {
  return 'MonthLeft(incomeMinor: $incomeMinor, expenseMinor: $expenseMinor, daysLeft: $daysLeft)';
}


}

/// @nodoc
abstract mixin class $MonthLeftCopyWith<$Res>  {
  factory $MonthLeftCopyWith(MonthLeft value, $Res Function(MonthLeft) _then) = _$MonthLeftCopyWithImpl;
@useResult
$Res call({
 int incomeMinor, int expenseMinor, int daysLeft
});




}
/// @nodoc
class _$MonthLeftCopyWithImpl<$Res>
    implements $MonthLeftCopyWith<$Res> {
  _$MonthLeftCopyWithImpl(this._self, this._then);

  final MonthLeft _self;
  final $Res Function(MonthLeft) _then;

/// Create a copy of MonthLeft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? incomeMinor = null,Object? expenseMinor = null,Object? daysLeft = null,}) {
  return _then(_self.copyWith(
incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,daysLeft: null == daysLeft ? _self.daysLeft : daysLeft // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthLeft].
extension MonthLeftPatterns on MonthLeft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthLeft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthLeft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthLeft value)  $default,){
final _that = this;
switch (_that) {
case _MonthLeft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthLeft value)?  $default,){
final _that = this;
switch (_that) {
case _MonthLeft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int incomeMinor,  int expenseMinor,  int daysLeft)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthLeft() when $default != null:
return $default(_that.incomeMinor,_that.expenseMinor,_that.daysLeft);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int incomeMinor,  int expenseMinor,  int daysLeft)  $default,) {final _that = this;
switch (_that) {
case _MonthLeft():
return $default(_that.incomeMinor,_that.expenseMinor,_that.daysLeft);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int incomeMinor,  int expenseMinor,  int daysLeft)?  $default,) {final _that = this;
switch (_that) {
case _MonthLeft() when $default != null:
return $default(_that.incomeMinor,_that.expenseMinor,_that.daysLeft);case _:
  return null;

}
}

}

/// @nodoc


class _MonthLeft extends MonthLeft {
  const _MonthLeft({required this.incomeMinor, required this.expenseMinor, required this.daysLeft}): super._();
  

@override final  int incomeMinor;
@override final  int expenseMinor;
/// Дней до конца месяца, включая сегодня.
@override final  int daysLeft;

/// Create a copy of MonthLeft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthLeftCopyWith<_MonthLeft> get copyWith => __$MonthLeftCopyWithImpl<_MonthLeft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthLeft&&(identical(other.incomeMinor, incomeMinor) || other.incomeMinor == incomeMinor)&&(identical(other.expenseMinor, expenseMinor) || other.expenseMinor == expenseMinor)&&(identical(other.daysLeft, daysLeft) || other.daysLeft == daysLeft));
}


@override
int get hashCode => Object.hash(runtimeType,incomeMinor,expenseMinor,daysLeft);

@override
String toString() {
  return 'MonthLeft(incomeMinor: $incomeMinor, expenseMinor: $expenseMinor, daysLeft: $daysLeft)';
}


}

/// @nodoc
abstract mixin class _$MonthLeftCopyWith<$Res> implements $MonthLeftCopyWith<$Res> {
  factory _$MonthLeftCopyWith(_MonthLeft value, $Res Function(_MonthLeft) _then) = __$MonthLeftCopyWithImpl;
@override @useResult
$Res call({
 int incomeMinor, int expenseMinor, int daysLeft
});




}
/// @nodoc
class __$MonthLeftCopyWithImpl<$Res>
    implements _$MonthLeftCopyWith<$Res> {
  __$MonthLeftCopyWithImpl(this._self, this._then);

  final _MonthLeft _self;
  final $Res Function(_MonthLeft) _then;

/// Create a copy of MonthLeft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? incomeMinor = null,Object? expenseMinor = null,Object? daysLeft = null,}) {
  return _then(_MonthLeft(
incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,daysLeft: null == daysLeft ? _self.daysLeft : daysLeft // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
