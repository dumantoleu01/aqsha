// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'month_pace.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthPace {

/// Расходы на конец дня: `[0]` — начало месяца (ноль), `[d]` — после
/// d-го числа; до сегодня включительно.
 List<int> get cumulativeMinor; int get daysInMonth;/// Траты к концу месяца по темпу; `null` — линии темпа нет.
 int? get targetMinor;
/// Create a copy of MonthPace
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthPaceCopyWith<MonthPace> get copyWith => _$MonthPaceCopyWithImpl<MonthPace>(this as MonthPace, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthPace&&const DeepCollectionEquality().equals(other.cumulativeMinor, cumulativeMinor)&&(identical(other.daysInMonth, daysInMonth) || other.daysInMonth == daysInMonth)&&(identical(other.targetMinor, targetMinor) || other.targetMinor == targetMinor));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(cumulativeMinor),daysInMonth,targetMinor);

@override
String toString() {
  return 'MonthPace(cumulativeMinor: $cumulativeMinor, daysInMonth: $daysInMonth, targetMinor: $targetMinor)';
}


}

/// @nodoc
abstract mixin class $MonthPaceCopyWith<$Res>  {
  factory $MonthPaceCopyWith(MonthPace value, $Res Function(MonthPace) _then) = _$MonthPaceCopyWithImpl;
@useResult
$Res call({
 List<int> cumulativeMinor, int daysInMonth, int? targetMinor
});




}
/// @nodoc
class _$MonthPaceCopyWithImpl<$Res>
    implements $MonthPaceCopyWith<$Res> {
  _$MonthPaceCopyWithImpl(this._self, this._then);

  final MonthPace _self;
  final $Res Function(MonthPace) _then;

/// Create a copy of MonthPace
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cumulativeMinor = null,Object? daysInMonth = null,Object? targetMinor = freezed,}) {
  return _then(_self.copyWith(
cumulativeMinor: null == cumulativeMinor ? _self.cumulativeMinor : cumulativeMinor // ignore: cast_nullable_to_non_nullable
as List<int>,daysInMonth: null == daysInMonth ? _self.daysInMonth : daysInMonth // ignore: cast_nullable_to_non_nullable
as int,targetMinor: freezed == targetMinor ? _self.targetMinor : targetMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthPace].
extension MonthPacePatterns on MonthPace {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthPace value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthPace() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthPace value)  $default,){
final _that = this;
switch (_that) {
case _MonthPace():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthPace value)?  $default,){
final _that = this;
switch (_that) {
case _MonthPace() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> cumulativeMinor,  int daysInMonth,  int? targetMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthPace() when $default != null:
return $default(_that.cumulativeMinor,_that.daysInMonth,_that.targetMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> cumulativeMinor,  int daysInMonth,  int? targetMinor)  $default,) {final _that = this;
switch (_that) {
case _MonthPace():
return $default(_that.cumulativeMinor,_that.daysInMonth,_that.targetMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> cumulativeMinor,  int daysInMonth,  int? targetMinor)?  $default,) {final _that = this;
switch (_that) {
case _MonthPace() when $default != null:
return $default(_that.cumulativeMinor,_that.daysInMonth,_that.targetMinor);case _:
  return null;

}
}

}

/// @nodoc


class _MonthPace extends MonthPace {
  const _MonthPace({required final  List<int> cumulativeMinor, required this.daysInMonth, this.targetMinor}): _cumulativeMinor = cumulativeMinor,super._();
  

/// Расходы на конец дня: `[0]` — начало месяца (ноль), `[d]` — после
/// d-го числа; до сегодня включительно.
 final  List<int> _cumulativeMinor;
/// Расходы на конец дня: `[0]` — начало месяца (ноль), `[d]` — после
/// d-го числа; до сегодня включительно.
@override List<int> get cumulativeMinor {
  if (_cumulativeMinor is EqualUnmodifiableListView) return _cumulativeMinor;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cumulativeMinor);
}

@override final  int daysInMonth;
/// Траты к концу месяца по темпу; `null` — линии темпа нет.
@override final  int? targetMinor;

/// Create a copy of MonthPace
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthPaceCopyWith<_MonthPace> get copyWith => __$MonthPaceCopyWithImpl<_MonthPace>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthPace&&const DeepCollectionEquality().equals(other._cumulativeMinor, _cumulativeMinor)&&(identical(other.daysInMonth, daysInMonth) || other.daysInMonth == daysInMonth)&&(identical(other.targetMinor, targetMinor) || other.targetMinor == targetMinor));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_cumulativeMinor),daysInMonth,targetMinor);

@override
String toString() {
  return 'MonthPace(cumulativeMinor: $cumulativeMinor, daysInMonth: $daysInMonth, targetMinor: $targetMinor)';
}


}

/// @nodoc
abstract mixin class _$MonthPaceCopyWith<$Res> implements $MonthPaceCopyWith<$Res> {
  factory _$MonthPaceCopyWith(_MonthPace value, $Res Function(_MonthPace) _then) = __$MonthPaceCopyWithImpl;
@override @useResult
$Res call({
 List<int> cumulativeMinor, int daysInMonth, int? targetMinor
});




}
/// @nodoc
class __$MonthPaceCopyWithImpl<$Res>
    implements _$MonthPaceCopyWith<$Res> {
  __$MonthPaceCopyWithImpl(this._self, this._then);

  final _MonthPace _self;
  final $Res Function(_MonthPace) _then;

/// Create a copy of MonthPace
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cumulativeMinor = null,Object? daysInMonth = null,Object? targetMinor = freezed,}) {
  return _then(_MonthPace(
cumulativeMinor: null == cumulativeMinor ? _self._cumulativeMinor : cumulativeMinor // ignore: cast_nullable_to_non_nullable
as List<int>,daysInMonth: null == daysInMonth ? _self.daysInMonth : daysInMonth // ignore: cast_nullable_to_non_nullable
as int,targetMinor: freezed == targetMinor ? _self.targetMinor : targetMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
