// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'free_until_payday.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FreeUntilPayday {

/// Сегодня (полночь).
 DateTime get today; DateTime get payday; int get balanceMinor;/// Суммы неоплаченных платежей до зарплаты — по дате.
 List<int> get obligationAmounts;
/// Create a copy of FreeUntilPayday
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FreeUntilPaydayCopyWith<FreeUntilPayday> get copyWith => _$FreeUntilPaydayCopyWithImpl<FreeUntilPayday>(this as FreeUntilPayday, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FreeUntilPayday&&(identical(other.today, today) || other.today == today)&&(identical(other.payday, payday) || other.payday == payday)&&(identical(other.balanceMinor, balanceMinor) || other.balanceMinor == balanceMinor)&&const DeepCollectionEquality().equals(other.obligationAmounts, obligationAmounts));
}


@override
int get hashCode => Object.hash(runtimeType,today,payday,balanceMinor,const DeepCollectionEquality().hash(obligationAmounts));

@override
String toString() {
  return 'FreeUntilPayday(today: $today, payday: $payday, balanceMinor: $balanceMinor, obligationAmounts: $obligationAmounts)';
}


}

/// @nodoc
abstract mixin class $FreeUntilPaydayCopyWith<$Res>  {
  factory $FreeUntilPaydayCopyWith(FreeUntilPayday value, $Res Function(FreeUntilPayday) _then) = _$FreeUntilPaydayCopyWithImpl;
@useResult
$Res call({
 DateTime today, DateTime payday, int balanceMinor, List<int> obligationAmounts
});




}
/// @nodoc
class _$FreeUntilPaydayCopyWithImpl<$Res>
    implements $FreeUntilPaydayCopyWith<$Res> {
  _$FreeUntilPaydayCopyWithImpl(this._self, this._then);

  final FreeUntilPayday _self;
  final $Res Function(FreeUntilPayday) _then;

/// Create a copy of FreeUntilPayday
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? payday = null,Object? balanceMinor = null,Object? obligationAmounts = null,}) {
  return _then(_self.copyWith(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,payday: null == payday ? _self.payday : payday // ignore: cast_nullable_to_non_nullable
as DateTime,balanceMinor: null == balanceMinor ? _self.balanceMinor : balanceMinor // ignore: cast_nullable_to_non_nullable
as int,obligationAmounts: null == obligationAmounts ? _self.obligationAmounts : obligationAmounts // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [FreeUntilPayday].
extension FreeUntilPaydayPatterns on FreeUntilPayday {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FreeUntilPayday value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FreeUntilPayday() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FreeUntilPayday value)  $default,){
final _that = this;
switch (_that) {
case _FreeUntilPayday():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FreeUntilPayday value)?  $default,){
final _that = this;
switch (_that) {
case _FreeUntilPayday() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime today,  DateTime payday,  int balanceMinor,  List<int> obligationAmounts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FreeUntilPayday() when $default != null:
return $default(_that.today,_that.payday,_that.balanceMinor,_that.obligationAmounts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime today,  DateTime payday,  int balanceMinor,  List<int> obligationAmounts)  $default,) {final _that = this;
switch (_that) {
case _FreeUntilPayday():
return $default(_that.today,_that.payday,_that.balanceMinor,_that.obligationAmounts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime today,  DateTime payday,  int balanceMinor,  List<int> obligationAmounts)?  $default,) {final _that = this;
switch (_that) {
case _FreeUntilPayday() when $default != null:
return $default(_that.today,_that.payday,_that.balanceMinor,_that.obligationAmounts);case _:
  return null;

}
}

}

/// @nodoc


class _FreeUntilPayday extends FreeUntilPayday {
  const _FreeUntilPayday({required this.today, required this.payday, required this.balanceMinor, required final  List<int> obligationAmounts}): _obligationAmounts = obligationAmounts,super._();
  

/// Сегодня (полночь).
@override final  DateTime today;
@override final  DateTime payday;
@override final  int balanceMinor;
/// Суммы неоплаченных платежей до зарплаты — по дате.
 final  List<int> _obligationAmounts;
/// Суммы неоплаченных платежей до зарплаты — по дате.
@override List<int> get obligationAmounts {
  if (_obligationAmounts is EqualUnmodifiableListView) return _obligationAmounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_obligationAmounts);
}


/// Create a copy of FreeUntilPayday
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FreeUntilPaydayCopyWith<_FreeUntilPayday> get copyWith => __$FreeUntilPaydayCopyWithImpl<_FreeUntilPayday>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FreeUntilPayday&&(identical(other.today, today) || other.today == today)&&(identical(other.payday, payday) || other.payday == payday)&&(identical(other.balanceMinor, balanceMinor) || other.balanceMinor == balanceMinor)&&const DeepCollectionEquality().equals(other._obligationAmounts, _obligationAmounts));
}


@override
int get hashCode => Object.hash(runtimeType,today,payday,balanceMinor,const DeepCollectionEquality().hash(_obligationAmounts));

@override
String toString() {
  return 'FreeUntilPayday(today: $today, payday: $payday, balanceMinor: $balanceMinor, obligationAmounts: $obligationAmounts)';
}


}

/// @nodoc
abstract mixin class _$FreeUntilPaydayCopyWith<$Res> implements $FreeUntilPaydayCopyWith<$Res> {
  factory _$FreeUntilPaydayCopyWith(_FreeUntilPayday value, $Res Function(_FreeUntilPayday) _then) = __$FreeUntilPaydayCopyWithImpl;
@override @useResult
$Res call({
 DateTime today, DateTime payday, int balanceMinor, List<int> obligationAmounts
});




}
/// @nodoc
class __$FreeUntilPaydayCopyWithImpl<$Res>
    implements _$FreeUntilPaydayCopyWith<$Res> {
  __$FreeUntilPaydayCopyWithImpl(this._self, this._then);

  final _FreeUntilPayday _self;
  final $Res Function(_FreeUntilPayday) _then;

/// Create a copy of FreeUntilPayday
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? payday = null,Object? balanceMinor = null,Object? obligationAmounts = null,}) {
  return _then(_FreeUntilPayday(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,payday: null == payday ? _self.payday : payday // ignore: cast_nullable_to_non_nullable
as DateTime,balanceMinor: null == balanceMinor ? _self.balanceMinor : balanceMinor // ignore: cast_nullable_to_non_nullable
as int,obligationAmounts: null == obligationAmounts ? _self._obligationAmounts : obligationAmounts // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
