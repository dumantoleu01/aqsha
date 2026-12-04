// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_mark.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentMark {

 int get id; int get paymentId; String get period; int? get transactionId; DateTime get paidAt;
/// Create a copy of PaymentMark
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentMarkCopyWith<PaymentMark> get copyWith => _$PaymentMarkCopyWithImpl<PaymentMark>(this as PaymentMark, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentMark&&(identical(other.id, id) || other.id == id)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.period, period) || other.period == period)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,paymentId,period,transactionId,paidAt);

@override
String toString() {
  return 'PaymentMark(id: $id, paymentId: $paymentId, period: $period, transactionId: $transactionId, paidAt: $paidAt)';
}


}

/// @nodoc
abstract mixin class $PaymentMarkCopyWith<$Res>  {
  factory $PaymentMarkCopyWith(PaymentMark value, $Res Function(PaymentMark) _then) = _$PaymentMarkCopyWithImpl;
@useResult
$Res call({
 int id, int paymentId, String period, int? transactionId, DateTime paidAt
});




}
/// @nodoc
class _$PaymentMarkCopyWithImpl<$Res>
    implements $PaymentMarkCopyWith<$Res> {
  _$PaymentMarkCopyWithImpl(this._self, this._then);

  final PaymentMark _self;
  final $Res Function(PaymentMark) _then;

/// Create a copy of PaymentMark
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? paymentId = null,Object? period = null,Object? transactionId = freezed,Object? paidAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,paymentId: null == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as int?,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentMark].
extension PaymentMarkPatterns on PaymentMark {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentMark value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentMark() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentMark value)  $default,){
final _that = this;
switch (_that) {
case _PaymentMark():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentMark value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentMark() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int paymentId,  String period,  int? transactionId,  DateTime paidAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentMark() when $default != null:
return $default(_that.id,_that.paymentId,_that.period,_that.transactionId,_that.paidAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int paymentId,  String period,  int? transactionId,  DateTime paidAt)  $default,) {final _that = this;
switch (_that) {
case _PaymentMark():
return $default(_that.id,_that.paymentId,_that.period,_that.transactionId,_that.paidAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int paymentId,  String period,  int? transactionId,  DateTime paidAt)?  $default,) {final _that = this;
switch (_that) {
case _PaymentMark() when $default != null:
return $default(_that.id,_that.paymentId,_that.period,_that.transactionId,_that.paidAt);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentMark implements PaymentMark {
  const _PaymentMark({required this.id, required this.paymentId, required this.period, this.transactionId, required this.paidAt});
  

@override final  int id;
@override final  int paymentId;
@override final  String period;
@override final  int? transactionId;
@override final  DateTime paidAt;

/// Create a copy of PaymentMark
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentMarkCopyWith<_PaymentMark> get copyWith => __$PaymentMarkCopyWithImpl<_PaymentMark>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentMark&&(identical(other.id, id) || other.id == id)&&(identical(other.paymentId, paymentId) || other.paymentId == paymentId)&&(identical(other.period, period) || other.period == period)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,paymentId,period,transactionId,paidAt);

@override
String toString() {
  return 'PaymentMark(id: $id, paymentId: $paymentId, period: $period, transactionId: $transactionId, paidAt: $paidAt)';
}


}

/// @nodoc
abstract mixin class _$PaymentMarkCopyWith<$Res> implements $PaymentMarkCopyWith<$Res> {
  factory _$PaymentMarkCopyWith(_PaymentMark value, $Res Function(_PaymentMark) _then) = __$PaymentMarkCopyWithImpl;
@override @useResult
$Res call({
 int id, int paymentId, String period, int? transactionId, DateTime paidAt
});




}
/// @nodoc
class __$PaymentMarkCopyWithImpl<$Res>
    implements _$PaymentMarkCopyWith<$Res> {
  __$PaymentMarkCopyWithImpl(this._self, this._then);

  final _PaymentMark _self;
  final $Res Function(_PaymentMark) _then;

/// Create a copy of PaymentMark
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? paymentId = null,Object? period = null,Object? transactionId = freezed,Object? paidAt = null,}) {
  return _then(_PaymentMark(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,paymentId: null == paymentId ? _self.paymentId : paymentId // ignore: cast_nullable_to_non_nullable
as int,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as int?,paidAt: null == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
