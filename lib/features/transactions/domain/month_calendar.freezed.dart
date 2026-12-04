// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'month_calendar.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalendarDay {

/// Число (с 1).
 int get day; int get expenseMinor; int get incomeMinor; bool get isToday; bool get isFuture;/// Расход дня от самого затратного дня до сегодня, 0…1.
 double get share;/// В этот день платёж по графику (обязательные платежи, фаза D).
 bool get hasPlannedPayment;
/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarDayCopyWith<CalendarDay> get copyWith => _$CalendarDayCopyWithImpl<CalendarDay>(this as CalendarDay, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarDay&&(identical(other.day, day) || other.day == day)&&(identical(other.expenseMinor, expenseMinor) || other.expenseMinor == expenseMinor)&&(identical(other.incomeMinor, incomeMinor) || other.incomeMinor == incomeMinor)&&(identical(other.isToday, isToday) || other.isToday == isToday)&&(identical(other.isFuture, isFuture) || other.isFuture == isFuture)&&(identical(other.share, share) || other.share == share)&&(identical(other.hasPlannedPayment, hasPlannedPayment) || other.hasPlannedPayment == hasPlannedPayment));
}


@override
int get hashCode => Object.hash(runtimeType,day,expenseMinor,incomeMinor,isToday,isFuture,share,hasPlannedPayment);

@override
String toString() {
  return 'CalendarDay(day: $day, expenseMinor: $expenseMinor, incomeMinor: $incomeMinor, isToday: $isToday, isFuture: $isFuture, share: $share, hasPlannedPayment: $hasPlannedPayment)';
}


}

/// @nodoc
abstract mixin class $CalendarDayCopyWith<$Res>  {
  factory $CalendarDayCopyWith(CalendarDay value, $Res Function(CalendarDay) _then) = _$CalendarDayCopyWithImpl;
@useResult
$Res call({
 int day, int expenseMinor, int incomeMinor, bool isToday, bool isFuture, double share, bool hasPlannedPayment
});




}
/// @nodoc
class _$CalendarDayCopyWithImpl<$Res>
    implements $CalendarDayCopyWith<$Res> {
  _$CalendarDayCopyWithImpl(this._self, this._then);

  final CalendarDay _self;
  final $Res Function(CalendarDay) _then;

/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? expenseMinor = null,Object? incomeMinor = null,Object? isToday = null,Object? isFuture = null,Object? share = null,Object? hasPlannedPayment = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,isToday: null == isToday ? _self.isToday : isToday // ignore: cast_nullable_to_non_nullable
as bool,isFuture: null == isFuture ? _self.isFuture : isFuture // ignore: cast_nullable_to_non_nullable
as bool,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as double,hasPlannedPayment: null == hasPlannedPayment ? _self.hasPlannedPayment : hasPlannedPayment // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarDay].
extension CalendarDayPatterns on CalendarDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarDay value)  $default,){
final _that = this;
switch (_that) {
case _CalendarDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarDay value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int day,  int expenseMinor,  int incomeMinor,  bool isToday,  bool isFuture,  double share,  bool hasPlannedPayment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
return $default(_that.day,_that.expenseMinor,_that.incomeMinor,_that.isToday,_that.isFuture,_that.share,_that.hasPlannedPayment);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int day,  int expenseMinor,  int incomeMinor,  bool isToday,  bool isFuture,  double share,  bool hasPlannedPayment)  $default,) {final _that = this;
switch (_that) {
case _CalendarDay():
return $default(_that.day,_that.expenseMinor,_that.incomeMinor,_that.isToday,_that.isFuture,_that.share,_that.hasPlannedPayment);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int day,  int expenseMinor,  int incomeMinor,  bool isToday,  bool isFuture,  double share,  bool hasPlannedPayment)?  $default,) {final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
return $default(_that.day,_that.expenseMinor,_that.incomeMinor,_that.isToday,_that.isFuture,_that.share,_that.hasPlannedPayment);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarDay implements CalendarDay {
  const _CalendarDay({required this.day, required this.expenseMinor, required this.incomeMinor, required this.isToday, required this.isFuture, required this.share, this.hasPlannedPayment = false});
  

/// Число (с 1).
@override final  int day;
@override final  int expenseMinor;
@override final  int incomeMinor;
@override final  bool isToday;
@override final  bool isFuture;
/// Расход дня от самого затратного дня до сегодня, 0…1.
@override final  double share;
/// В этот день платёж по графику (обязательные платежи, фаза D).
@override@JsonKey() final  bool hasPlannedPayment;

/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarDayCopyWith<_CalendarDay> get copyWith => __$CalendarDayCopyWithImpl<_CalendarDay>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarDay&&(identical(other.day, day) || other.day == day)&&(identical(other.expenseMinor, expenseMinor) || other.expenseMinor == expenseMinor)&&(identical(other.incomeMinor, incomeMinor) || other.incomeMinor == incomeMinor)&&(identical(other.isToday, isToday) || other.isToday == isToday)&&(identical(other.isFuture, isFuture) || other.isFuture == isFuture)&&(identical(other.share, share) || other.share == share)&&(identical(other.hasPlannedPayment, hasPlannedPayment) || other.hasPlannedPayment == hasPlannedPayment));
}


@override
int get hashCode => Object.hash(runtimeType,day,expenseMinor,incomeMinor,isToday,isFuture,share,hasPlannedPayment);

@override
String toString() {
  return 'CalendarDay(day: $day, expenseMinor: $expenseMinor, incomeMinor: $incomeMinor, isToday: $isToday, isFuture: $isFuture, share: $share, hasPlannedPayment: $hasPlannedPayment)';
}


}

/// @nodoc
abstract mixin class _$CalendarDayCopyWith<$Res> implements $CalendarDayCopyWith<$Res> {
  factory _$CalendarDayCopyWith(_CalendarDay value, $Res Function(_CalendarDay) _then) = __$CalendarDayCopyWithImpl;
@override @useResult
$Res call({
 int day, int expenseMinor, int incomeMinor, bool isToday, bool isFuture, double share, bool hasPlannedPayment
});




}
/// @nodoc
class __$CalendarDayCopyWithImpl<$Res>
    implements _$CalendarDayCopyWith<$Res> {
  __$CalendarDayCopyWithImpl(this._self, this._then);

  final _CalendarDay _self;
  final $Res Function(_CalendarDay) _then;

/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? expenseMinor = null,Object? incomeMinor = null,Object? isToday = null,Object? isFuture = null,Object? share = null,Object? hasPlannedPayment = null,}) {
  return _then(_CalendarDay(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,isToday: null == isToday ? _self.isToday : isToday // ignore: cast_nullable_to_non_nullable
as bool,isFuture: null == isFuture ? _self.isFuture : isFuture // ignore: cast_nullable_to_non_nullable
as bool,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as double,hasPlannedPayment: null == hasPlannedPayment ? _self.hasPlannedPayment : hasPlannedPayment // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$MonthCalendar {

 CalendarMonth get month; List<CalendarDay> get days; MonthTotals get totals;
/// Create a copy of MonthCalendar
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthCalendarCopyWith<MonthCalendar> get copyWith => _$MonthCalendarCopyWithImpl<MonthCalendar>(this as MonthCalendar, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthCalendar&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other.days, days)&&(identical(other.totals, totals) || other.totals == totals));
}


@override
int get hashCode => Object.hash(runtimeType,month,const DeepCollectionEquality().hash(days),totals);

@override
String toString() {
  return 'MonthCalendar(month: $month, days: $days, totals: $totals)';
}


}

/// @nodoc
abstract mixin class $MonthCalendarCopyWith<$Res>  {
  factory $MonthCalendarCopyWith(MonthCalendar value, $Res Function(MonthCalendar) _then) = _$MonthCalendarCopyWithImpl;
@useResult
$Res call({
 CalendarMonth month, List<CalendarDay> days, MonthTotals totals
});


$MonthTotalsCopyWith<$Res> get totals;

}
/// @nodoc
class _$MonthCalendarCopyWithImpl<$Res>
    implements $MonthCalendarCopyWith<$Res> {
  _$MonthCalendarCopyWithImpl(this._self, this._then);

  final MonthCalendar _self;
  final $Res Function(MonthCalendar) _then;

/// Create a copy of MonthCalendar
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? days = null,Object? totals = null,}) {
  return _then(_self.copyWith(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonth,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<CalendarDay>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as MonthTotals,
  ));
}
/// Create a copy of MonthCalendar
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthTotalsCopyWith<$Res> get totals {
  
  return $MonthTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [MonthCalendar].
extension MonthCalendarPatterns on MonthCalendar {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthCalendar value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthCalendar() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthCalendar value)  $default,){
final _that = this;
switch (_that) {
case _MonthCalendar():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthCalendar value)?  $default,){
final _that = this;
switch (_that) {
case _MonthCalendar() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CalendarMonth month,  List<CalendarDay> days,  MonthTotals totals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthCalendar() when $default != null:
return $default(_that.month,_that.days,_that.totals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CalendarMonth month,  List<CalendarDay> days,  MonthTotals totals)  $default,) {final _that = this;
switch (_that) {
case _MonthCalendar():
return $default(_that.month,_that.days,_that.totals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CalendarMonth month,  List<CalendarDay> days,  MonthTotals totals)?  $default,) {final _that = this;
switch (_that) {
case _MonthCalendar() when $default != null:
return $default(_that.month,_that.days,_that.totals);case _:
  return null;

}
}

}

/// @nodoc


class _MonthCalendar extends MonthCalendar {
  const _MonthCalendar({required this.month, required final  List<CalendarDay> days, required this.totals}): _days = days,super._();
  

@override final  CalendarMonth month;
 final  List<CalendarDay> _days;
@override List<CalendarDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

@override final  MonthTotals totals;

/// Create a copy of MonthCalendar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthCalendarCopyWith<_MonthCalendar> get copyWith => __$MonthCalendarCopyWithImpl<_MonthCalendar>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthCalendar&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other._days, _days)&&(identical(other.totals, totals) || other.totals == totals));
}


@override
int get hashCode => Object.hash(runtimeType,month,const DeepCollectionEquality().hash(_days),totals);

@override
String toString() {
  return 'MonthCalendar(month: $month, days: $days, totals: $totals)';
}


}

/// @nodoc
abstract mixin class _$MonthCalendarCopyWith<$Res> implements $MonthCalendarCopyWith<$Res> {
  factory _$MonthCalendarCopyWith(_MonthCalendar value, $Res Function(_MonthCalendar) _then) = __$MonthCalendarCopyWithImpl;
@override @useResult
$Res call({
 CalendarMonth month, List<CalendarDay> days, MonthTotals totals
});


@override $MonthTotalsCopyWith<$Res> get totals;

}
/// @nodoc
class __$MonthCalendarCopyWithImpl<$Res>
    implements _$MonthCalendarCopyWith<$Res> {
  __$MonthCalendarCopyWithImpl(this._self, this._then);

  final _MonthCalendar _self;
  final $Res Function(_MonthCalendar) _then;

/// Create a copy of MonthCalendar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? days = null,Object? totals = null,}) {
  return _then(_MonthCalendar(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonth,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<CalendarDay>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as MonthTotals,
  ));
}

/// Create a copy of MonthCalendar
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthTotalsCopyWith<$Res> get totals {
  
  return $MonthTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}

// dart format on
