// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recurring_payment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecurringPayment {

 int get id; String get name; PaymentKind get kind;/// Сумма одного платежа в тиынах.
 int get amountMinor;/// Счёт, с которого платим (операция «Оплатить» — с него).
 int get accountId; int? get categoryId; PaymentSchedule get schedule;/// С какого дня считаются платежи (полночь).
 DateTime get startDate;/// Всего платежей (рассрочка, кредит); `null` — без конца.
 int? get totalCount;/// Сколько оплачено до начала учёта.
 int get paidBeforeCount; PaymentReminder get reminder; bool get isArchived;
/// Create a copy of RecurringPayment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecurringPaymentCopyWith<RecurringPayment> get copyWith => _$RecurringPaymentCopyWithImpl<RecurringPayment>(this as RecurringPayment, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecurringPayment&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.paidBeforeCount, paidBeforeCount) || other.paidBeforeCount == paidBeforeCount)&&(identical(other.reminder, reminder) || other.reminder == reminder)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,kind,amountMinor,accountId,categoryId,schedule,startDate,totalCount,paidBeforeCount,reminder,isArchived);

@override
String toString() {
  return 'RecurringPayment(id: $id, name: $name, kind: $kind, amountMinor: $amountMinor, accountId: $accountId, categoryId: $categoryId, schedule: $schedule, startDate: $startDate, totalCount: $totalCount, paidBeforeCount: $paidBeforeCount, reminder: $reminder, isArchived: $isArchived)';
}


}

/// @nodoc
abstract mixin class $RecurringPaymentCopyWith<$Res>  {
  factory $RecurringPaymentCopyWith(RecurringPayment value, $Res Function(RecurringPayment) _then) = _$RecurringPaymentCopyWithImpl;
@useResult
$Res call({
 int id, String name, PaymentKind kind, int amountMinor, int accountId, int? categoryId, PaymentSchedule schedule, DateTime startDate, int? totalCount, int paidBeforeCount, PaymentReminder reminder, bool isArchived
});




}
/// @nodoc
class _$RecurringPaymentCopyWithImpl<$Res>
    implements $RecurringPaymentCopyWith<$Res> {
  _$RecurringPaymentCopyWithImpl(this._self, this._then);

  final RecurringPayment _self;
  final $Res Function(RecurringPayment) _then;

/// Create a copy of RecurringPayment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? kind = null,Object? amountMinor = null,Object? accountId = null,Object? categoryId = freezed,Object? schedule = null,Object? startDate = null,Object? totalCount = freezed,Object? paidBeforeCount = null,Object? reminder = null,Object? isArchived = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PaymentKind,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as PaymentSchedule,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,totalCount: freezed == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int?,paidBeforeCount: null == paidBeforeCount ? _self.paidBeforeCount : paidBeforeCount // ignore: cast_nullable_to_non_nullable
as int,reminder: null == reminder ? _self.reminder : reminder // ignore: cast_nullable_to_non_nullable
as PaymentReminder,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RecurringPayment].
extension RecurringPaymentPatterns on RecurringPayment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecurringPayment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecurringPayment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecurringPayment value)  $default,){
final _that = this;
switch (_that) {
case _RecurringPayment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecurringPayment value)?  $default,){
final _that = this;
switch (_that) {
case _RecurringPayment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  PaymentKind kind,  int amountMinor,  int accountId,  int? categoryId,  PaymentSchedule schedule,  DateTime startDate,  int? totalCount,  int paidBeforeCount,  PaymentReminder reminder,  bool isArchived)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecurringPayment() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.amountMinor,_that.accountId,_that.categoryId,_that.schedule,_that.startDate,_that.totalCount,_that.paidBeforeCount,_that.reminder,_that.isArchived);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  PaymentKind kind,  int amountMinor,  int accountId,  int? categoryId,  PaymentSchedule schedule,  DateTime startDate,  int? totalCount,  int paidBeforeCount,  PaymentReminder reminder,  bool isArchived)  $default,) {final _that = this;
switch (_that) {
case _RecurringPayment():
return $default(_that.id,_that.name,_that.kind,_that.amountMinor,_that.accountId,_that.categoryId,_that.schedule,_that.startDate,_that.totalCount,_that.paidBeforeCount,_that.reminder,_that.isArchived);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  PaymentKind kind,  int amountMinor,  int accountId,  int? categoryId,  PaymentSchedule schedule,  DateTime startDate,  int? totalCount,  int paidBeforeCount,  PaymentReminder reminder,  bool isArchived)?  $default,) {final _that = this;
switch (_that) {
case _RecurringPayment() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.amountMinor,_that.accountId,_that.categoryId,_that.schedule,_that.startDate,_that.totalCount,_that.paidBeforeCount,_that.reminder,_that.isArchived);case _:
  return null;

}
}

}

/// @nodoc


class _RecurringPayment extends RecurringPayment {
  const _RecurringPayment({required this.id, required this.name, required this.kind, required this.amountMinor, required this.accountId, this.categoryId, required this.schedule, required this.startDate, this.totalCount, this.paidBeforeCount = 0, this.reminder = PaymentReminder.off, this.isArchived = false}): super._();
  

@override final  int id;
@override final  String name;
@override final  PaymentKind kind;
/// Сумма одного платежа в тиынах.
@override final  int amountMinor;
/// Счёт, с которого платим (операция «Оплатить» — с него).
@override final  int accountId;
@override final  int? categoryId;
@override final  PaymentSchedule schedule;
/// С какого дня считаются платежи (полночь).
@override final  DateTime startDate;
/// Всего платежей (рассрочка, кредит); `null` — без конца.
@override final  int? totalCount;
/// Сколько оплачено до начала учёта.
@override@JsonKey() final  int paidBeforeCount;
@override@JsonKey() final  PaymentReminder reminder;
@override@JsonKey() final  bool isArchived;

/// Create a copy of RecurringPayment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecurringPaymentCopyWith<_RecurringPayment> get copyWith => __$RecurringPaymentCopyWithImpl<_RecurringPayment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecurringPayment&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.paidBeforeCount, paidBeforeCount) || other.paidBeforeCount == paidBeforeCount)&&(identical(other.reminder, reminder) || other.reminder == reminder)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,kind,amountMinor,accountId,categoryId,schedule,startDate,totalCount,paidBeforeCount,reminder,isArchived);

@override
String toString() {
  return 'RecurringPayment(id: $id, name: $name, kind: $kind, amountMinor: $amountMinor, accountId: $accountId, categoryId: $categoryId, schedule: $schedule, startDate: $startDate, totalCount: $totalCount, paidBeforeCount: $paidBeforeCount, reminder: $reminder, isArchived: $isArchived)';
}


}

/// @nodoc
abstract mixin class _$RecurringPaymentCopyWith<$Res> implements $RecurringPaymentCopyWith<$Res> {
  factory _$RecurringPaymentCopyWith(_RecurringPayment value, $Res Function(_RecurringPayment) _then) = __$RecurringPaymentCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, PaymentKind kind, int amountMinor, int accountId, int? categoryId, PaymentSchedule schedule, DateTime startDate, int? totalCount, int paidBeforeCount, PaymentReminder reminder, bool isArchived
});




}
/// @nodoc
class __$RecurringPaymentCopyWithImpl<$Res>
    implements _$RecurringPaymentCopyWith<$Res> {
  __$RecurringPaymentCopyWithImpl(this._self, this._then);

  final _RecurringPayment _self;
  final $Res Function(_RecurringPayment) _then;

/// Create a copy of RecurringPayment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? kind = null,Object? amountMinor = null,Object? accountId = null,Object? categoryId = freezed,Object? schedule = null,Object? startDate = null,Object? totalCount = freezed,Object? paidBeforeCount = null,Object? reminder = null,Object? isArchived = null,}) {
  return _then(_RecurringPayment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PaymentKind,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as PaymentSchedule,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,totalCount: freezed == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int?,paidBeforeCount: null == paidBeforeCount ? _self.paidBeforeCount : paidBeforeCount // ignore: cast_nullable_to_non_nullable
as int,reminder: null == reminder ? _self.reminder : reminder // ignore: cast_nullable_to_non_nullable
as PaymentReminder,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
