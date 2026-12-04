// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'year_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthStat {

 CalendarMonth get month; int get incomeMinor; int get expenseMinor;
/// Create a copy of MonthStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthStatCopyWith<MonthStat> get copyWith => _$MonthStatCopyWithImpl<MonthStat>(this as MonthStat, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthStat&&(identical(other.month, month) || other.month == month)&&(identical(other.incomeMinor, incomeMinor) || other.incomeMinor == incomeMinor)&&(identical(other.expenseMinor, expenseMinor) || other.expenseMinor == expenseMinor));
}


@override
int get hashCode => Object.hash(runtimeType,month,incomeMinor,expenseMinor);

@override
String toString() {
  return 'MonthStat(month: $month, incomeMinor: $incomeMinor, expenseMinor: $expenseMinor)';
}


}

/// @nodoc
abstract mixin class $MonthStatCopyWith<$Res>  {
  factory $MonthStatCopyWith(MonthStat value, $Res Function(MonthStat) _then) = _$MonthStatCopyWithImpl;
@useResult
$Res call({
 CalendarMonth month, int incomeMinor, int expenseMinor
});




}
/// @nodoc
class _$MonthStatCopyWithImpl<$Res>
    implements $MonthStatCopyWith<$Res> {
  _$MonthStatCopyWithImpl(this._self, this._then);

  final MonthStat _self;
  final $Res Function(MonthStat) _then;

/// Create a copy of MonthStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? incomeMinor = null,Object? expenseMinor = null,}) {
  return _then(_self.copyWith(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonth,incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthStat].
extension MonthStatPatterns on MonthStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthStat value)  $default,){
final _that = this;
switch (_that) {
case _MonthStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthStat value)?  $default,){
final _that = this;
switch (_that) {
case _MonthStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CalendarMonth month,  int incomeMinor,  int expenseMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthStat() when $default != null:
return $default(_that.month,_that.incomeMinor,_that.expenseMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CalendarMonth month,  int incomeMinor,  int expenseMinor)  $default,) {final _that = this;
switch (_that) {
case _MonthStat():
return $default(_that.month,_that.incomeMinor,_that.expenseMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CalendarMonth month,  int incomeMinor,  int expenseMinor)?  $default,) {final _that = this;
switch (_that) {
case _MonthStat() when $default != null:
return $default(_that.month,_that.incomeMinor,_that.expenseMinor);case _:
  return null;

}
}

}

/// @nodoc


class _MonthStat extends MonthStat {
  const _MonthStat({required this.month, required this.incomeMinor, required this.expenseMinor}): super._();
  

@override final  CalendarMonth month;
@override final  int incomeMinor;
@override final  int expenseMinor;

/// Create a copy of MonthStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthStatCopyWith<_MonthStat> get copyWith => __$MonthStatCopyWithImpl<_MonthStat>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthStat&&(identical(other.month, month) || other.month == month)&&(identical(other.incomeMinor, incomeMinor) || other.incomeMinor == incomeMinor)&&(identical(other.expenseMinor, expenseMinor) || other.expenseMinor == expenseMinor));
}


@override
int get hashCode => Object.hash(runtimeType,month,incomeMinor,expenseMinor);

@override
String toString() {
  return 'MonthStat(month: $month, incomeMinor: $incomeMinor, expenseMinor: $expenseMinor)';
}


}

/// @nodoc
abstract mixin class _$MonthStatCopyWith<$Res> implements $MonthStatCopyWith<$Res> {
  factory _$MonthStatCopyWith(_MonthStat value, $Res Function(_MonthStat) _then) = __$MonthStatCopyWithImpl;
@override @useResult
$Res call({
 CalendarMonth month, int incomeMinor, int expenseMinor
});




}
/// @nodoc
class __$MonthStatCopyWithImpl<$Res>
    implements _$MonthStatCopyWith<$Res> {
  __$MonthStatCopyWithImpl(this._self, this._then);

  final _MonthStat _self;
  final $Res Function(_MonthStat) _then;

/// Create a copy of MonthStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? incomeMinor = null,Object? expenseMinor = null,}) {
  return _then(_MonthStat(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonth,incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$YearStats {

 int get year; List<MonthStat> get months;/// Можно листать на год вперёд (этот год — не последний).
 bool get canGoNext;
/// Create a copy of YearStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$YearStatsCopyWith<YearStats> get copyWith => _$YearStatsCopyWithImpl<YearStats>(this as YearStats, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YearStats&&(identical(other.year, year) || other.year == year)&&const DeepCollectionEquality().equals(other.months, months)&&(identical(other.canGoNext, canGoNext) || other.canGoNext == canGoNext));
}


@override
int get hashCode => Object.hash(runtimeType,year,const DeepCollectionEquality().hash(months),canGoNext);

@override
String toString() {
  return 'YearStats(year: $year, months: $months, canGoNext: $canGoNext)';
}


}

/// @nodoc
abstract mixin class $YearStatsCopyWith<$Res>  {
  factory $YearStatsCopyWith(YearStats value, $Res Function(YearStats) _then) = _$YearStatsCopyWithImpl;
@useResult
$Res call({
 int year, List<MonthStat> months, bool canGoNext
});




}
/// @nodoc
class _$YearStatsCopyWithImpl<$Res>
    implements $YearStatsCopyWith<$Res> {
  _$YearStatsCopyWithImpl(this._self, this._then);

  final YearStats _self;
  final $Res Function(YearStats) _then;

/// Create a copy of YearStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? months = null,Object? canGoNext = null,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,months: null == months ? _self.months : months // ignore: cast_nullable_to_non_nullable
as List<MonthStat>,canGoNext: null == canGoNext ? _self.canGoNext : canGoNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [YearStats].
extension YearStatsPatterns on YearStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _YearStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _YearStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _YearStats value)  $default,){
final _that = this;
switch (_that) {
case _YearStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _YearStats value)?  $default,){
final _that = this;
switch (_that) {
case _YearStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  List<MonthStat> months,  bool canGoNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _YearStats() when $default != null:
return $default(_that.year,_that.months,_that.canGoNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  List<MonthStat> months,  bool canGoNext)  $default,) {final _that = this;
switch (_that) {
case _YearStats():
return $default(_that.year,_that.months,_that.canGoNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  List<MonthStat> months,  bool canGoNext)?  $default,) {final _that = this;
switch (_that) {
case _YearStats() when $default != null:
return $default(_that.year,_that.months,_that.canGoNext);case _:
  return null;

}
}

}

/// @nodoc


class _YearStats extends YearStats {
  const _YearStats({required this.year, required final  List<MonthStat> months, required this.canGoNext}): _months = months,super._();
  

@override final  int year;
 final  List<MonthStat> _months;
@override List<MonthStat> get months {
  if (_months is EqualUnmodifiableListView) return _months;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_months);
}

/// Можно листать на год вперёд (этот год — не последний).
@override final  bool canGoNext;

/// Create a copy of YearStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$YearStatsCopyWith<_YearStats> get copyWith => __$YearStatsCopyWithImpl<_YearStats>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _YearStats&&(identical(other.year, year) || other.year == year)&&const DeepCollectionEquality().equals(other._months, _months)&&(identical(other.canGoNext, canGoNext) || other.canGoNext == canGoNext));
}


@override
int get hashCode => Object.hash(runtimeType,year,const DeepCollectionEquality().hash(_months),canGoNext);

@override
String toString() {
  return 'YearStats(year: $year, months: $months, canGoNext: $canGoNext)';
}


}

/// @nodoc
abstract mixin class _$YearStatsCopyWith<$Res> implements $YearStatsCopyWith<$Res> {
  factory _$YearStatsCopyWith(_YearStats value, $Res Function(_YearStats) _then) = __$YearStatsCopyWithImpl;
@override @useResult
$Res call({
 int year, List<MonthStat> months, bool canGoNext
});




}
/// @nodoc
class __$YearStatsCopyWithImpl<$Res>
    implements _$YearStatsCopyWith<$Res> {
  __$YearStatsCopyWithImpl(this._self, this._then);

  final _YearStats _self;
  final $Res Function(_YearStats) _then;

/// Create a copy of YearStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? months = null,Object? canGoNext = null,}) {
  return _then(_YearStats(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,months: null == months ? _self._months : months // ignore: cast_nullable_to_non_nullable
as List<MonthStat>,canGoNext: null == canGoNext ? _self.canGoNext : canGoNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
