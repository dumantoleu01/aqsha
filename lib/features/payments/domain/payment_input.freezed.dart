// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentInput {

 PaymentKind get kind; int? get accountId; int? get categoryId; PaymentSchedule get schedule; DateTime get startDate;/// Всего платежей — у рассрочки и кредита.
 int? get totalCount;/// Оплачено всего: до учёта и отмеченные в Aqsha.
 int get paidCount; PaymentReminder get reminder;
/// Create a copy of PaymentInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentInputCopyWith<PaymentInput> get copyWith => _$PaymentInputCopyWithImpl<PaymentInput>(this as PaymentInput, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentInput&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.paidCount, paidCount) || other.paidCount == paidCount)&&(identical(other.reminder, reminder) || other.reminder == reminder));
}


@override
int get hashCode => Object.hash(runtimeType,kind,accountId,categoryId,schedule,startDate,totalCount,paidCount,reminder);

@override
String toString() {
  return 'PaymentInput(kind: $kind, accountId: $accountId, categoryId: $categoryId, schedule: $schedule, startDate: $startDate, totalCount: $totalCount, paidCount: $paidCount, reminder: $reminder)';
}


}

/// @nodoc
abstract mixin class $PaymentInputCopyWith<$Res>  {
  factory $PaymentInputCopyWith(PaymentInput value, $Res Function(PaymentInput) _then) = _$PaymentInputCopyWithImpl;
@useResult
$Res call({
 PaymentKind kind, int? accountId, int? categoryId, PaymentSchedule schedule, DateTime startDate, int? totalCount, int paidCount, PaymentReminder reminder
});




}
/// @nodoc
class _$PaymentInputCopyWithImpl<$Res>
    implements $PaymentInputCopyWith<$Res> {
  _$PaymentInputCopyWithImpl(this._self, this._then);

  final PaymentInput _self;
  final $Res Function(PaymentInput) _then;

/// Create a copy of PaymentInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? accountId = freezed,Object? categoryId = freezed,Object? schedule = null,Object? startDate = null,Object? totalCount = freezed,Object? paidCount = null,Object? reminder = null,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PaymentKind,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as PaymentSchedule,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,totalCount: freezed == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int?,paidCount: null == paidCount ? _self.paidCount : paidCount // ignore: cast_nullable_to_non_nullable
as int,reminder: null == reminder ? _self.reminder : reminder // ignore: cast_nullable_to_non_nullable
as PaymentReminder,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentInput].
extension PaymentInputPatterns on PaymentInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentInput value)  $default,){
final _that = this;
switch (_that) {
case _PaymentInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentInput value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PaymentKind kind,  int? accountId,  int? categoryId,  PaymentSchedule schedule,  DateTime startDate,  int? totalCount,  int paidCount,  PaymentReminder reminder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentInput() when $default != null:
return $default(_that.kind,_that.accountId,_that.categoryId,_that.schedule,_that.startDate,_that.totalCount,_that.paidCount,_that.reminder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PaymentKind kind,  int? accountId,  int? categoryId,  PaymentSchedule schedule,  DateTime startDate,  int? totalCount,  int paidCount,  PaymentReminder reminder)  $default,) {final _that = this;
switch (_that) {
case _PaymentInput():
return $default(_that.kind,_that.accountId,_that.categoryId,_that.schedule,_that.startDate,_that.totalCount,_that.paidCount,_that.reminder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PaymentKind kind,  int? accountId,  int? categoryId,  PaymentSchedule schedule,  DateTime startDate,  int? totalCount,  int paidCount,  PaymentReminder reminder)?  $default,) {final _that = this;
switch (_that) {
case _PaymentInput() when $default != null:
return $default(_that.kind,_that.accountId,_that.categoryId,_that.schedule,_that.startDate,_that.totalCount,_that.paidCount,_that.reminder);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentInput extends PaymentInput {
  const _PaymentInput({required this.kind, this.accountId, this.categoryId, required this.schedule, required this.startDate, this.totalCount, this.paidCount = 0, this.reminder = PaymentReminder.dayBefore}): super._();
  

@override final  PaymentKind kind;
@override final  int? accountId;
@override final  int? categoryId;
@override final  PaymentSchedule schedule;
@override final  DateTime startDate;
/// Всего платежей — у рассрочки и кредита.
@override final  int? totalCount;
/// Оплачено всего: до учёта и отмеченные в Aqsha.
@override@JsonKey() final  int paidCount;
@override@JsonKey() final  PaymentReminder reminder;

/// Create a copy of PaymentInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentInputCopyWith<_PaymentInput> get copyWith => __$PaymentInputCopyWithImpl<_PaymentInput>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentInput&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.paidCount, paidCount) || other.paidCount == paidCount)&&(identical(other.reminder, reminder) || other.reminder == reminder));
}


@override
int get hashCode => Object.hash(runtimeType,kind,accountId,categoryId,schedule,startDate,totalCount,paidCount,reminder);

@override
String toString() {
  return 'PaymentInput(kind: $kind, accountId: $accountId, categoryId: $categoryId, schedule: $schedule, startDate: $startDate, totalCount: $totalCount, paidCount: $paidCount, reminder: $reminder)';
}


}

/// @nodoc
abstract mixin class _$PaymentInputCopyWith<$Res> implements $PaymentInputCopyWith<$Res> {
  factory _$PaymentInputCopyWith(_PaymentInput value, $Res Function(_PaymentInput) _then) = __$PaymentInputCopyWithImpl;
@override @useResult
$Res call({
 PaymentKind kind, int? accountId, int? categoryId, PaymentSchedule schedule, DateTime startDate, int? totalCount, int paidCount, PaymentReminder reminder
});




}
/// @nodoc
class __$PaymentInputCopyWithImpl<$Res>
    implements _$PaymentInputCopyWith<$Res> {
  __$PaymentInputCopyWithImpl(this._self, this._then);

  final _PaymentInput _self;
  final $Res Function(_PaymentInput) _then;

/// Create a copy of PaymentInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? accountId = freezed,Object? categoryId = freezed,Object? schedule = null,Object? startDate = null,Object? totalCount = freezed,Object? paidCount = null,Object? reminder = null,}) {
  return _then(_PaymentInput(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PaymentKind,accountId: freezed == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as PaymentSchedule,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,totalCount: freezed == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int?,paidCount: null == paidCount ? _self.paidCount : paidCount // ignore: cast_nullable_to_non_nullable
as int,reminder: null == reminder ? _self.reminder : reminder // ignore: cast_nullable_to_non_nullable
as PaymentReminder,
  ));
}


}

// dart format on
