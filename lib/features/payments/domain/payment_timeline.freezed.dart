// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_timeline.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentTimeline {

 RecurringPayment get payment;/// Отметки этого платежа.
 List<PaymentMark> get marks;
/// Create a copy of PaymentTimeline
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentTimelineCopyWith<PaymentTimeline> get copyWith => _$PaymentTimelineCopyWithImpl<PaymentTimeline>(this as PaymentTimeline, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentTimeline&&(identical(other.payment, payment) || other.payment == payment)&&const DeepCollectionEquality().equals(other.marks, marks));
}


@override
int get hashCode => Object.hash(runtimeType,payment,const DeepCollectionEquality().hash(marks));

@override
String toString() {
  return 'PaymentTimeline(payment: $payment, marks: $marks)';
}


}

/// @nodoc
abstract mixin class $PaymentTimelineCopyWith<$Res>  {
  factory $PaymentTimelineCopyWith(PaymentTimeline value, $Res Function(PaymentTimeline) _then) = _$PaymentTimelineCopyWithImpl;
@useResult
$Res call({
 RecurringPayment payment, List<PaymentMark> marks
});


$RecurringPaymentCopyWith<$Res> get payment;

}
/// @nodoc
class _$PaymentTimelineCopyWithImpl<$Res>
    implements $PaymentTimelineCopyWith<$Res> {
  _$PaymentTimelineCopyWithImpl(this._self, this._then);

  final PaymentTimeline _self;
  final $Res Function(PaymentTimeline) _then;

/// Create a copy of PaymentTimeline
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? payment = null,Object? marks = null,}) {
  return _then(_self.copyWith(
payment: null == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as RecurringPayment,marks: null == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as List<PaymentMark>,
  ));
}
/// Create a copy of PaymentTimeline
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecurringPaymentCopyWith<$Res> get payment {
  
  return $RecurringPaymentCopyWith<$Res>(_self.payment, (value) {
    return _then(_self.copyWith(payment: value));
  });
}
}


/// Adds pattern-matching-related methods to [PaymentTimeline].
extension PaymentTimelinePatterns on PaymentTimeline {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentTimeline value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentTimeline() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentTimeline value)  $default,){
final _that = this;
switch (_that) {
case _PaymentTimeline():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentTimeline value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentTimeline() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RecurringPayment payment,  List<PaymentMark> marks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentTimeline() when $default != null:
return $default(_that.payment,_that.marks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RecurringPayment payment,  List<PaymentMark> marks)  $default,) {final _that = this;
switch (_that) {
case _PaymentTimeline():
return $default(_that.payment,_that.marks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RecurringPayment payment,  List<PaymentMark> marks)?  $default,) {final _that = this;
switch (_that) {
case _PaymentTimeline() when $default != null:
return $default(_that.payment,_that.marks);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentTimeline extends PaymentTimeline {
  const _PaymentTimeline({required this.payment, required final  List<PaymentMark> marks}): _marks = marks,super._();
  

@override final  RecurringPayment payment;
/// Отметки этого платежа.
 final  List<PaymentMark> _marks;
/// Отметки этого платежа.
@override List<PaymentMark> get marks {
  if (_marks is EqualUnmodifiableListView) return _marks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_marks);
}


/// Create a copy of PaymentTimeline
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentTimelineCopyWith<_PaymentTimeline> get copyWith => __$PaymentTimelineCopyWithImpl<_PaymentTimeline>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentTimeline&&(identical(other.payment, payment) || other.payment == payment)&&const DeepCollectionEquality().equals(other._marks, _marks));
}


@override
int get hashCode => Object.hash(runtimeType,payment,const DeepCollectionEquality().hash(_marks));

@override
String toString() {
  return 'PaymentTimeline(payment: $payment, marks: $marks)';
}


}

/// @nodoc
abstract mixin class _$PaymentTimelineCopyWith<$Res> implements $PaymentTimelineCopyWith<$Res> {
  factory _$PaymentTimelineCopyWith(_PaymentTimeline value, $Res Function(_PaymentTimeline) _then) = __$PaymentTimelineCopyWithImpl;
@override @useResult
$Res call({
 RecurringPayment payment, List<PaymentMark> marks
});


@override $RecurringPaymentCopyWith<$Res> get payment;

}
/// @nodoc
class __$PaymentTimelineCopyWithImpl<$Res>
    implements _$PaymentTimelineCopyWith<$Res> {
  __$PaymentTimelineCopyWithImpl(this._self, this._then);

  final _PaymentTimeline _self;
  final $Res Function(_PaymentTimeline) _then;

/// Create a copy of PaymentTimeline
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? payment = null,Object? marks = null,}) {
  return _then(_PaymentTimeline(
payment: null == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as RecurringPayment,marks: null == marks ? _self._marks : marks // ignore: cast_nullable_to_non_nullable
as List<PaymentMark>,
  ));
}

/// Create a copy of PaymentTimeline
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecurringPaymentCopyWith<$Res> get payment {
  
  return $RecurringPaymentCopyWith<$Res>(_self.payment, (value) {
    return _then(_self.copyWith(payment: value));
  });
}
}

// dart format on
