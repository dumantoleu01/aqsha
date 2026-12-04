// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'charts_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChartsReport {

 CategoryBreakdown get breakdown; PeriodSeries get series; PeriodComparison get comparison;
/// Create a copy of ChartsReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChartsReportCopyWith<ChartsReport> get copyWith => _$ChartsReportCopyWithImpl<ChartsReport>(this as ChartsReport, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChartsReport&&(identical(other.breakdown, breakdown) || other.breakdown == breakdown)&&(identical(other.series, series) || other.series == series)&&(identical(other.comparison, comparison) || other.comparison == comparison));
}


@override
int get hashCode => Object.hash(runtimeType,breakdown,series,comparison);

@override
String toString() {
  return 'ChartsReport(breakdown: $breakdown, series: $series, comparison: $comparison)';
}


}

/// @nodoc
abstract mixin class $ChartsReportCopyWith<$Res>  {
  factory $ChartsReportCopyWith(ChartsReport value, $Res Function(ChartsReport) _then) = _$ChartsReportCopyWithImpl;
@useResult
$Res call({
 CategoryBreakdown breakdown, PeriodSeries series, PeriodComparison comparison
});


$CategoryBreakdownCopyWith<$Res> get breakdown;$PeriodSeriesCopyWith<$Res> get series;$PeriodComparisonCopyWith<$Res> get comparison;

}
/// @nodoc
class _$ChartsReportCopyWithImpl<$Res>
    implements $ChartsReportCopyWith<$Res> {
  _$ChartsReportCopyWithImpl(this._self, this._then);

  final ChartsReport _self;
  final $Res Function(ChartsReport) _then;

/// Create a copy of ChartsReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? breakdown = null,Object? series = null,Object? comparison = null,}) {
  return _then(_self.copyWith(
breakdown: null == breakdown ? _self.breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as CategoryBreakdown,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as PeriodSeries,comparison: null == comparison ? _self.comparison : comparison // ignore: cast_nullable_to_non_nullable
as PeriodComparison,
  ));
}
/// Create a copy of ChartsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryBreakdownCopyWith<$Res> get breakdown {
  
  return $CategoryBreakdownCopyWith<$Res>(_self.breakdown, (value) {
    return _then(_self.copyWith(breakdown: value));
  });
}/// Create a copy of ChartsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeriodSeriesCopyWith<$Res> get series {
  
  return $PeriodSeriesCopyWith<$Res>(_self.series, (value) {
    return _then(_self.copyWith(series: value));
  });
}/// Create a copy of ChartsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeriodComparisonCopyWith<$Res> get comparison {
  
  return $PeriodComparisonCopyWith<$Res>(_self.comparison, (value) {
    return _then(_self.copyWith(comparison: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChartsReport].
extension ChartsReportPatterns on ChartsReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChartsReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChartsReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChartsReport value)  $default,){
final _that = this;
switch (_that) {
case _ChartsReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChartsReport value)?  $default,){
final _that = this;
switch (_that) {
case _ChartsReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CategoryBreakdown breakdown,  PeriodSeries series,  PeriodComparison comparison)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChartsReport() when $default != null:
return $default(_that.breakdown,_that.series,_that.comparison);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CategoryBreakdown breakdown,  PeriodSeries series,  PeriodComparison comparison)  $default,) {final _that = this;
switch (_that) {
case _ChartsReport():
return $default(_that.breakdown,_that.series,_that.comparison);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CategoryBreakdown breakdown,  PeriodSeries series,  PeriodComparison comparison)?  $default,) {final _that = this;
switch (_that) {
case _ChartsReport() when $default != null:
return $default(_that.breakdown,_that.series,_that.comparison);case _:
  return null;

}
}

}

/// @nodoc


class _ChartsReport extends ChartsReport {
  const _ChartsReport({required this.breakdown, required this.series, required this.comparison}): super._();
  

@override final  CategoryBreakdown breakdown;
@override final  PeriodSeries series;
@override final  PeriodComparison comparison;

/// Create a copy of ChartsReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChartsReportCopyWith<_ChartsReport> get copyWith => __$ChartsReportCopyWithImpl<_ChartsReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChartsReport&&(identical(other.breakdown, breakdown) || other.breakdown == breakdown)&&(identical(other.series, series) || other.series == series)&&(identical(other.comparison, comparison) || other.comparison == comparison));
}


@override
int get hashCode => Object.hash(runtimeType,breakdown,series,comparison);

@override
String toString() {
  return 'ChartsReport(breakdown: $breakdown, series: $series, comparison: $comparison)';
}


}

/// @nodoc
abstract mixin class _$ChartsReportCopyWith<$Res> implements $ChartsReportCopyWith<$Res> {
  factory _$ChartsReportCopyWith(_ChartsReport value, $Res Function(_ChartsReport) _then) = __$ChartsReportCopyWithImpl;
@override @useResult
$Res call({
 CategoryBreakdown breakdown, PeriodSeries series, PeriodComparison comparison
});


@override $CategoryBreakdownCopyWith<$Res> get breakdown;@override $PeriodSeriesCopyWith<$Res> get series;@override $PeriodComparisonCopyWith<$Res> get comparison;

}
/// @nodoc
class __$ChartsReportCopyWithImpl<$Res>
    implements _$ChartsReportCopyWith<$Res> {
  __$ChartsReportCopyWithImpl(this._self, this._then);

  final _ChartsReport _self;
  final $Res Function(_ChartsReport) _then;

/// Create a copy of ChartsReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? breakdown = null,Object? series = null,Object? comparison = null,}) {
  return _then(_ChartsReport(
breakdown: null == breakdown ? _self.breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as CategoryBreakdown,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as PeriodSeries,comparison: null == comparison ? _self.comparison : comparison // ignore: cast_nullable_to_non_nullable
as PeriodComparison,
  ));
}

/// Create a copy of ChartsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryBreakdownCopyWith<$Res> get breakdown {
  
  return $CategoryBreakdownCopyWith<$Res>(_self.breakdown, (value) {
    return _then(_self.copyWith(breakdown: value));
  });
}/// Create a copy of ChartsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeriodSeriesCopyWith<$Res> get series {
  
  return $PeriodSeriesCopyWith<$Res>(_self.series, (value) {
    return _then(_self.copyWith(series: value));
  });
}/// Create a copy of ChartsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PeriodComparisonCopyWith<$Res> get comparison {
  
  return $PeriodComparisonCopyWith<$Res>(_self.comparison, (value) {
    return _then(_self.copyWith(comparison: value));
  });
}
}

// dart format on
