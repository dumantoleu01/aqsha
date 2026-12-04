// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'csv_export_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CsvExportState {

 CsvExportPeriod get period;/// Свой период: первый и последний день.
 DateTime? get customStart; DateTime? get customEnd; bool get busy; CsvExportOutcome? get outcome;/// Сколько операций сохранено.
 int get exported;
/// Create a copy of CsvExportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvExportStateCopyWith<CsvExportState> get copyWith => _$CsvExportStateCopyWithImpl<CsvExportState>(this as CsvExportState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvExportState&&(identical(other.period, period) || other.period == period)&&(identical(other.customStart, customStart) || other.customStart == customStart)&&(identical(other.customEnd, customEnd) || other.customEnd == customEnd)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.exported, exported) || other.exported == exported));
}


@override
int get hashCode => Object.hash(runtimeType,period,customStart,customEnd,busy,outcome,exported);

@override
String toString() {
  return 'CsvExportState(period: $period, customStart: $customStart, customEnd: $customEnd, busy: $busy, outcome: $outcome, exported: $exported)';
}


}

/// @nodoc
abstract mixin class $CsvExportStateCopyWith<$Res>  {
  factory $CsvExportStateCopyWith(CsvExportState value, $Res Function(CsvExportState) _then) = _$CsvExportStateCopyWithImpl;
@useResult
$Res call({
 CsvExportPeriod period, DateTime? customStart, DateTime? customEnd, bool busy, CsvExportOutcome? outcome, int exported
});




}
/// @nodoc
class _$CsvExportStateCopyWithImpl<$Res>
    implements $CsvExportStateCopyWith<$Res> {
  _$CsvExportStateCopyWithImpl(this._self, this._then);

  final CsvExportState _self;
  final $Res Function(CsvExportState) _then;

/// Create a copy of CsvExportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? period = null,Object? customStart = freezed,Object? customEnd = freezed,Object? busy = null,Object? outcome = freezed,Object? exported = null,}) {
  return _then(_self.copyWith(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as CsvExportPeriod,customStart: freezed == customStart ? _self.customStart : customStart // ignore: cast_nullable_to_non_nullable
as DateTime?,customEnd: freezed == customEnd ? _self.customEnd : customEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as CsvExportOutcome?,exported: null == exported ? _self.exported : exported // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvExportState].
extension CsvExportStatePatterns on CsvExportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvExportState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvExportState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvExportState value)  $default,){
final _that = this;
switch (_that) {
case _CsvExportState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvExportState value)?  $default,){
final _that = this;
switch (_that) {
case _CsvExportState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CsvExportPeriod period,  DateTime? customStart,  DateTime? customEnd,  bool busy,  CsvExportOutcome? outcome,  int exported)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvExportState() when $default != null:
return $default(_that.period,_that.customStart,_that.customEnd,_that.busy,_that.outcome,_that.exported);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CsvExportPeriod period,  DateTime? customStart,  DateTime? customEnd,  bool busy,  CsvExportOutcome? outcome,  int exported)  $default,) {final _that = this;
switch (_that) {
case _CsvExportState():
return $default(_that.period,_that.customStart,_that.customEnd,_that.busy,_that.outcome,_that.exported);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CsvExportPeriod period,  DateTime? customStart,  DateTime? customEnd,  bool busy,  CsvExportOutcome? outcome,  int exported)?  $default,) {final _that = this;
switch (_that) {
case _CsvExportState() when $default != null:
return $default(_that.period,_that.customStart,_that.customEnd,_that.busy,_that.outcome,_that.exported);case _:
  return null;

}
}

}

/// @nodoc


class _CsvExportState implements CsvExportState {
  const _CsvExportState({this.period = CsvExportPeriod.thisYear, this.customStart, this.customEnd, this.busy = false, this.outcome, this.exported = 0});
  

@override@JsonKey() final  CsvExportPeriod period;
/// Свой период: первый и последний день.
@override final  DateTime? customStart;
@override final  DateTime? customEnd;
@override@JsonKey() final  bool busy;
@override final  CsvExportOutcome? outcome;
/// Сколько операций сохранено.
@override@JsonKey() final  int exported;

/// Create a copy of CsvExportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvExportStateCopyWith<_CsvExportState> get copyWith => __$CsvExportStateCopyWithImpl<_CsvExportState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvExportState&&(identical(other.period, period) || other.period == period)&&(identical(other.customStart, customStart) || other.customStart == customStart)&&(identical(other.customEnd, customEnd) || other.customEnd == customEnd)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.exported, exported) || other.exported == exported));
}


@override
int get hashCode => Object.hash(runtimeType,period,customStart,customEnd,busy,outcome,exported);

@override
String toString() {
  return 'CsvExportState(period: $period, customStart: $customStart, customEnd: $customEnd, busy: $busy, outcome: $outcome, exported: $exported)';
}


}

/// @nodoc
abstract mixin class _$CsvExportStateCopyWith<$Res> implements $CsvExportStateCopyWith<$Res> {
  factory _$CsvExportStateCopyWith(_CsvExportState value, $Res Function(_CsvExportState) _then) = __$CsvExportStateCopyWithImpl;
@override @useResult
$Res call({
 CsvExportPeriod period, DateTime? customStart, DateTime? customEnd, bool busy, CsvExportOutcome? outcome, int exported
});




}
/// @nodoc
class __$CsvExportStateCopyWithImpl<$Res>
    implements _$CsvExportStateCopyWith<$Res> {
  __$CsvExportStateCopyWithImpl(this._self, this._then);

  final _CsvExportState _self;
  final $Res Function(_CsvExportState) _then;

/// Create a copy of CsvExportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? customStart = freezed,Object? customEnd = freezed,Object? busy = null,Object? outcome = freezed,Object? exported = null,}) {
  return _then(_CsvExportState(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as CsvExportPeriod,customStart: freezed == customStart ? _self.customStart : customStart // ignore: cast_nullable_to_non_nullable
as DateTime?,customEnd: freezed == customEnd ? _self.customEnd : customEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as CsvExportOutcome?,exported: null == exported ? _self.exported : exported // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
