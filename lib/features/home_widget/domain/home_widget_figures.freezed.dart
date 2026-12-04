// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_widget_figures.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeWidgetFigures {

/// «Сегодня» снимка (полночь): назавтра виджет покажет 0, а не
/// вчерашнюю сумму.
 DateTime get date; int get day; int get daysInMonth; int get spentTodayMinor;/// Можно потратить сегодня всего; `null` — ни бюджетов, ни дохода.
 int? get allowanceMinor;/// То же на завтра, если сегодня больше не тратить; `null` — завтра
/// уже другой месяц или считать не из чего.
 int? get tomorrowAllowanceMinor; int get monthSpentMinor;/// Общий бюджет месяца; `null` — не задан.
 int? get budgetLimitMinor;
/// Create a copy of HomeWidgetFigures
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeWidgetFiguresCopyWith<HomeWidgetFigures> get copyWith => _$HomeWidgetFiguresCopyWithImpl<HomeWidgetFigures>(this as HomeWidgetFigures, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeWidgetFigures&&(identical(other.date, date) || other.date == date)&&(identical(other.day, day) || other.day == day)&&(identical(other.daysInMonth, daysInMonth) || other.daysInMonth == daysInMonth)&&(identical(other.spentTodayMinor, spentTodayMinor) || other.spentTodayMinor == spentTodayMinor)&&(identical(other.allowanceMinor, allowanceMinor) || other.allowanceMinor == allowanceMinor)&&(identical(other.tomorrowAllowanceMinor, tomorrowAllowanceMinor) || other.tomorrowAllowanceMinor == tomorrowAllowanceMinor)&&(identical(other.monthSpentMinor, monthSpentMinor) || other.monthSpentMinor == monthSpentMinor)&&(identical(other.budgetLimitMinor, budgetLimitMinor) || other.budgetLimitMinor == budgetLimitMinor));
}


@override
int get hashCode => Object.hash(runtimeType,date,day,daysInMonth,spentTodayMinor,allowanceMinor,tomorrowAllowanceMinor,monthSpentMinor,budgetLimitMinor);

@override
String toString() {
  return 'HomeWidgetFigures(date: $date, day: $day, daysInMonth: $daysInMonth, spentTodayMinor: $spentTodayMinor, allowanceMinor: $allowanceMinor, tomorrowAllowanceMinor: $tomorrowAllowanceMinor, monthSpentMinor: $monthSpentMinor, budgetLimitMinor: $budgetLimitMinor)';
}


}

/// @nodoc
abstract mixin class $HomeWidgetFiguresCopyWith<$Res>  {
  factory $HomeWidgetFiguresCopyWith(HomeWidgetFigures value, $Res Function(HomeWidgetFigures) _then) = _$HomeWidgetFiguresCopyWithImpl;
@useResult
$Res call({
 DateTime date, int day, int daysInMonth, int spentTodayMinor, int? allowanceMinor, int? tomorrowAllowanceMinor, int monthSpentMinor, int? budgetLimitMinor
});




}
/// @nodoc
class _$HomeWidgetFiguresCopyWithImpl<$Res>
    implements $HomeWidgetFiguresCopyWith<$Res> {
  _$HomeWidgetFiguresCopyWithImpl(this._self, this._then);

  final HomeWidgetFigures _self;
  final $Res Function(HomeWidgetFigures) _then;

/// Create a copy of HomeWidgetFigures
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? day = null,Object? daysInMonth = null,Object? spentTodayMinor = null,Object? allowanceMinor = freezed,Object? tomorrowAllowanceMinor = freezed,Object? monthSpentMinor = null,Object? budgetLimitMinor = freezed,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,daysInMonth: null == daysInMonth ? _self.daysInMonth : daysInMonth // ignore: cast_nullable_to_non_nullable
as int,spentTodayMinor: null == spentTodayMinor ? _self.spentTodayMinor : spentTodayMinor // ignore: cast_nullable_to_non_nullable
as int,allowanceMinor: freezed == allowanceMinor ? _self.allowanceMinor : allowanceMinor // ignore: cast_nullable_to_non_nullable
as int?,tomorrowAllowanceMinor: freezed == tomorrowAllowanceMinor ? _self.tomorrowAllowanceMinor : tomorrowAllowanceMinor // ignore: cast_nullable_to_non_nullable
as int?,monthSpentMinor: null == monthSpentMinor ? _self.monthSpentMinor : monthSpentMinor // ignore: cast_nullable_to_non_nullable
as int,budgetLimitMinor: freezed == budgetLimitMinor ? _self.budgetLimitMinor : budgetLimitMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeWidgetFigures].
extension HomeWidgetFiguresPatterns on HomeWidgetFigures {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeWidgetFigures value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeWidgetFigures() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeWidgetFigures value)  $default,){
final _that = this;
switch (_that) {
case _HomeWidgetFigures():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeWidgetFigures value)?  $default,){
final _that = this;
switch (_that) {
case _HomeWidgetFigures() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int day,  int daysInMonth,  int spentTodayMinor,  int? allowanceMinor,  int? tomorrowAllowanceMinor,  int monthSpentMinor,  int? budgetLimitMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeWidgetFigures() when $default != null:
return $default(_that.date,_that.day,_that.daysInMonth,_that.spentTodayMinor,_that.allowanceMinor,_that.tomorrowAllowanceMinor,_that.monthSpentMinor,_that.budgetLimitMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int day,  int daysInMonth,  int spentTodayMinor,  int? allowanceMinor,  int? tomorrowAllowanceMinor,  int monthSpentMinor,  int? budgetLimitMinor)  $default,) {final _that = this;
switch (_that) {
case _HomeWidgetFigures():
return $default(_that.date,_that.day,_that.daysInMonth,_that.spentTodayMinor,_that.allowanceMinor,_that.tomorrowAllowanceMinor,_that.monthSpentMinor,_that.budgetLimitMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int day,  int daysInMonth,  int spentTodayMinor,  int? allowanceMinor,  int? tomorrowAllowanceMinor,  int monthSpentMinor,  int? budgetLimitMinor)?  $default,) {final _that = this;
switch (_that) {
case _HomeWidgetFigures() when $default != null:
return $default(_that.date,_that.day,_that.daysInMonth,_that.spentTodayMinor,_that.allowanceMinor,_that.tomorrowAllowanceMinor,_that.monthSpentMinor,_that.budgetLimitMinor);case _:
  return null;

}
}

}

/// @nodoc


class _HomeWidgetFigures extends HomeWidgetFigures {
  const _HomeWidgetFigures({required this.date, required this.day, required this.daysInMonth, required this.spentTodayMinor, this.allowanceMinor, this.tomorrowAllowanceMinor, required this.monthSpentMinor, this.budgetLimitMinor}): super._();
  

/// «Сегодня» снимка (полночь): назавтра виджет покажет 0, а не
/// вчерашнюю сумму.
@override final  DateTime date;
@override final  int day;
@override final  int daysInMonth;
@override final  int spentTodayMinor;
/// Можно потратить сегодня всего; `null` — ни бюджетов, ни дохода.
@override final  int? allowanceMinor;
/// То же на завтра, если сегодня больше не тратить; `null` — завтра
/// уже другой месяц или считать не из чего.
@override final  int? tomorrowAllowanceMinor;
@override final  int monthSpentMinor;
/// Общий бюджет месяца; `null` — не задан.
@override final  int? budgetLimitMinor;

/// Create a copy of HomeWidgetFigures
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeWidgetFiguresCopyWith<_HomeWidgetFigures> get copyWith => __$HomeWidgetFiguresCopyWithImpl<_HomeWidgetFigures>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeWidgetFigures&&(identical(other.date, date) || other.date == date)&&(identical(other.day, day) || other.day == day)&&(identical(other.daysInMonth, daysInMonth) || other.daysInMonth == daysInMonth)&&(identical(other.spentTodayMinor, spentTodayMinor) || other.spentTodayMinor == spentTodayMinor)&&(identical(other.allowanceMinor, allowanceMinor) || other.allowanceMinor == allowanceMinor)&&(identical(other.tomorrowAllowanceMinor, tomorrowAllowanceMinor) || other.tomorrowAllowanceMinor == tomorrowAllowanceMinor)&&(identical(other.monthSpentMinor, monthSpentMinor) || other.monthSpentMinor == monthSpentMinor)&&(identical(other.budgetLimitMinor, budgetLimitMinor) || other.budgetLimitMinor == budgetLimitMinor));
}


@override
int get hashCode => Object.hash(runtimeType,date,day,daysInMonth,spentTodayMinor,allowanceMinor,tomorrowAllowanceMinor,monthSpentMinor,budgetLimitMinor);

@override
String toString() {
  return 'HomeWidgetFigures(date: $date, day: $day, daysInMonth: $daysInMonth, spentTodayMinor: $spentTodayMinor, allowanceMinor: $allowanceMinor, tomorrowAllowanceMinor: $tomorrowAllowanceMinor, monthSpentMinor: $monthSpentMinor, budgetLimitMinor: $budgetLimitMinor)';
}


}

/// @nodoc
abstract mixin class _$HomeWidgetFiguresCopyWith<$Res> implements $HomeWidgetFiguresCopyWith<$Res> {
  factory _$HomeWidgetFiguresCopyWith(_HomeWidgetFigures value, $Res Function(_HomeWidgetFigures) _then) = __$HomeWidgetFiguresCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int day, int daysInMonth, int spentTodayMinor, int? allowanceMinor, int? tomorrowAllowanceMinor, int monthSpentMinor, int? budgetLimitMinor
});




}
/// @nodoc
class __$HomeWidgetFiguresCopyWithImpl<$Res>
    implements _$HomeWidgetFiguresCopyWith<$Res> {
  __$HomeWidgetFiguresCopyWithImpl(this._self, this._then);

  final _HomeWidgetFigures _self;
  final $Res Function(_HomeWidgetFigures) _then;

/// Create a copy of HomeWidgetFigures
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? day = null,Object? daysInMonth = null,Object? spentTodayMinor = null,Object? allowanceMinor = freezed,Object? tomorrowAllowanceMinor = freezed,Object? monthSpentMinor = null,Object? budgetLimitMinor = freezed,}) {
  return _then(_HomeWidgetFigures(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,daysInMonth: null == daysInMonth ? _self.daysInMonth : daysInMonth // ignore: cast_nullable_to_non_nullable
as int,spentTodayMinor: null == spentTodayMinor ? _self.spentTodayMinor : spentTodayMinor // ignore: cast_nullable_to_non_nullable
as int,allowanceMinor: freezed == allowanceMinor ? _self.allowanceMinor : allowanceMinor // ignore: cast_nullable_to_non_nullable
as int?,tomorrowAllowanceMinor: freezed == tomorrowAllowanceMinor ? _self.tomorrowAllowanceMinor : tomorrowAllowanceMinor // ignore: cast_nullable_to_non_nullable
as int?,monthSpentMinor: null == monthSpentMinor ? _self.monthSpentMinor : monthSpentMinor // ignore: cast_nullable_to_non_nullable
as int,budgetLimitMinor: freezed == budgetLimitMinor ? _self.budgetLimitMinor : budgetLimitMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
