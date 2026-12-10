// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_usage.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountUsage {

 int get entries; int get transfers; int get payments;
/// Create a copy of AccountUsage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountUsageCopyWith<AccountUsage> get copyWith => _$AccountUsageCopyWithImpl<AccountUsage>(this as AccountUsage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountUsage&&(identical(other.entries, entries) || other.entries == entries)&&(identical(other.transfers, transfers) || other.transfers == transfers)&&(identical(other.payments, payments) || other.payments == payments));
}


@override
int get hashCode => Object.hash(runtimeType,entries,transfers,payments);

@override
String toString() {
  return 'AccountUsage(entries: $entries, transfers: $transfers, payments: $payments)';
}


}

/// @nodoc
abstract mixin class $AccountUsageCopyWith<$Res>  {
  factory $AccountUsageCopyWith(AccountUsage value, $Res Function(AccountUsage) _then) = _$AccountUsageCopyWithImpl;
@useResult
$Res call({
 int entries, int transfers, int payments
});




}
/// @nodoc
class _$AccountUsageCopyWithImpl<$Res>
    implements $AccountUsageCopyWith<$Res> {
  _$AccountUsageCopyWithImpl(this._self, this._then);

  final AccountUsage _self;
  final $Res Function(AccountUsage) _then;

/// Create a copy of AccountUsage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,Object? transfers = null,Object? payments = null,}) {
  return _then(_self.copyWith(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as int,transfers: null == transfers ? _self.transfers : transfers // ignore: cast_nullable_to_non_nullable
as int,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountUsage].
extension AccountUsagePatterns on AccountUsage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountUsage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountUsage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountUsage value)  $default,){
final _that = this;
switch (_that) {
case _AccountUsage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountUsage value)?  $default,){
final _that = this;
switch (_that) {
case _AccountUsage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int entries,  int transfers,  int payments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountUsage() when $default != null:
return $default(_that.entries,_that.transfers,_that.payments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int entries,  int transfers,  int payments)  $default,) {final _that = this;
switch (_that) {
case _AccountUsage():
return $default(_that.entries,_that.transfers,_that.payments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int entries,  int transfers,  int payments)?  $default,) {final _that = this;
switch (_that) {
case _AccountUsage() when $default != null:
return $default(_that.entries,_that.transfers,_that.payments);case _:
  return null;

}
}

}

/// @nodoc


class _AccountUsage implements AccountUsage {
  const _AccountUsage({this.entries = 0, this.transfers = 0, this.payments = 0});
  

@override@JsonKey() final  int entries;
@override@JsonKey() final  int transfers;
@override@JsonKey() final  int payments;

/// Create a copy of AccountUsage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountUsageCopyWith<_AccountUsage> get copyWith => __$AccountUsageCopyWithImpl<_AccountUsage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountUsage&&(identical(other.entries, entries) || other.entries == entries)&&(identical(other.transfers, transfers) || other.transfers == transfers)&&(identical(other.payments, payments) || other.payments == payments));
}


@override
int get hashCode => Object.hash(runtimeType,entries,transfers,payments);

@override
String toString() {
  return 'AccountUsage(entries: $entries, transfers: $transfers, payments: $payments)';
}


}

/// @nodoc
abstract mixin class _$AccountUsageCopyWith<$Res> implements $AccountUsageCopyWith<$Res> {
  factory _$AccountUsageCopyWith(_AccountUsage value, $Res Function(_AccountUsage) _then) = __$AccountUsageCopyWithImpl;
@override @useResult
$Res call({
 int entries, int transfers, int payments
});




}
/// @nodoc
class __$AccountUsageCopyWithImpl<$Res>
    implements _$AccountUsageCopyWith<$Res> {
  __$AccountUsageCopyWithImpl(this._self, this._then);

  final _AccountUsage _self;
  final $Res Function(_AccountUsage) _then;

/// Create a copy of AccountUsage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,Object? transfers = null,Object? payments = null,}) {
  return _then(_AccountUsage(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as int,transfers: null == transfers ? _self.transfers : transfers // ignore: cast_nullable_to_non_nullable
as int,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
