// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'opening_fix.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OpeningFix {

 int get accountId; DateTime get date; int get bankMinor; int get fromMinor; int get toMinor; bool get apply;
/// Create a copy of OpeningFix
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpeningFixCopyWith<OpeningFix> get copyWith => _$OpeningFixCopyWithImpl<OpeningFix>(this as OpeningFix, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpeningFix&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.date, date) || other.date == date)&&(identical(other.bankMinor, bankMinor) || other.bankMinor == bankMinor)&&(identical(other.fromMinor, fromMinor) || other.fromMinor == fromMinor)&&(identical(other.toMinor, toMinor) || other.toMinor == toMinor)&&(identical(other.apply, apply) || other.apply == apply));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,date,bankMinor,fromMinor,toMinor,apply);

@override
String toString() {
  return 'OpeningFix(accountId: $accountId, date: $date, bankMinor: $bankMinor, fromMinor: $fromMinor, toMinor: $toMinor, apply: $apply)';
}


}

/// @nodoc
abstract mixin class $OpeningFixCopyWith<$Res>  {
  factory $OpeningFixCopyWith(OpeningFix value, $Res Function(OpeningFix) _then) = _$OpeningFixCopyWithImpl;
@useResult
$Res call({
 int accountId, DateTime date, int bankMinor, int fromMinor, int toMinor, bool apply
});




}
/// @nodoc
class _$OpeningFixCopyWithImpl<$Res>
    implements $OpeningFixCopyWith<$Res> {
  _$OpeningFixCopyWithImpl(this._self, this._then);

  final OpeningFix _self;
  final $Res Function(OpeningFix) _then;

/// Create a copy of OpeningFix
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accountId = null,Object? date = null,Object? bankMinor = null,Object? fromMinor = null,Object? toMinor = null,Object? apply = null,}) {
  return _then(_self.copyWith(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,bankMinor: null == bankMinor ? _self.bankMinor : bankMinor // ignore: cast_nullable_to_non_nullable
as int,fromMinor: null == fromMinor ? _self.fromMinor : fromMinor // ignore: cast_nullable_to_non_nullable
as int,toMinor: null == toMinor ? _self.toMinor : toMinor // ignore: cast_nullable_to_non_nullable
as int,apply: null == apply ? _self.apply : apply // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OpeningFix].
extension OpeningFixPatterns on OpeningFix {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpeningFix value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpeningFix() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpeningFix value)  $default,){
final _that = this;
switch (_that) {
case _OpeningFix():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpeningFix value)?  $default,){
final _that = this;
switch (_that) {
case _OpeningFix() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int accountId,  DateTime date,  int bankMinor,  int fromMinor,  int toMinor,  bool apply)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpeningFix() when $default != null:
return $default(_that.accountId,_that.date,_that.bankMinor,_that.fromMinor,_that.toMinor,_that.apply);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int accountId,  DateTime date,  int bankMinor,  int fromMinor,  int toMinor,  bool apply)  $default,) {final _that = this;
switch (_that) {
case _OpeningFix():
return $default(_that.accountId,_that.date,_that.bankMinor,_that.fromMinor,_that.toMinor,_that.apply);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int accountId,  DateTime date,  int bankMinor,  int fromMinor,  int toMinor,  bool apply)?  $default,) {final _that = this;
switch (_that) {
case _OpeningFix() when $default != null:
return $default(_that.accountId,_that.date,_that.bankMinor,_that.fromMinor,_that.toMinor,_that.apply);case _:
  return null;

}
}

}

/// @nodoc


class _OpeningFix implements OpeningFix {
  const _OpeningFix({required this.accountId, required this.date, required this.bankMinor, required this.fromMinor, required this.toMinor, this.apply = true});
  

@override final  int accountId;
@override final  DateTime date;
@override final  int bankMinor;
@override final  int fromMinor;
@override final  int toMinor;
@override@JsonKey() final  bool apply;

/// Create a copy of OpeningFix
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpeningFixCopyWith<_OpeningFix> get copyWith => __$OpeningFixCopyWithImpl<_OpeningFix>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpeningFix&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.date, date) || other.date == date)&&(identical(other.bankMinor, bankMinor) || other.bankMinor == bankMinor)&&(identical(other.fromMinor, fromMinor) || other.fromMinor == fromMinor)&&(identical(other.toMinor, toMinor) || other.toMinor == toMinor)&&(identical(other.apply, apply) || other.apply == apply));
}


@override
int get hashCode => Object.hash(runtimeType,accountId,date,bankMinor,fromMinor,toMinor,apply);

@override
String toString() {
  return 'OpeningFix(accountId: $accountId, date: $date, bankMinor: $bankMinor, fromMinor: $fromMinor, toMinor: $toMinor, apply: $apply)';
}


}

/// @nodoc
abstract mixin class _$OpeningFixCopyWith<$Res> implements $OpeningFixCopyWith<$Res> {
  factory _$OpeningFixCopyWith(_OpeningFix value, $Res Function(_OpeningFix) _then) = __$OpeningFixCopyWithImpl;
@override @useResult
$Res call({
 int accountId, DateTime date, int bankMinor, int fromMinor, int toMinor, bool apply
});




}
/// @nodoc
class __$OpeningFixCopyWithImpl<$Res>
    implements _$OpeningFixCopyWith<$Res> {
  __$OpeningFixCopyWithImpl(this._self, this._then);

  final _OpeningFix _self;
  final $Res Function(_OpeningFix) _then;

/// Create a copy of OpeningFix
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accountId = null,Object? date = null,Object? bankMinor = null,Object? fromMinor = null,Object? toMinor = null,Object? apply = null,}) {
  return _then(_OpeningFix(
accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,bankMinor: null == bankMinor ? _self.bankMinor : bankMinor // ignore: cast_nullable_to_non_nullable
as int,fromMinor: null == fromMinor ? _self.fromMinor : fromMinor // ignore: cast_nullable_to_non_nullable
as int,toMinor: null == toMinor ? _self.toMinor : toMinor // ignore: cast_nullable_to_non_nullable
as int,apply: null == apply ? _self.apply : apply // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
