// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'month_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthOverview {

/// Сегодня (с временем — для приветствия).
 DateTime get today;/// Расходы месяца.
 int get spentMinor; DailySpend get daily; MonthPace get pace; MonthLeft get left; TodayAllowance get allowance; List<CategoryFill> get fills;
/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthOverviewCopyWith<MonthOverview> get copyWith => _$MonthOverviewCopyWithImpl<MonthOverview>(this as MonthOverview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthOverview&&(identical(other.today, today) || other.today == today)&&(identical(other.spentMinor, spentMinor) || other.spentMinor == spentMinor)&&(identical(other.daily, daily) || other.daily == daily)&&(identical(other.pace, pace) || other.pace == pace)&&(identical(other.left, left) || other.left == left)&&(identical(other.allowance, allowance) || other.allowance == allowance)&&const DeepCollectionEquality().equals(other.fills, fills));
}


@override
int get hashCode => Object.hash(runtimeType,today,spentMinor,daily,pace,left,allowance,const DeepCollectionEquality().hash(fills));

@override
String toString() {
  return 'MonthOverview(today: $today, spentMinor: $spentMinor, daily: $daily, pace: $pace, left: $left, allowance: $allowance, fills: $fills)';
}


}

/// @nodoc
abstract mixin class $MonthOverviewCopyWith<$Res>  {
  factory $MonthOverviewCopyWith(MonthOverview value, $Res Function(MonthOverview) _then) = _$MonthOverviewCopyWithImpl;
@useResult
$Res call({
 DateTime today, int spentMinor, DailySpend daily, MonthPace pace, MonthLeft left, TodayAllowance allowance, List<CategoryFill> fills
});


$DailySpendCopyWith<$Res> get daily;$MonthPaceCopyWith<$Res> get pace;$MonthLeftCopyWith<$Res> get left;$TodayAllowanceCopyWith<$Res> get allowance;

}
/// @nodoc
class _$MonthOverviewCopyWithImpl<$Res>
    implements $MonthOverviewCopyWith<$Res> {
  _$MonthOverviewCopyWithImpl(this._self, this._then);

  final MonthOverview _self;
  final $Res Function(MonthOverview) _then;

/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? spentMinor = null,Object? daily = null,Object? pace = null,Object? left = null,Object? allowance = null,Object? fills = null,}) {
  return _then(_self.copyWith(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,spentMinor: null == spentMinor ? _self.spentMinor : spentMinor // ignore: cast_nullable_to_non_nullable
as int,daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as DailySpend,pace: null == pace ? _self.pace : pace // ignore: cast_nullable_to_non_nullable
as MonthPace,left: null == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as MonthLeft,allowance: null == allowance ? _self.allowance : allowance // ignore: cast_nullable_to_non_nullable
as TodayAllowance,fills: null == fills ? _self.fills : fills // ignore: cast_nullable_to_non_nullable
as List<CategoryFill>,
  ));
}
/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailySpendCopyWith<$Res> get daily {
  
  return $DailySpendCopyWith<$Res>(_self.daily, (value) {
    return _then(_self.copyWith(daily: value));
  });
}/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthPaceCopyWith<$Res> get pace {
  
  return $MonthPaceCopyWith<$Res>(_self.pace, (value) {
    return _then(_self.copyWith(pace: value));
  });
}/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthLeftCopyWith<$Res> get left {
  
  return $MonthLeftCopyWith<$Res>(_self.left, (value) {
    return _then(_self.copyWith(left: value));
  });
}/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayAllowanceCopyWith<$Res> get allowance {
  
  return $TodayAllowanceCopyWith<$Res>(_self.allowance, (value) {
    return _then(_self.copyWith(allowance: value));
  });
}
}


/// Adds pattern-matching-related methods to [MonthOverview].
extension MonthOverviewPatterns on MonthOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthOverview value)  $default,){
final _that = this;
switch (_that) {
case _MonthOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthOverview value)?  $default,){
final _that = this;
switch (_that) {
case _MonthOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime today,  int spentMinor,  DailySpend daily,  MonthPace pace,  MonthLeft left,  TodayAllowance allowance,  List<CategoryFill> fills)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthOverview() when $default != null:
return $default(_that.today,_that.spentMinor,_that.daily,_that.pace,_that.left,_that.allowance,_that.fills);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime today,  int spentMinor,  DailySpend daily,  MonthPace pace,  MonthLeft left,  TodayAllowance allowance,  List<CategoryFill> fills)  $default,) {final _that = this;
switch (_that) {
case _MonthOverview():
return $default(_that.today,_that.spentMinor,_that.daily,_that.pace,_that.left,_that.allowance,_that.fills);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime today,  int spentMinor,  DailySpend daily,  MonthPace pace,  MonthLeft left,  TodayAllowance allowance,  List<CategoryFill> fills)?  $default,) {final _that = this;
switch (_that) {
case _MonthOverview() when $default != null:
return $default(_that.today,_that.spentMinor,_that.daily,_that.pace,_that.left,_that.allowance,_that.fills);case _:
  return null;

}
}

}

/// @nodoc


class _MonthOverview implements MonthOverview {
  const _MonthOverview({required this.today, required this.spentMinor, required this.daily, required this.pace, required this.left, required this.allowance, required final  List<CategoryFill> fills}): _fills = fills;
  

/// Сегодня (с временем — для приветствия).
@override final  DateTime today;
/// Расходы месяца.
@override final  int spentMinor;
@override final  DailySpend daily;
@override final  MonthPace pace;
@override final  MonthLeft left;
@override final  TodayAllowance allowance;
 final  List<CategoryFill> _fills;
@override List<CategoryFill> get fills {
  if (_fills is EqualUnmodifiableListView) return _fills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fills);
}


/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthOverviewCopyWith<_MonthOverview> get copyWith => __$MonthOverviewCopyWithImpl<_MonthOverview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthOverview&&(identical(other.today, today) || other.today == today)&&(identical(other.spentMinor, spentMinor) || other.spentMinor == spentMinor)&&(identical(other.daily, daily) || other.daily == daily)&&(identical(other.pace, pace) || other.pace == pace)&&(identical(other.left, left) || other.left == left)&&(identical(other.allowance, allowance) || other.allowance == allowance)&&const DeepCollectionEquality().equals(other._fills, _fills));
}


@override
int get hashCode => Object.hash(runtimeType,today,spentMinor,daily,pace,left,allowance,const DeepCollectionEquality().hash(_fills));

@override
String toString() {
  return 'MonthOverview(today: $today, spentMinor: $spentMinor, daily: $daily, pace: $pace, left: $left, allowance: $allowance, fills: $fills)';
}


}

/// @nodoc
abstract mixin class _$MonthOverviewCopyWith<$Res> implements $MonthOverviewCopyWith<$Res> {
  factory _$MonthOverviewCopyWith(_MonthOverview value, $Res Function(_MonthOverview) _then) = __$MonthOverviewCopyWithImpl;
@override @useResult
$Res call({
 DateTime today, int spentMinor, DailySpend daily, MonthPace pace, MonthLeft left, TodayAllowance allowance, List<CategoryFill> fills
});


@override $DailySpendCopyWith<$Res> get daily;@override $MonthPaceCopyWith<$Res> get pace;@override $MonthLeftCopyWith<$Res> get left;@override $TodayAllowanceCopyWith<$Res> get allowance;

}
/// @nodoc
class __$MonthOverviewCopyWithImpl<$Res>
    implements _$MonthOverviewCopyWith<$Res> {
  __$MonthOverviewCopyWithImpl(this._self, this._then);

  final _MonthOverview _self;
  final $Res Function(_MonthOverview) _then;

/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? spentMinor = null,Object? daily = null,Object? pace = null,Object? left = null,Object? allowance = null,Object? fills = null,}) {
  return _then(_MonthOverview(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,spentMinor: null == spentMinor ? _self.spentMinor : spentMinor // ignore: cast_nullable_to_non_nullable
as int,daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as DailySpend,pace: null == pace ? _self.pace : pace // ignore: cast_nullable_to_non_nullable
as MonthPace,left: null == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as MonthLeft,allowance: null == allowance ? _self.allowance : allowance // ignore: cast_nullable_to_non_nullable
as TodayAllowance,fills: null == fills ? _self._fills : fills // ignore: cast_nullable_to_non_nullable
as List<CategoryFill>,
  ));
}

/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DailySpendCopyWith<$Res> get daily {
  
  return $DailySpendCopyWith<$Res>(_self.daily, (value) {
    return _then(_self.copyWith(daily: value));
  });
}/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthPaceCopyWith<$Res> get pace {
  
  return $MonthPaceCopyWith<$Res>(_self.pace, (value) {
    return _then(_self.copyWith(pace: value));
  });
}/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthLeftCopyWith<$Res> get left {
  
  return $MonthLeftCopyWith<$Res>(_self.left, (value) {
    return _then(_self.copyWith(left: value));
  });
}/// Create a copy of MonthOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayAllowanceCopyWith<$Res> get allowance {
  
  return $TodayAllowanceCopyWith<$Res>(_self.allowance, (value) {
    return _then(_self.copyWith(allowance: value));
  });
}
}

// dart format on
