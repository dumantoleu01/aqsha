// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'due_payment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DuePayment {

 PaymentTimeline get timeline; PaymentDue get due; PaymentMatch? get match;
/// Create a copy of DuePayment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DuePaymentCopyWith<DuePayment> get copyWith => _$DuePaymentCopyWithImpl<DuePayment>(this as DuePayment, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DuePayment&&(identical(other.timeline, timeline) || other.timeline == timeline)&&(identical(other.due, due) || other.due == due)&&(identical(other.match, match) || other.match == match));
}


@override
int get hashCode => Object.hash(runtimeType,timeline,due,match);

@override
String toString() {
  return 'DuePayment(timeline: $timeline, due: $due, match: $match)';
}


}

/// @nodoc
abstract mixin class $DuePaymentCopyWith<$Res>  {
  factory $DuePaymentCopyWith(DuePayment value, $Res Function(DuePayment) _then) = _$DuePaymentCopyWithImpl;
@useResult
$Res call({
 PaymentTimeline timeline, PaymentDue due, PaymentMatch? match
});


$PaymentTimelineCopyWith<$Res> get timeline;$PaymentDueCopyWith<$Res> get due;$PaymentMatchCopyWith<$Res>? get match;

}
/// @nodoc
class _$DuePaymentCopyWithImpl<$Res>
    implements $DuePaymentCopyWith<$Res> {
  _$DuePaymentCopyWithImpl(this._self, this._then);

  final DuePayment _self;
  final $Res Function(DuePayment) _then;

/// Create a copy of DuePayment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? timeline = null,Object? due = null,Object? match = freezed,}) {
  return _then(_self.copyWith(
timeline: null == timeline ? _self.timeline : timeline // ignore: cast_nullable_to_non_nullable
as PaymentTimeline,due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as PaymentDue,match: freezed == match ? _self.match : match // ignore: cast_nullable_to_non_nullable
as PaymentMatch?,
  ));
}
/// Create a copy of DuePayment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentTimelineCopyWith<$Res> get timeline {
  
  return $PaymentTimelineCopyWith<$Res>(_self.timeline, (value) {
    return _then(_self.copyWith(timeline: value));
  });
}/// Create a copy of DuePayment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentDueCopyWith<$Res> get due {
  
  return $PaymentDueCopyWith<$Res>(_self.due, (value) {
    return _then(_self.copyWith(due: value));
  });
}/// Create a copy of DuePayment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentMatchCopyWith<$Res>? get match {
    if (_self.match == null) {
    return null;
  }

  return $PaymentMatchCopyWith<$Res>(_self.match!, (value) {
    return _then(_self.copyWith(match: value));
  });
}
}


/// Adds pattern-matching-related methods to [DuePayment].
extension DuePaymentPatterns on DuePayment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DuePayment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DuePayment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DuePayment value)  $default,){
final _that = this;
switch (_that) {
case _DuePayment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DuePayment value)?  $default,){
final _that = this;
switch (_that) {
case _DuePayment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PaymentTimeline timeline,  PaymentDue due,  PaymentMatch? match)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DuePayment() when $default != null:
return $default(_that.timeline,_that.due,_that.match);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PaymentTimeline timeline,  PaymentDue due,  PaymentMatch? match)  $default,) {final _that = this;
switch (_that) {
case _DuePayment():
return $default(_that.timeline,_that.due,_that.match);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PaymentTimeline timeline,  PaymentDue due,  PaymentMatch? match)?  $default,) {final _that = this;
switch (_that) {
case _DuePayment() when $default != null:
return $default(_that.timeline,_that.due,_that.match);case _:
  return null;

}
}

}

/// @nodoc


class _DuePayment extends DuePayment {
  const _DuePayment({required this.timeline, required this.due, this.match}): super._();
  

@override final  PaymentTimeline timeline;
@override final  PaymentDue due;
@override final  PaymentMatch? match;

/// Create a copy of DuePayment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DuePaymentCopyWith<_DuePayment> get copyWith => __$DuePaymentCopyWithImpl<_DuePayment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DuePayment&&(identical(other.timeline, timeline) || other.timeline == timeline)&&(identical(other.due, due) || other.due == due)&&(identical(other.match, match) || other.match == match));
}


@override
int get hashCode => Object.hash(runtimeType,timeline,due,match);

@override
String toString() {
  return 'DuePayment(timeline: $timeline, due: $due, match: $match)';
}


}

/// @nodoc
abstract mixin class _$DuePaymentCopyWith<$Res> implements $DuePaymentCopyWith<$Res> {
  factory _$DuePaymentCopyWith(_DuePayment value, $Res Function(_DuePayment) _then) = __$DuePaymentCopyWithImpl;
@override @useResult
$Res call({
 PaymentTimeline timeline, PaymentDue due, PaymentMatch? match
});


@override $PaymentTimelineCopyWith<$Res> get timeline;@override $PaymentDueCopyWith<$Res> get due;@override $PaymentMatchCopyWith<$Res>? get match;

}
/// @nodoc
class __$DuePaymentCopyWithImpl<$Res>
    implements _$DuePaymentCopyWith<$Res> {
  __$DuePaymentCopyWithImpl(this._self, this._then);

  final _DuePayment _self;
  final $Res Function(_DuePayment) _then;

/// Create a copy of DuePayment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timeline = null,Object? due = null,Object? match = freezed,}) {
  return _then(_DuePayment(
timeline: null == timeline ? _self.timeline : timeline // ignore: cast_nullable_to_non_nullable
as PaymentTimeline,due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as PaymentDue,match: freezed == match ? _self.match : match // ignore: cast_nullable_to_non_nullable
as PaymentMatch?,
  ));
}

/// Create a copy of DuePayment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentTimelineCopyWith<$Res> get timeline {
  
  return $PaymentTimelineCopyWith<$Res>(_self.timeline, (value) {
    return _then(_self.copyWith(timeline: value));
  });
}/// Create a copy of DuePayment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentDueCopyWith<$Res> get due {
  
  return $PaymentDueCopyWith<$Res>(_self.due, (value) {
    return _then(_self.copyWith(due: value));
  });
}/// Create a copy of DuePayment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentMatchCopyWith<$Res>? get match {
    if (_self.match == null) {
    return null;
  }

  return $PaymentMatchCopyWith<$Res>(_self.match!, (value) {
    return _then(_self.copyWith(match: value));
  });
}
}

// dart format on
