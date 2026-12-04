// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_allowance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TodayAllowance {

 AllowanceSource get source;/// Можно на сегодня всего («из N ₸»), не меньше нуля.
 int get dailyMinor; int get spentTodayMinor;
/// Create a copy of TodayAllowance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayAllowanceCopyWith<TodayAllowance> get copyWith => _$TodayAllowanceCopyWithImpl<TodayAllowance>(this as TodayAllowance, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayAllowance&&(identical(other.source, source) || other.source == source)&&(identical(other.dailyMinor, dailyMinor) || other.dailyMinor == dailyMinor)&&(identical(other.spentTodayMinor, spentTodayMinor) || other.spentTodayMinor == spentTodayMinor));
}


@override
int get hashCode => Object.hash(runtimeType,source,dailyMinor,spentTodayMinor);

@override
String toString() {
  return 'TodayAllowance(source: $source, dailyMinor: $dailyMinor, spentTodayMinor: $spentTodayMinor)';
}


}

/// @nodoc
abstract mixin class $TodayAllowanceCopyWith<$Res>  {
  factory $TodayAllowanceCopyWith(TodayAllowance value, $Res Function(TodayAllowance) _then) = _$TodayAllowanceCopyWithImpl;
@useResult
$Res call({
 AllowanceSource source, int dailyMinor, int spentTodayMinor
});




}
/// @nodoc
class _$TodayAllowanceCopyWithImpl<$Res>
    implements $TodayAllowanceCopyWith<$Res> {
  _$TodayAllowanceCopyWithImpl(this._self, this._then);

  final TodayAllowance _self;
  final $Res Function(TodayAllowance) _then;

/// Create a copy of TodayAllowance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? dailyMinor = null,Object? spentTodayMinor = null,}) {
  return _then(_self.copyWith(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as AllowanceSource,dailyMinor: null == dailyMinor ? _self.dailyMinor : dailyMinor // ignore: cast_nullable_to_non_nullable
as int,spentTodayMinor: null == spentTodayMinor ? _self.spentTodayMinor : spentTodayMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TodayAllowance].
extension TodayAllowancePatterns on TodayAllowance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayAllowance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayAllowance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayAllowance value)  $default,){
final _that = this;
switch (_that) {
case _TodayAllowance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayAllowance value)?  $default,){
final _that = this;
switch (_that) {
case _TodayAllowance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AllowanceSource source,  int dailyMinor,  int spentTodayMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayAllowance() when $default != null:
return $default(_that.source,_that.dailyMinor,_that.spentTodayMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AllowanceSource source,  int dailyMinor,  int spentTodayMinor)  $default,) {final _that = this;
switch (_that) {
case _TodayAllowance():
return $default(_that.source,_that.dailyMinor,_that.spentTodayMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AllowanceSource source,  int dailyMinor,  int spentTodayMinor)?  $default,) {final _that = this;
switch (_that) {
case _TodayAllowance() when $default != null:
return $default(_that.source,_that.dailyMinor,_that.spentTodayMinor);case _:
  return null;

}
}

}

/// @nodoc


class _TodayAllowance extends TodayAllowance {
  const _TodayAllowance({required this.source, required this.dailyMinor, required this.spentTodayMinor}): super._();
  

@override final  AllowanceSource source;
/// Можно на сегодня всего («из N ₸»), не меньше нуля.
@override final  int dailyMinor;
@override final  int spentTodayMinor;

/// Create a copy of TodayAllowance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayAllowanceCopyWith<_TodayAllowance> get copyWith => __$TodayAllowanceCopyWithImpl<_TodayAllowance>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayAllowance&&(identical(other.source, source) || other.source == source)&&(identical(other.dailyMinor, dailyMinor) || other.dailyMinor == dailyMinor)&&(identical(other.spentTodayMinor, spentTodayMinor) || other.spentTodayMinor == spentTodayMinor));
}


@override
int get hashCode => Object.hash(runtimeType,source,dailyMinor,spentTodayMinor);

@override
String toString() {
  return 'TodayAllowance(source: $source, dailyMinor: $dailyMinor, spentTodayMinor: $spentTodayMinor)';
}


}

/// @nodoc
abstract mixin class _$TodayAllowanceCopyWith<$Res> implements $TodayAllowanceCopyWith<$Res> {
  factory _$TodayAllowanceCopyWith(_TodayAllowance value, $Res Function(_TodayAllowance) _then) = __$TodayAllowanceCopyWithImpl;
@override @useResult
$Res call({
 AllowanceSource source, int dailyMinor, int spentTodayMinor
});




}
/// @nodoc
class __$TodayAllowanceCopyWithImpl<$Res>
    implements _$TodayAllowanceCopyWith<$Res> {
  __$TodayAllowanceCopyWithImpl(this._self, this._then);

  final _TodayAllowance _self;
  final $Res Function(_TodayAllowance) _then;

/// Create a copy of TodayAllowance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? dailyMinor = null,Object? spentTodayMinor = null,}) {
  return _then(_TodayAllowance(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as AllowanceSource,dailyMinor: null == dailyMinor ? _self.dailyMinor : dailyMinor // ignore: cast_nullable_to_non_nullable
as int,spentTodayMinor: null == spentTodayMinor ? _self.spentTodayMinor : spentTodayMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
