// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'month_calendar_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthCalendarState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthCalendarState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MonthCalendarState()';
}


}

/// @nodoc
class $MonthCalendarStateCopyWith<$Res>  {
$MonthCalendarStateCopyWith(MonthCalendarState _, $Res Function(MonthCalendarState) __);
}


/// Adds pattern-matching-related methods to [MonthCalendarState].
extension MonthCalendarStatePatterns on MonthCalendarState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MonthCalendarLoading value)?  loading,TResult Function( MonthCalendarLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MonthCalendarLoading() when loading != null:
return loading(_that);case MonthCalendarLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MonthCalendarLoading value)  loading,required TResult Function( MonthCalendarLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case MonthCalendarLoading():
return loading(_that);case MonthCalendarLoaded():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MonthCalendarLoading value)?  loading,TResult? Function( MonthCalendarLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case MonthCalendarLoading() when loading != null:
return loading(_that);case MonthCalendarLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CalendarMonth month)?  loading,TResult Function( MonthCalendar calendar)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MonthCalendarLoading() when loading != null:
return loading(_that.month);case MonthCalendarLoaded() when loaded != null:
return loaded(_that.calendar);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CalendarMonth month)  loading,required TResult Function( MonthCalendar calendar)  loaded,}) {final _that = this;
switch (_that) {
case MonthCalendarLoading():
return loading(_that.month);case MonthCalendarLoaded():
return loaded(_that.calendar);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CalendarMonth month)?  loading,TResult? Function( MonthCalendar calendar)?  loaded,}) {final _that = this;
switch (_that) {
case MonthCalendarLoading() when loading != null:
return loading(_that.month);case MonthCalendarLoaded() when loaded != null:
return loaded(_that.calendar);case _:
  return null;

}
}

}

/// @nodoc


class MonthCalendarLoading implements MonthCalendarState {
  const MonthCalendarLoading(this.month);
  

 final  CalendarMonth month;

/// Create a copy of MonthCalendarState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthCalendarLoadingCopyWith<MonthCalendarLoading> get copyWith => _$MonthCalendarLoadingCopyWithImpl<MonthCalendarLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthCalendarLoading&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode => Object.hash(runtimeType,month);

@override
String toString() {
  return 'MonthCalendarState.loading(month: $month)';
}


}

/// @nodoc
abstract mixin class $MonthCalendarLoadingCopyWith<$Res> implements $MonthCalendarStateCopyWith<$Res> {
  factory $MonthCalendarLoadingCopyWith(MonthCalendarLoading value, $Res Function(MonthCalendarLoading) _then) = _$MonthCalendarLoadingCopyWithImpl;
@useResult
$Res call({
 CalendarMonth month
});




}
/// @nodoc
class _$MonthCalendarLoadingCopyWithImpl<$Res>
    implements $MonthCalendarLoadingCopyWith<$Res> {
  _$MonthCalendarLoadingCopyWithImpl(this._self, this._then);

  final MonthCalendarLoading _self;
  final $Res Function(MonthCalendarLoading) _then;

/// Create a copy of MonthCalendarState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? month = null,}) {
  return _then(MonthCalendarLoading(
null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonth,
  ));
}


}

/// @nodoc


class MonthCalendarLoaded implements MonthCalendarState {
  const MonthCalendarLoaded(this.calendar);
  

 final  MonthCalendar calendar;

/// Create a copy of MonthCalendarState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthCalendarLoadedCopyWith<MonthCalendarLoaded> get copyWith => _$MonthCalendarLoadedCopyWithImpl<MonthCalendarLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthCalendarLoaded&&(identical(other.calendar, calendar) || other.calendar == calendar));
}


@override
int get hashCode => Object.hash(runtimeType,calendar);

@override
String toString() {
  return 'MonthCalendarState.loaded(calendar: $calendar)';
}


}

/// @nodoc
abstract mixin class $MonthCalendarLoadedCopyWith<$Res> implements $MonthCalendarStateCopyWith<$Res> {
  factory $MonthCalendarLoadedCopyWith(MonthCalendarLoaded value, $Res Function(MonthCalendarLoaded) _then) = _$MonthCalendarLoadedCopyWithImpl;
@useResult
$Res call({
 MonthCalendar calendar
});


$MonthCalendarCopyWith<$Res> get calendar;

}
/// @nodoc
class _$MonthCalendarLoadedCopyWithImpl<$Res>
    implements $MonthCalendarLoadedCopyWith<$Res> {
  _$MonthCalendarLoadedCopyWithImpl(this._self, this._then);

  final MonthCalendarLoaded _self;
  final $Res Function(MonthCalendarLoaded) _then;

/// Create a copy of MonthCalendarState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? calendar = null,}) {
  return _then(MonthCalendarLoaded(
null == calendar ? _self.calendar : calendar // ignore: cast_nullable_to_non_nullable
as MonthCalendar,
  ));
}

/// Create a copy of MonthCalendarState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthCalendarCopyWith<$Res> get calendar {
  
  return $MonthCalendarCopyWith<$Res>(_self.calendar, (value) {
    return _then(_self.copyWith(calendar: value));
  });
}
}

// dart format on
