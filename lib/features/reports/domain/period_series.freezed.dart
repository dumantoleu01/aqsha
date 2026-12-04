// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'period_series.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PeriodTotal {

 PeriodRange get range; int get totalMinor;
/// Create a copy of PeriodTotal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeriodTotalCopyWith<PeriodTotal> get copyWith => _$PeriodTotalCopyWithImpl<PeriodTotal>(this as PeriodTotal, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeriodTotal&&(identical(other.range, range) || other.range == range)&&(identical(other.totalMinor, totalMinor) || other.totalMinor == totalMinor));
}


@override
int get hashCode => Object.hash(runtimeType,range,totalMinor);

@override
String toString() {
  return 'PeriodTotal(range: $range, totalMinor: $totalMinor)';
}


}

/// @nodoc
abstract mixin class $PeriodTotalCopyWith<$Res>  {
  factory $PeriodTotalCopyWith(PeriodTotal value, $Res Function(PeriodTotal) _then) = _$PeriodTotalCopyWithImpl;
@useResult
$Res call({
 PeriodRange range, int totalMinor
});




}
/// @nodoc
class _$PeriodTotalCopyWithImpl<$Res>
    implements $PeriodTotalCopyWith<$Res> {
  _$PeriodTotalCopyWithImpl(this._self, this._then);

  final PeriodTotal _self;
  final $Res Function(PeriodTotal) _then;

/// Create a copy of PeriodTotal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? range = null,Object? totalMinor = null,}) {
  return _then(_self.copyWith(
range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as PeriodRange,totalMinor: null == totalMinor ? _self.totalMinor : totalMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PeriodTotal].
extension PeriodTotalPatterns on PeriodTotal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeriodTotal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeriodTotal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeriodTotal value)  $default,){
final _that = this;
switch (_that) {
case _PeriodTotal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeriodTotal value)?  $default,){
final _that = this;
switch (_that) {
case _PeriodTotal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PeriodRange range,  int totalMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeriodTotal() when $default != null:
return $default(_that.range,_that.totalMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PeriodRange range,  int totalMinor)  $default,) {final _that = this;
switch (_that) {
case _PeriodTotal():
return $default(_that.range,_that.totalMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PeriodRange range,  int totalMinor)?  $default,) {final _that = this;
switch (_that) {
case _PeriodTotal() when $default != null:
return $default(_that.range,_that.totalMinor);case _:
  return null;

}
}

}

/// @nodoc


class _PeriodTotal implements PeriodTotal {
  const _PeriodTotal({required this.range, required this.totalMinor});
  

@override final  PeriodRange range;
@override final  int totalMinor;

/// Create a copy of PeriodTotal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeriodTotalCopyWith<_PeriodTotal> get copyWith => __$PeriodTotalCopyWithImpl<_PeriodTotal>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeriodTotal&&(identical(other.range, range) || other.range == range)&&(identical(other.totalMinor, totalMinor) || other.totalMinor == totalMinor));
}


@override
int get hashCode => Object.hash(runtimeType,range,totalMinor);

@override
String toString() {
  return 'PeriodTotal(range: $range, totalMinor: $totalMinor)';
}


}

/// @nodoc
abstract mixin class _$PeriodTotalCopyWith<$Res> implements $PeriodTotalCopyWith<$Res> {
  factory _$PeriodTotalCopyWith(_PeriodTotal value, $Res Function(_PeriodTotal) _then) = __$PeriodTotalCopyWithImpl;
@override @useResult
$Res call({
 PeriodRange range, int totalMinor
});




}
/// @nodoc
class __$PeriodTotalCopyWithImpl<$Res>
    implements _$PeriodTotalCopyWith<$Res> {
  __$PeriodTotalCopyWithImpl(this._self, this._then);

  final _PeriodTotal _self;
  final $Res Function(_PeriodTotal) _then;

/// Create a copy of PeriodTotal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? range = null,Object? totalMinor = null,}) {
  return _then(_PeriodTotal(
range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as PeriodRange,totalMinor: null == totalMinor ? _self.totalMinor : totalMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$PeriodSeries {

 List<PeriodTotal> get points;/// Среднее по завершённым периодам ряда; таких нет — `null`.
 int? get averageMinor;/// Выбранный период идёт сейчас и прошла хотя бы четверть его дней:
/// сумма к концу по нынешнему темпу. Раньше темп ни о чём не говорит
/// (аренда 1-го числа превратила бы месяц в миллион).
 int? get forecastMinor;
/// Create a copy of PeriodSeries
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeriodSeriesCopyWith<PeriodSeries> get copyWith => _$PeriodSeriesCopyWithImpl<PeriodSeries>(this as PeriodSeries, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeriodSeries&&const DeepCollectionEquality().equals(other.points, points)&&(identical(other.averageMinor, averageMinor) || other.averageMinor == averageMinor)&&(identical(other.forecastMinor, forecastMinor) || other.forecastMinor == forecastMinor));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(points),averageMinor,forecastMinor);

@override
String toString() {
  return 'PeriodSeries(points: $points, averageMinor: $averageMinor, forecastMinor: $forecastMinor)';
}


}

/// @nodoc
abstract mixin class $PeriodSeriesCopyWith<$Res>  {
  factory $PeriodSeriesCopyWith(PeriodSeries value, $Res Function(PeriodSeries) _then) = _$PeriodSeriesCopyWithImpl;
@useResult
$Res call({
 List<PeriodTotal> points, int? averageMinor, int? forecastMinor
});




}
/// @nodoc
class _$PeriodSeriesCopyWithImpl<$Res>
    implements $PeriodSeriesCopyWith<$Res> {
  _$PeriodSeriesCopyWithImpl(this._self, this._then);

  final PeriodSeries _self;
  final $Res Function(PeriodSeries) _then;

/// Create a copy of PeriodSeries
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? points = null,Object? averageMinor = freezed,Object? forecastMinor = freezed,}) {
  return _then(_self.copyWith(
points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as List<PeriodTotal>,averageMinor: freezed == averageMinor ? _self.averageMinor : averageMinor // ignore: cast_nullable_to_non_nullable
as int?,forecastMinor: freezed == forecastMinor ? _self.forecastMinor : forecastMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PeriodSeries].
extension PeriodSeriesPatterns on PeriodSeries {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeriodSeries value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeriodSeries() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeriodSeries value)  $default,){
final _that = this;
switch (_that) {
case _PeriodSeries():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeriodSeries value)?  $default,){
final _that = this;
switch (_that) {
case _PeriodSeries() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PeriodTotal> points,  int? averageMinor,  int? forecastMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeriodSeries() when $default != null:
return $default(_that.points,_that.averageMinor,_that.forecastMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PeriodTotal> points,  int? averageMinor,  int? forecastMinor)  $default,) {final _that = this;
switch (_that) {
case _PeriodSeries():
return $default(_that.points,_that.averageMinor,_that.forecastMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PeriodTotal> points,  int? averageMinor,  int? forecastMinor)?  $default,) {final _that = this;
switch (_that) {
case _PeriodSeries() when $default != null:
return $default(_that.points,_that.averageMinor,_that.forecastMinor);case _:
  return null;

}
}

}

/// @nodoc


class _PeriodSeries extends PeriodSeries {
  const _PeriodSeries({required final  List<PeriodTotal> points, this.averageMinor, this.forecastMinor}): _points = points,super._();
  

 final  List<PeriodTotal> _points;
@override List<PeriodTotal> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}

/// Среднее по завершённым периодам ряда; таких нет — `null`.
@override final  int? averageMinor;
/// Выбранный период идёт сейчас и прошла хотя бы четверть его дней:
/// сумма к концу по нынешнему темпу. Раньше темп ни о чём не говорит
/// (аренда 1-го числа превратила бы месяц в миллион).
@override final  int? forecastMinor;

/// Create a copy of PeriodSeries
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeriodSeriesCopyWith<_PeriodSeries> get copyWith => __$PeriodSeriesCopyWithImpl<_PeriodSeries>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeriodSeries&&const DeepCollectionEquality().equals(other._points, _points)&&(identical(other.averageMinor, averageMinor) || other.averageMinor == averageMinor)&&(identical(other.forecastMinor, forecastMinor) || other.forecastMinor == forecastMinor));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_points),averageMinor,forecastMinor);

@override
String toString() {
  return 'PeriodSeries(points: $points, averageMinor: $averageMinor, forecastMinor: $forecastMinor)';
}


}

/// @nodoc
abstract mixin class _$PeriodSeriesCopyWith<$Res> implements $PeriodSeriesCopyWith<$Res> {
  factory _$PeriodSeriesCopyWith(_PeriodSeries value, $Res Function(_PeriodSeries) _then) = __$PeriodSeriesCopyWithImpl;
@override @useResult
$Res call({
 List<PeriodTotal> points, int? averageMinor, int? forecastMinor
});




}
/// @nodoc
class __$PeriodSeriesCopyWithImpl<$Res>
    implements _$PeriodSeriesCopyWith<$Res> {
  __$PeriodSeriesCopyWithImpl(this._self, this._then);

  final _PeriodSeries _self;
  final $Res Function(_PeriodSeries) _then;

/// Create a copy of PeriodSeries
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? points = null,Object? averageMinor = freezed,Object? forecastMinor = freezed,}) {
  return _then(_PeriodSeries(
points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<PeriodTotal>,averageMinor: freezed == averageMinor ? _self.averageMinor : averageMinor // ignore: cast_nullable_to_non_nullable
as int?,forecastMinor: freezed == forecastMinor ? _self.forecastMinor : forecastMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
