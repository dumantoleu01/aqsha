// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlannedReminder {

 RecurringPayment get payment; PaymentDue get due; DateTime get fireAt; int get daysBefore;
/// Create a copy of PlannedReminder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlannedReminderCopyWith<PlannedReminder> get copyWith => _$PlannedReminderCopyWithImpl<PlannedReminder>(this as PlannedReminder, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlannedReminder&&(identical(other.payment, payment) || other.payment == payment)&&(identical(other.due, due) || other.due == due)&&(identical(other.fireAt, fireAt) || other.fireAt == fireAt)&&(identical(other.daysBefore, daysBefore) || other.daysBefore == daysBefore));
}


@override
int get hashCode => Object.hash(runtimeType,payment,due,fireAt,daysBefore);

@override
String toString() {
  return 'PlannedReminder(payment: $payment, due: $due, fireAt: $fireAt, daysBefore: $daysBefore)';
}


}

/// @nodoc
abstract mixin class $PlannedReminderCopyWith<$Res>  {
  factory $PlannedReminderCopyWith(PlannedReminder value, $Res Function(PlannedReminder) _then) = _$PlannedReminderCopyWithImpl;
@useResult
$Res call({
 RecurringPayment payment, PaymentDue due, DateTime fireAt, int daysBefore
});


$RecurringPaymentCopyWith<$Res> get payment;$PaymentDueCopyWith<$Res> get due;

}
/// @nodoc
class _$PlannedReminderCopyWithImpl<$Res>
    implements $PlannedReminderCopyWith<$Res> {
  _$PlannedReminderCopyWithImpl(this._self, this._then);

  final PlannedReminder _self;
  final $Res Function(PlannedReminder) _then;

/// Create a copy of PlannedReminder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? payment = null,Object? due = null,Object? fireAt = null,Object? daysBefore = null,}) {
  return _then(_self.copyWith(
payment: null == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as RecurringPayment,due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as PaymentDue,fireAt: null == fireAt ? _self.fireAt : fireAt // ignore: cast_nullable_to_non_nullable
as DateTime,daysBefore: null == daysBefore ? _self.daysBefore : daysBefore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of PlannedReminder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecurringPaymentCopyWith<$Res> get payment {
  
  return $RecurringPaymentCopyWith<$Res>(_self.payment, (value) {
    return _then(_self.copyWith(payment: value));
  });
}/// Create a copy of PlannedReminder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentDueCopyWith<$Res> get due {
  
  return $PaymentDueCopyWith<$Res>(_self.due, (value) {
    return _then(_self.copyWith(due: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlannedReminder].
extension PlannedReminderPatterns on PlannedReminder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlannedReminder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlannedReminder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlannedReminder value)  $default,){
final _that = this;
switch (_that) {
case _PlannedReminder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlannedReminder value)?  $default,){
final _that = this;
switch (_that) {
case _PlannedReminder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RecurringPayment payment,  PaymentDue due,  DateTime fireAt,  int daysBefore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlannedReminder() when $default != null:
return $default(_that.payment,_that.due,_that.fireAt,_that.daysBefore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RecurringPayment payment,  PaymentDue due,  DateTime fireAt,  int daysBefore)  $default,) {final _that = this;
switch (_that) {
case _PlannedReminder():
return $default(_that.payment,_that.due,_that.fireAt,_that.daysBefore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RecurringPayment payment,  PaymentDue due,  DateTime fireAt,  int daysBefore)?  $default,) {final _that = this;
switch (_that) {
case _PlannedReminder() when $default != null:
return $default(_that.payment,_that.due,_that.fireAt,_that.daysBefore);case _:
  return null;

}
}

}

/// @nodoc


class _PlannedReminder implements PlannedReminder {
  const _PlannedReminder({required this.payment, required this.due, required this.fireAt, required this.daysBefore});
  

@override final  RecurringPayment payment;
@override final  PaymentDue due;
@override final  DateTime fireAt;
@override final  int daysBefore;

/// Create a copy of PlannedReminder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlannedReminderCopyWith<_PlannedReminder> get copyWith => __$PlannedReminderCopyWithImpl<_PlannedReminder>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlannedReminder&&(identical(other.payment, payment) || other.payment == payment)&&(identical(other.due, due) || other.due == due)&&(identical(other.fireAt, fireAt) || other.fireAt == fireAt)&&(identical(other.daysBefore, daysBefore) || other.daysBefore == daysBefore));
}


@override
int get hashCode => Object.hash(runtimeType,payment,due,fireAt,daysBefore);

@override
String toString() {
  return 'PlannedReminder(payment: $payment, due: $due, fireAt: $fireAt, daysBefore: $daysBefore)';
}


}

/// @nodoc
abstract mixin class _$PlannedReminderCopyWith<$Res> implements $PlannedReminderCopyWith<$Res> {
  factory _$PlannedReminderCopyWith(_PlannedReminder value, $Res Function(_PlannedReminder) _then) = __$PlannedReminderCopyWithImpl;
@override @useResult
$Res call({
 RecurringPayment payment, PaymentDue due, DateTime fireAt, int daysBefore
});


@override $RecurringPaymentCopyWith<$Res> get payment;@override $PaymentDueCopyWith<$Res> get due;

}
/// @nodoc
class __$PlannedReminderCopyWithImpl<$Res>
    implements _$PlannedReminderCopyWith<$Res> {
  __$PlannedReminderCopyWithImpl(this._self, this._then);

  final _PlannedReminder _self;
  final $Res Function(_PlannedReminder) _then;

/// Create a copy of PlannedReminder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? payment = null,Object? due = null,Object? fireAt = null,Object? daysBefore = null,}) {
  return _then(_PlannedReminder(
payment: null == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as RecurringPayment,due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as PaymentDue,fireAt: null == fireAt ? _self.fireAt : fireAt // ignore: cast_nullable_to_non_nullable
as DateTime,daysBefore: null == daysBefore ? _self.daysBefore : daysBefore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of PlannedReminder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecurringPaymentCopyWith<$Res> get payment {
  
  return $RecurringPaymentCopyWith<$Res>(_self.payment, (value) {
    return _then(_self.copyWith(payment: value));
  });
}/// Create a copy of PlannedReminder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentDueCopyWith<$Res> get due {
  
  return $PaymentDueCopyWith<$Res>(_self.due, (value) {
    return _then(_self.copyWith(due: value));
  });
}
}

// dart format on
