// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'table_export_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TableExportState {

/// Excel — все данные, CSV — только операции.
 ExportFormat get format; TableExportPeriod get period;/// Свой период: первый и последний день.
 DateTime? get customStart; DateTime? get customEnd; bool get busy; TableExportOutcome? get outcome;/// Сколько операций сохранено.
 int get exported;
/// Create a copy of TableExportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TableExportStateCopyWith<TableExportState> get copyWith => _$TableExportStateCopyWithImpl<TableExportState>(this as TableExportState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableExportState&&(identical(other.format, format) || other.format == format)&&(identical(other.period, period) || other.period == period)&&(identical(other.customStart, customStart) || other.customStart == customStart)&&(identical(other.customEnd, customEnd) || other.customEnd == customEnd)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.exported, exported) || other.exported == exported));
}


@override
int get hashCode => Object.hash(runtimeType,format,period,customStart,customEnd,busy,outcome,exported);

@override
String toString() {
  return 'TableExportState(format: $format, period: $period, customStart: $customStart, customEnd: $customEnd, busy: $busy, outcome: $outcome, exported: $exported)';
}


}

/// @nodoc
abstract mixin class $TableExportStateCopyWith<$Res>  {
  factory $TableExportStateCopyWith(TableExportState value, $Res Function(TableExportState) _then) = _$TableExportStateCopyWithImpl;
@useResult
$Res call({
 ExportFormat format, TableExportPeriod period, DateTime? customStart, DateTime? customEnd, bool busy, TableExportOutcome? outcome, int exported
});




}
/// @nodoc
class _$TableExportStateCopyWithImpl<$Res>
    implements $TableExportStateCopyWith<$Res> {
  _$TableExportStateCopyWithImpl(this._self, this._then);

  final TableExportState _self;
  final $Res Function(TableExportState) _then;

/// Create a copy of TableExportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? format = null,Object? period = null,Object? customStart = freezed,Object? customEnd = freezed,Object? busy = null,Object? outcome = freezed,Object? exported = null,}) {
  return _then(_self.copyWith(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as ExportFormat,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as TableExportPeriod,customStart: freezed == customStart ? _self.customStart : customStart // ignore: cast_nullable_to_non_nullable
as DateTime?,customEnd: freezed == customEnd ? _self.customEnd : customEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as TableExportOutcome?,exported: null == exported ? _self.exported : exported // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TableExportState].
extension TableExportStatePatterns on TableExportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TableExportState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TableExportState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TableExportState value)  $default,){
final _that = this;
switch (_that) {
case _TableExportState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TableExportState value)?  $default,){
final _that = this;
switch (_that) {
case _TableExportState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ExportFormat format,  TableExportPeriod period,  DateTime? customStart,  DateTime? customEnd,  bool busy,  TableExportOutcome? outcome,  int exported)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TableExportState() when $default != null:
return $default(_that.format,_that.period,_that.customStart,_that.customEnd,_that.busy,_that.outcome,_that.exported);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ExportFormat format,  TableExportPeriod period,  DateTime? customStart,  DateTime? customEnd,  bool busy,  TableExportOutcome? outcome,  int exported)  $default,) {final _that = this;
switch (_that) {
case _TableExportState():
return $default(_that.format,_that.period,_that.customStart,_that.customEnd,_that.busy,_that.outcome,_that.exported);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ExportFormat format,  TableExportPeriod period,  DateTime? customStart,  DateTime? customEnd,  bool busy,  TableExportOutcome? outcome,  int exported)?  $default,) {final _that = this;
switch (_that) {
case _TableExportState() when $default != null:
return $default(_that.format,_that.period,_that.customStart,_that.customEnd,_that.busy,_that.outcome,_that.exported);case _:
  return null;

}
}

}

/// @nodoc


class _TableExportState implements TableExportState {
  const _TableExportState({this.format = ExportFormat.xlsx, this.period = TableExportPeriod.thisYear, this.customStart, this.customEnd, this.busy = false, this.outcome, this.exported = 0});
  

/// Excel — все данные, CSV — только операции.
@override@JsonKey() final  ExportFormat format;
@override@JsonKey() final  TableExportPeriod period;
/// Свой период: первый и последний день.
@override final  DateTime? customStart;
@override final  DateTime? customEnd;
@override@JsonKey() final  bool busy;
@override final  TableExportOutcome? outcome;
/// Сколько операций сохранено.
@override@JsonKey() final  int exported;

/// Create a copy of TableExportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TableExportStateCopyWith<_TableExportState> get copyWith => __$TableExportStateCopyWithImpl<_TableExportState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TableExportState&&(identical(other.format, format) || other.format == format)&&(identical(other.period, period) || other.period == period)&&(identical(other.customStart, customStart) || other.customStart == customStart)&&(identical(other.customEnd, customEnd) || other.customEnd == customEnd)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.exported, exported) || other.exported == exported));
}


@override
int get hashCode => Object.hash(runtimeType,format,period,customStart,customEnd,busy,outcome,exported);

@override
String toString() {
  return 'TableExportState(format: $format, period: $period, customStart: $customStart, customEnd: $customEnd, busy: $busy, outcome: $outcome, exported: $exported)';
}


}

/// @nodoc
abstract mixin class _$TableExportStateCopyWith<$Res> implements $TableExportStateCopyWith<$Res> {
  factory _$TableExportStateCopyWith(_TableExportState value, $Res Function(_TableExportState) _then) = __$TableExportStateCopyWithImpl;
@override @useResult
$Res call({
 ExportFormat format, TableExportPeriod period, DateTime? customStart, DateTime? customEnd, bool busy, TableExportOutcome? outcome, int exported
});




}
/// @nodoc
class __$TableExportStateCopyWithImpl<$Res>
    implements _$TableExportStateCopyWith<$Res> {
  __$TableExportStateCopyWithImpl(this._self, this._then);

  final _TableExportState _self;
  final $Res Function(_TableExportState) _then;

/// Create a copy of TableExportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? format = null,Object? period = null,Object? customStart = freezed,Object? customEnd = freezed,Object? busy = null,Object? outcome = freezed,Object? exported = null,}) {
  return _then(_TableExportState(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as ExportFormat,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as TableExportPeriod,customStart: freezed == customStart ? _self.customStart : customStart // ignore: cast_nullable_to_non_nullable
as DateTime?,customEnd: freezed == customEnd ? _self.customEnd : customEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as TableExportOutcome?,exported: null == exported ? _self.exported : exported // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
