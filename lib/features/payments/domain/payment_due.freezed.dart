// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_due.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentDue {

 int get paymentId;/// Дата платежа (полночь).
 DateTime get date;/// Ключ периода — для отметки.
 String get period;/// Номер платежа рассрочки (с 1) или `null` у бессрочного.
 int? get number; PaymentMark? get mark;
/// Create a copy of PaymentDue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentDueCopyWith<PaymentDue> get copyWith => _$PaymentDueCopyWithImpl<PaymentDue>(this as PaymentDue, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentDue&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.date, date) || other.date == date)&&(identical(other.period, period) || other.period == period)&&(identical(other.number, number) || other.number == number)&&(identical(other.mark, mark) || other.mark == mark));
}


@override
int get hashCode => Object.hash(runtimeType,paymentId,date,period,number,mark);

@override
String toString() {
  return 'PaymentDue(paymentId: $paymentId, date: $date, period: $period, number: $number, mark: $mark)';
}


}

/// @nodoc
abstract mixin class $PaymentDueCopyWith<$Res>  {
  factory $PaymentDueCopyWith(PaymentDue value, $Res Function(PaymentDue) _then) = _$PaymentDueCopyWithImpl;
@useResult
$Res call({
 int paymentId, DateTime date, String period, int? number, PaymentMark? mark
});


$PaymentMarkCopyWith<$Res>? get mark;

}
/// @nodoc
class _$PaymentDueCopyWithImpl<$Res>
    implements $PaymentDueCopyWith<$Res> {
  _$PaymentDueCopyWithImpl(this._self, this._then);

  final PaymentDue _self;
  final $Res Function(PaymentDue) _then;

/// Create a copy of PaymentDue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paymentId = null,Object? date = null,Object? period = null,Object? number = freezed,Object? mark = freezed,}) {
  return _then(_self.copyWith(
paymentId: null == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int?,mark: freezed == mark ? _self.mark : mark // ignore: cast_nullable_to_non_nullable
as PaymentMark?,
  ));
}
/// Create a copy of PaymentDue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentMarkCopyWith<$Res>? get mark {
    if (_self.mark == null) {
    return null;
  }

  return $PaymentMarkCopyWith<$Res>(_self.mark!, (value) {
    return _then(_self.copyWith(mark: value));
  });
}
}


/// Adds pattern-matching-related methods to [PaymentDue].
extension PaymentDuePatterns on PaymentDue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentDue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentDue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentDue value)  $default,){
final _that = this;
switch (_that) {
case _PaymentDue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentDue value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentDue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int paymentId,  DateTime date,  String period,  int? number,  PaymentMark? mark)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentDue() when $default != null:
return $default(_that.paymentId,_that.date,_that.period,_that.number,_that.mark);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int paymentId,  DateTime date,  String period,  int? number,  PaymentMark? mark)  $default,) {final _that = this;
switch (_that) {
case _PaymentDue():
return $default(_that.paymentId,_that.date,_that.period,_that.number,_that.mark);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int paymentId,  DateTime date,  String period,  int? number,  PaymentMark? mark)?  $default,) {final _that = this;
switch (_that) {
case _PaymentDue() when $default != null:
return $default(_that.paymentId,_that.date,_that.period,_that.number,_that.mark);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentDue extends PaymentDue {
  const _PaymentDue({required this.paymentId, required this.date, required this.period, this.number, this.mark}): super._();
  

@override final  int paymentId;
/// Дата платежа (полночь).
@override final  DateTime date;
/// Ключ периода — для отметки.
@override final  String period;
/// Номер платежа рассрочки (с 1) или `null` у бессрочного.
@override final  int? number;
@override final  PaymentMark? mark;

/// Create a copy of PaymentDue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentDueCopyWith<_PaymentDue> get copyWith => __$PaymentDueCopyWithImpl<_PaymentDue>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentDue&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.date, date) || other.date == date)&&(identical(other.period, period) || other.period == period)&&(identical(other.number, number) || other.number == number)&&(identical(other.mark, mark) || other.mark == mark));
}


@override
int get hashCode => Object.hash(runtimeType,paymentId,date,period,number,mark);

@override
String toString() {
  return 'PaymentDue(paymentId: $paymentId, date: $date, period: $period, number: $number, mark: $mark)';
}


}

/// @nodoc
abstract mixin class _$PaymentDueCopyWith<$Res> implements $PaymentDueCopyWith<$Res> {
  factory _$PaymentDueCopyWith(_PaymentDue value, $Res Function(_PaymentDue) _then) = __$PaymentDueCopyWithImpl;
@override @useResult
$Res call({
 int paymentId, DateTime date, String period, int? number, PaymentMark? mark
});


@override $PaymentMarkCopyWith<$Res>? get mark;

}
/// @nodoc
class __$PaymentDueCopyWithImpl<$Res>
    implements _$PaymentDueCopyWith<$Res> {
  __$PaymentDueCopyWithImpl(this._self, this._then);

  final _PaymentDue _self;
  final $Res Function(_PaymentDue) _then;

/// Create a copy of PaymentDue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paymentId = null,Object? date = null,Object? period = null,Object? number = freezed,Object? mark = freezed,}) {
  return _then(_PaymentDue(
paymentId: null == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int?,mark: freezed == mark ? _self.mark : mark // ignore: cast_nullable_to_non_nullable
as PaymentMark?,
  ));
}

/// Create a copy of PaymentDue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentMarkCopyWith<$Res>? get mark {
    if (_self.mark == null) {
    return null;
  }

  return $PaymentMarkCopyWith<$Res>(_self.mark!, (value) {
    return _then(_self.copyWith(mark: value));
  });
}
}

// dart format on
