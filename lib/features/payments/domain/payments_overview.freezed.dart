// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payments_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentsOverview {

 DateTime get today; List<DuePayment> get soon; List<DuePayment> get paidThisMonth; List<PaymentTimeline> get all; List<RecurringPayment> get archived;/// Платежи месяца (и просроченные до него): всего и неоплачено.
 int get monthTotalMinor; int get monthLeftMinor; int get monthDueCount; int get monthPaidCount;
/// Create a copy of PaymentsOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentsOverviewCopyWith<PaymentsOverview> get copyWith => _$PaymentsOverviewCopyWithImpl<PaymentsOverview>(this as PaymentsOverview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentsOverview&&(identical(other.today, today) || other.today == today)&&const DeepCollectionEquality().equals(other.soon, soon)&&const DeepCollectionEquality().equals(other.paidThisMonth, paidThisMonth)&&const DeepCollectionEquality().equals(other.all, all)&&const DeepCollectionEquality().equals(other.archived, archived)&&(identical(other.monthTotalMinor, monthTotalMinor) || other.monthTotalMinor == monthTotalMinor)&&(identical(other.monthLeftMinor, monthLeftMinor) || other.monthLeftMinor == monthLeftMinor)&&(identical(other.monthDueCount, monthDueCount) || other.monthDueCount == monthDueCount)&&(identical(other.monthPaidCount, monthPaidCount) || other.monthPaidCount == monthPaidCount));
}


@override
int get hashCode => Object.hash(runtimeType,today,const DeepCollectionEquality().hash(soon),const DeepCollectionEquality().hash(paidThisMonth),const DeepCollectionEquality().hash(all),const DeepCollectionEquality().hash(archived),monthTotalMinor,monthLeftMinor,monthDueCount,monthPaidCount);

@override
String toString() {
  return 'PaymentsOverview(today: $today, soon: $soon, paidThisMonth: $paidThisMonth, all: $all, archived: $archived, monthTotalMinor: $monthTotalMinor, monthLeftMinor: $monthLeftMinor, monthDueCount: $monthDueCount, monthPaidCount: $monthPaidCount)';
}


}

/// @nodoc
abstract mixin class $PaymentsOverviewCopyWith<$Res>  {
  factory $PaymentsOverviewCopyWith(PaymentsOverview value, $Res Function(PaymentsOverview) _then) = _$PaymentsOverviewCopyWithImpl;
@useResult
$Res call({
 DateTime today, List<DuePayment> soon, List<DuePayment> paidThisMonth, List<PaymentTimeline> all, List<RecurringPayment> archived, int monthTotalMinor, int monthLeftMinor, int monthDueCount, int monthPaidCount
});




}
/// @nodoc
class _$PaymentsOverviewCopyWithImpl<$Res>
    implements $PaymentsOverviewCopyWith<$Res> {
  _$PaymentsOverviewCopyWithImpl(this._self, this._then);

  final PaymentsOverview _self;
  final $Res Function(PaymentsOverview) _then;

/// Create a copy of PaymentsOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? soon = null,Object? paidThisMonth = null,Object? all = null,Object? archived = null,Object? monthTotalMinor = null,Object? monthLeftMinor = null,Object? monthDueCount = null,Object? monthPaidCount = null,}) {
  return _then(_self.copyWith(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,soon: null == soon ? _self.soon : soon // ignore: cast_nullable_to_non_nullable
as List<DuePayment>,paidThisMonth: null == paidThisMonth ? _self.paidThisMonth : paidThisMonth // ignore: cast_nullable_to_non_nullable
as List<DuePayment>,all: null == all ? _self.all : all // ignore: cast_nullable_to_non_nullable
as List<PaymentTimeline>,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as List<RecurringPayment>,monthTotalMinor: null == monthTotalMinor ? _self.monthTotalMinor : monthTotalMinor // ignore: cast_nullable_to_non_nullable
as int,monthLeftMinor: null == monthLeftMinor ? _self.monthLeftMinor : monthLeftMinor // ignore: cast_nullable_to_non_nullable
as int,monthDueCount: null == monthDueCount ? _self.monthDueCount : monthDueCount // ignore: cast_nullable_to_non_nullable
as int,monthPaidCount: null == monthPaidCount ? _self.monthPaidCount : monthPaidCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentsOverview].
extension PaymentsOverviewPatterns on PaymentsOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentsOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentsOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentsOverview value)  $default,){
final _that = this;
switch (_that) {
case _PaymentsOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentsOverview value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentsOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime today,  List<DuePayment> soon,  List<DuePayment> paidThisMonth,  List<PaymentTimeline> all,  List<RecurringPayment> archived,  int monthTotalMinor,  int monthLeftMinor,  int monthDueCount,  int monthPaidCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentsOverview() when $default != null:
return $default(_that.today,_that.soon,_that.paidThisMonth,_that.all,_that.archived,_that.monthTotalMinor,_that.monthLeftMinor,_that.monthDueCount,_that.monthPaidCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime today,  List<DuePayment> soon,  List<DuePayment> paidThisMonth,  List<PaymentTimeline> all,  List<RecurringPayment> archived,  int monthTotalMinor,  int monthLeftMinor,  int monthDueCount,  int monthPaidCount)  $default,) {final _that = this;
switch (_that) {
case _PaymentsOverview():
return $default(_that.today,_that.soon,_that.paidThisMonth,_that.all,_that.archived,_that.monthTotalMinor,_that.monthLeftMinor,_that.monthDueCount,_that.monthPaidCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime today,  List<DuePayment> soon,  List<DuePayment> paidThisMonth,  List<PaymentTimeline> all,  List<RecurringPayment> archived,  int monthTotalMinor,  int monthLeftMinor,  int monthDueCount,  int monthPaidCount)?  $default,) {final _that = this;
switch (_that) {
case _PaymentsOverview() when $default != null:
return $default(_that.today,_that.soon,_that.paidThisMonth,_that.all,_that.archived,_that.monthTotalMinor,_that.monthLeftMinor,_that.monthDueCount,_that.monthPaidCount);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentsOverview implements PaymentsOverview {
  const _PaymentsOverview({required this.today, required final  List<DuePayment> soon, required final  List<DuePayment> paidThisMonth, required final  List<PaymentTimeline> all, required final  List<RecurringPayment> archived, required this.monthTotalMinor, required this.monthLeftMinor, required this.monthDueCount, required this.monthPaidCount}): _soon = soon,_paidThisMonth = paidThisMonth,_all = all,_archived = archived;
  

@override final  DateTime today;
 final  List<DuePayment> _soon;
@override List<DuePayment> get soon {
  if (_soon is EqualUnmodifiableListView) return _soon;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_soon);
}

 final  List<DuePayment> _paidThisMonth;
@override List<DuePayment> get paidThisMonth {
  if (_paidThisMonth is EqualUnmodifiableListView) return _paidThisMonth;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_paidThisMonth);
}

 final  List<PaymentTimeline> _all;
@override List<PaymentTimeline> get all {
  if (_all is EqualUnmodifiableListView) return _all;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_all);
}

 final  List<RecurringPayment> _archived;
@override List<RecurringPayment> get archived {
  if (_archived is EqualUnmodifiableListView) return _archived;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_archived);
}

/// Платежи месяца (и просроченные до него): всего и неоплачено.
@override final  int monthTotalMinor;
@override final  int monthLeftMinor;
@override final  int monthDueCount;
@override final  int monthPaidCount;

/// Create a copy of PaymentsOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentsOverviewCopyWith<_PaymentsOverview> get copyWith => __$PaymentsOverviewCopyWithImpl<_PaymentsOverview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentsOverview&&(identical(other.today, today) || other.today == today)&&const DeepCollectionEquality().equals(other._soon, _soon)&&const DeepCollectionEquality().equals(other._paidThisMonth, _paidThisMonth)&&const DeepCollectionEquality().equals(other._all, _all)&&const DeepCollectionEquality().equals(other._archived, _archived)&&(identical(other.monthTotalMinor, monthTotalMinor) || other.monthTotalMinor == monthTotalMinor)&&(identical(other.monthLeftMinor, monthLeftMinor) || other.monthLeftMinor == monthLeftMinor)&&(identical(other.monthDueCount, monthDueCount) || other.monthDueCount == monthDueCount)&&(identical(other.monthPaidCount, monthPaidCount) || other.monthPaidCount == monthPaidCount));
}


@override
int get hashCode => Object.hash(runtimeType,today,const DeepCollectionEquality().hash(_soon),const DeepCollectionEquality().hash(_paidThisMonth),const DeepCollectionEquality().hash(_all),const DeepCollectionEquality().hash(_archived),monthTotalMinor,monthLeftMinor,monthDueCount,monthPaidCount);

@override
String toString() {
  return 'PaymentsOverview(today: $today, soon: $soon, paidThisMonth: $paidThisMonth, all: $all, archived: $archived, monthTotalMinor: $monthTotalMinor, monthLeftMinor: $monthLeftMinor, monthDueCount: $monthDueCount, monthPaidCount: $monthPaidCount)';
}


}

/// @nodoc
abstract mixin class _$PaymentsOverviewCopyWith<$Res> implements $PaymentsOverviewCopyWith<$Res> {
  factory _$PaymentsOverviewCopyWith(_PaymentsOverview value, $Res Function(_PaymentsOverview) _then) = __$PaymentsOverviewCopyWithImpl;
@override @useResult
$Res call({
 DateTime today, List<DuePayment> soon, List<DuePayment> paidThisMonth, List<PaymentTimeline> all, List<RecurringPayment> archived, int monthTotalMinor, int monthLeftMinor, int monthDueCount, int monthPaidCount
});




}
/// @nodoc
class __$PaymentsOverviewCopyWithImpl<$Res>
    implements _$PaymentsOverviewCopyWith<$Res> {
  __$PaymentsOverviewCopyWithImpl(this._self, this._then);

  final _PaymentsOverview _self;
  final $Res Function(_PaymentsOverview) _then;

/// Create a copy of PaymentsOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? soon = null,Object? paidThisMonth = null,Object? all = null,Object? archived = null,Object? monthTotalMinor = null,Object? monthLeftMinor = null,Object? monthDueCount = null,Object? monthPaidCount = null,}) {
  return _then(_PaymentsOverview(
today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,soon: null == soon ? _self._soon : soon // ignore: cast_nullable_to_non_nullable
as List<DuePayment>,paidThisMonth: null == paidThisMonth ? _self._paidThisMonth : paidThisMonth // ignore: cast_nullable_to_non_nullable
as List<DuePayment>,all: null == all ? _self._all : all // ignore: cast_nullable_to_non_nullable
as List<PaymentTimeline>,archived: null == archived ? _self._archived : archived // ignore: cast_nullable_to_non_nullable
as List<RecurringPayment>,monthTotalMinor: null == monthTotalMinor ? _self.monthTotalMinor : monthTotalMinor // ignore: cast_nullable_to_non_nullable
as int,monthLeftMinor: null == monthLeftMinor ? _self.monthLeftMinor : monthLeftMinor // ignore: cast_nullable_to_non_nullable
as int,monthDueCount: null == monthDueCount ? _self.monthDueCount : monthDueCount // ignore: cast_nullable_to_non_nullable
as int,monthPaidCount: null == monthPaidCount ? _self.monthPaidCount : monthPaidCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
