// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payday_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaydayState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaydayState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaydayState()';
}


}

/// @nodoc
class $PaydayStateCopyWith<$Res>  {
$PaydayStateCopyWith(PaydayState _, $Res Function(PaydayState) __);
}


/// Adds pattern-matching-related methods to [PaydayState].
extension PaydayStatePatterns on PaydayState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PaydayLoading value)?  loading,TResult Function( PaydayLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PaydayLoading() when loading != null:
return loading(_that);case PaydayLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PaydayLoading value)  loading,required TResult Function( PaydayLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case PaydayLoading():
return loading(_that);case PaydayLoaded():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PaydayLoading value)?  loading,TResult? Function( PaydayLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case PaydayLoading() when loading != null:
return loading(_that);case PaydayLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( int day,  bool guessed)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PaydayLoading() when loading != null:
return loading();case PaydayLoaded() when loaded != null:
return loaded(_that.day,_that.guessed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( int day,  bool guessed)  loaded,}) {final _that = this;
switch (_that) {
case PaydayLoading():
return loading();case PaydayLoaded():
return loaded(_that.day,_that.guessed);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( int day,  bool guessed)?  loaded,}) {final _that = this;
switch (_that) {
case PaydayLoading() when loading != null:
return loading();case PaydayLoaded() when loaded != null:
return loaded(_that.day,_that.guessed);case _:
  return null;

}
}

}

/// @nodoc


class PaydayLoading implements PaydayState {
  const PaydayLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaydayLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaydayState.loading()';
}


}




/// @nodoc


class PaydayLoaded implements PaydayState {
  const PaydayLoaded({required this.day, required this.guessed});
  

 final  int day;
 final  bool guessed;

/// Create a copy of PaydayState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaydayLoadedCopyWith<PaydayLoaded> get copyWith => _$PaydayLoadedCopyWithImpl<PaydayLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaydayLoaded&&(identical(other.day, day) || other.day == day)&&(identical(other.guessed, guessed) || other.guessed == guessed));
}


@override
int get hashCode => Object.hash(runtimeType,day,guessed);

@override
String toString() {
  return 'PaydayState.loaded(day: $day, guessed: $guessed)';
}


}

/// @nodoc
abstract mixin class $PaydayLoadedCopyWith<$Res> implements $PaydayStateCopyWith<$Res> {
  factory $PaydayLoadedCopyWith(PaydayLoaded value, $Res Function(PaydayLoaded) _then) = _$PaydayLoadedCopyWithImpl;
@useResult
$Res call({
 int day, bool guessed
});




}
/// @nodoc
class _$PaydayLoadedCopyWithImpl<$Res>
    implements $PaydayLoadedCopyWith<$Res> {
  _$PaydayLoadedCopyWithImpl(this._self, this._then);

  final PaydayLoaded _self;
  final $Res Function(PaydayLoaded) _then;

/// Create a copy of PaydayState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? day = null,Object? guessed = null,}) {
  return _then(PaydayLoaded(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,guessed: null == guessed ? _self.guessed : guessed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
