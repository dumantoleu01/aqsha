// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'charts_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChartsState {

 EntryType get kind; PeriodRange get selected;/// Сегодня — граница «будущих» периодов, темпа и прогноза.
 DateTime get today;/// Отчёт выбранного периода; `null` — ещё считается.
 ChartsReport? get report;
/// Create a copy of ChartsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChartsStateCopyWith<ChartsState> get copyWith => _$ChartsStateCopyWithImpl<ChartsState>(this as ChartsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChartsState&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.selected, selected) || other.selected == selected)&&(identical(other.today, today) || other.today == today)&&(identical(other.report, report) || other.report == report));
}


@override
int get hashCode => Object.hash(runtimeType,kind,selected,today,report);

@override
String toString() {
  return 'ChartsState(kind: $kind, selected: $selected, today: $today, report: $report)';
}


}

/// @nodoc
abstract mixin class $ChartsStateCopyWith<$Res>  {
  factory $ChartsStateCopyWith(ChartsState value, $Res Function(ChartsState) _then) = _$ChartsStateCopyWithImpl;
@useResult
$Res call({
 EntryType kind, PeriodRange selected, DateTime today, ChartsReport? report
});


$ChartsReportCopyWith<$Res>? get report;

}
/// @nodoc
class _$ChartsStateCopyWithImpl<$Res>
    implements $ChartsStateCopyWith<$Res> {
  _$ChartsStateCopyWithImpl(this._self, this._then);

  final ChartsState _self;
  final $Res Function(ChartsState) _then;

/// Create a copy of ChartsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? selected = null,Object? today = null,Object? report = freezed,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EntryType,selected: null == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as PeriodRange,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,report: freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as ChartsReport?,
  ));
}
/// Create a copy of ChartsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChartsReportCopyWith<$Res>? get report {
    if (_self.report == null) {
    return null;
  }

  return $ChartsReportCopyWith<$Res>(_self.report!, (value) {
    return _then(_self.copyWith(report: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChartsState].
extension ChartsStatePatterns on ChartsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChartsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChartsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChartsState value)  $default,){
final _that = this;
switch (_that) {
case _ChartsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChartsState value)?  $default,){
final _that = this;
switch (_that) {
case _ChartsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EntryType kind,  PeriodRange selected,  DateTime today,  ChartsReport? report)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChartsState() when $default != null:
return $default(_that.kind,_that.selected,_that.today,_that.report);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EntryType kind,  PeriodRange selected,  DateTime today,  ChartsReport? report)  $default,) {final _that = this;
switch (_that) {
case _ChartsState():
return $default(_that.kind,_that.selected,_that.today,_that.report);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EntryType kind,  PeriodRange selected,  DateTime today,  ChartsReport? report)?  $default,) {final _that = this;
switch (_that) {
case _ChartsState() when $default != null:
return $default(_that.kind,_that.selected,_that.today,_that.report);case _:
  return null;

}
}

}

/// @nodoc


class _ChartsState extends ChartsState {
  const _ChartsState({this.kind = EntryType.expense, required this.selected, required this.today, this.report}): super._();
  

@override@JsonKey() final  EntryType kind;
@override final  PeriodRange selected;
/// Сегодня — граница «будущих» периодов, темпа и прогноза.
@override final  DateTime today;
/// Отчёт выбранного периода; `null` — ещё считается.
@override final  ChartsReport? report;

/// Create a copy of ChartsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChartsStateCopyWith<_ChartsState> get copyWith => __$ChartsStateCopyWithImpl<_ChartsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChartsState&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.selected, selected) || other.selected == selected)&&(identical(other.today, today) || other.today == today)&&(identical(other.report, report) || other.report == report));
}


@override
int get hashCode => Object.hash(runtimeType,kind,selected,today,report);

@override
String toString() {
  return 'ChartsState(kind: $kind, selected: $selected, today: $today, report: $report)';
}


}

/// @nodoc
abstract mixin class _$ChartsStateCopyWith<$Res> implements $ChartsStateCopyWith<$Res> {
  factory _$ChartsStateCopyWith(_ChartsState value, $Res Function(_ChartsState) _then) = __$ChartsStateCopyWithImpl;
@override @useResult
$Res call({
 EntryType kind, PeriodRange selected, DateTime today, ChartsReport? report
});


@override $ChartsReportCopyWith<$Res>? get report;

}
/// @nodoc
class __$ChartsStateCopyWithImpl<$Res>
    implements _$ChartsStateCopyWith<$Res> {
  __$ChartsStateCopyWithImpl(this._self, this._then);

  final _ChartsState _self;
  final $Res Function(_ChartsState) _then;

/// Create a copy of ChartsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? selected = null,Object? today = null,Object? report = freezed,}) {
  return _then(_ChartsState(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EntryType,selected: null == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as PeriodRange,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,report: freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as ChartsReport?,
  ));
}

/// Create a copy of ChartsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChartsReportCopyWith<$Res>? get report {
    if (_self.report == null) {
    return null;
  }

  return $ChartsReportCopyWith<$Res>(_self.report!, (value) {
    return _then(_self.copyWith(report: value));
  });
}
}

// dart format on
