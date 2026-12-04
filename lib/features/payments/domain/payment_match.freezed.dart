// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_match.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentMatch {

 PaymentDue get due; TransactionListItem get transaction;
/// Create a copy of PaymentMatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentMatchCopyWith<PaymentMatch> get copyWith => _$PaymentMatchCopyWithImpl<PaymentMatch>(this as PaymentMatch, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentMatch&&(identical(other.due, due) || other.due == due)&&(identical(other.transaction, transaction) || other.transaction == transaction));
}


@override
int get hashCode => Object.hash(runtimeType,due,transaction);

@override
String toString() {
  return 'PaymentMatch(due: $due, transaction: $transaction)';
}


}

/// @nodoc
abstract mixin class $PaymentMatchCopyWith<$Res>  {
  factory $PaymentMatchCopyWith(PaymentMatch value, $Res Function(PaymentMatch) _then) = _$PaymentMatchCopyWithImpl;
@useResult
$Res call({
 PaymentDue due, TransactionListItem transaction
});


$PaymentDueCopyWith<$Res> get due;$TransactionListItemCopyWith<$Res> get transaction;

}
/// @nodoc
class _$PaymentMatchCopyWithImpl<$Res>
    implements $PaymentMatchCopyWith<$Res> {
  _$PaymentMatchCopyWithImpl(this._self, this._then);

  final PaymentMatch _self;
  final $Res Function(PaymentMatch) _then;

/// Create a copy of PaymentMatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? due = null,Object? transaction = null,}) {
  return _then(_self.copyWith(
due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as PaymentDue,transaction: null == transaction ? _self.transaction : transaction // ignore: cast_nullable_to_non_nullable
as TransactionListItem,
  ));
}
/// Create a copy of PaymentMatch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentDueCopyWith<$Res> get due {
  
  return $PaymentDueCopyWith<$Res>(_self.due, (value) {
    return _then(_self.copyWith(due: value));
  });
}/// Create a copy of PaymentMatch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionListItemCopyWith<$Res> get transaction {
  
  return $TransactionListItemCopyWith<$Res>(_self.transaction, (value) {
    return _then(_self.copyWith(transaction: value));
  });
}
}


/// Adds pattern-matching-related methods to [PaymentMatch].
extension PaymentMatchPatterns on PaymentMatch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentMatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentMatch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentMatch value)  $default,){
final _that = this;
switch (_that) {
case _PaymentMatch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentMatch value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentMatch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PaymentDue due,  TransactionListItem transaction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentMatch() when $default != null:
return $default(_that.due,_that.transaction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PaymentDue due,  TransactionListItem transaction)  $default,) {final _that = this;
switch (_that) {
case _PaymentMatch():
return $default(_that.due,_that.transaction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PaymentDue due,  TransactionListItem transaction)?  $default,) {final _that = this;
switch (_that) {
case _PaymentMatch() when $default != null:
return $default(_that.due,_that.transaction);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentMatch implements PaymentMatch {
  const _PaymentMatch({required this.due, required this.transaction});
  

@override final  PaymentDue due;
@override final  TransactionListItem transaction;

/// Create a copy of PaymentMatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentMatchCopyWith<_PaymentMatch> get copyWith => __$PaymentMatchCopyWithImpl<_PaymentMatch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentMatch&&(identical(other.due, due) || other.due == due)&&(identical(other.transaction, transaction) || other.transaction == transaction));
}


@override
int get hashCode => Object.hash(runtimeType,due,transaction);

@override
String toString() {
  return 'PaymentMatch(due: $due, transaction: $transaction)';
}


}

/// @nodoc
abstract mixin class _$PaymentMatchCopyWith<$Res> implements $PaymentMatchCopyWith<$Res> {
  factory _$PaymentMatchCopyWith(_PaymentMatch value, $Res Function(_PaymentMatch) _then) = __$PaymentMatchCopyWithImpl;
@override @useResult
$Res call({
 PaymentDue due, TransactionListItem transaction
});


@override $PaymentDueCopyWith<$Res> get due;@override $TransactionListItemCopyWith<$Res> get transaction;

}
/// @nodoc
class __$PaymentMatchCopyWithImpl<$Res>
    implements _$PaymentMatchCopyWith<$Res> {
  __$PaymentMatchCopyWithImpl(this._self, this._then);

  final _PaymentMatch _self;
  final $Res Function(_PaymentMatch) _then;

/// Create a copy of PaymentMatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? due = null,Object? transaction = null,}) {
  return _then(_PaymentMatch(
due: null == due ? _self.due : due // ignore: cast_nullable_to_non_nullable
as PaymentDue,transaction: null == transaction ? _self.transaction : transaction // ignore: cast_nullable_to_non_nullable
as TransactionListItem,
  ));
}

/// Create a copy of PaymentMatch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentDueCopyWith<$Res> get due {
  
  return $PaymentDueCopyWith<$Res>(_self.due, (value) {
    return _then(_self.copyWith(due: value));
  });
}/// Create a copy of PaymentMatch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionListItemCopyWith<$Res> get transaction {
  
  return $TransactionListItemCopyWith<$Res>(_self.transaction, (value) {
    return _then(_self.copyWith(transaction: value));
  });
}
}

// dart format on
