// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day_entries_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DayEntriesState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayEntriesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DayEntriesState()';
}


}

/// @nodoc
class $DayEntriesStateCopyWith<$Res>  {
$DayEntriesStateCopyWith(DayEntriesState _, $Res Function(DayEntriesState) __);
}


/// Adds pattern-matching-related methods to [DayEntriesState].
extension DayEntriesStatePatterns on DayEntriesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DayEntriesLoading value)?  loading,TResult Function( DayEntriesLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DayEntriesLoading() when loading != null:
return loading(_that);case DayEntriesLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DayEntriesLoading value)  loading,required TResult Function( DayEntriesLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case DayEntriesLoading():
return loading(_that);case DayEntriesLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DayEntriesLoading value)?  loading,TResult? Function( DayEntriesLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case DayEntriesLoading() when loading != null:
return loading(_that);case DayEntriesLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( LedgerDay day)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DayEntriesLoading() when loading != null:
return loading();case DayEntriesLoaded() when loaded != null:
return loaded(_that.day);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( LedgerDay day)  loaded,}) {final _that = this;
switch (_that) {
case DayEntriesLoading():
return loading();case DayEntriesLoaded():
return loaded(_that.day);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( LedgerDay day)?  loaded,}) {final _that = this;
switch (_that) {
case DayEntriesLoading() when loading != null:
return loading();case DayEntriesLoaded() when loaded != null:
return loaded(_that.day);case _:
  return null;

}
}

}

/// @nodoc


class DayEntriesLoading implements DayEntriesState {
  const DayEntriesLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayEntriesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DayEntriesState.loading()';
}


}




/// @nodoc


class DayEntriesLoaded implements DayEntriesState {
  const DayEntriesLoaded(this.day);
  

 final  LedgerDay day;

/// Create a copy of DayEntriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayEntriesLoadedCopyWith<DayEntriesLoaded> get copyWith => _$DayEntriesLoadedCopyWithImpl<DayEntriesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayEntriesLoaded&&(identical(other.day, day) || other.day == day));
}


@override
int get hashCode => Object.hash(runtimeType,day);

@override
String toString() {
  return 'DayEntriesState.loaded(day: $day)';
}


}

/// @nodoc
abstract mixin class $DayEntriesLoadedCopyWith<$Res> implements $DayEntriesStateCopyWith<$Res> {
  factory $DayEntriesLoadedCopyWith(DayEntriesLoaded value, $Res Function(DayEntriesLoaded) _then) = _$DayEntriesLoadedCopyWithImpl;
@useResult
$Res call({
 LedgerDay day
});


$LedgerDayCopyWith<$Res> get day;

}
/// @nodoc
class _$DayEntriesLoadedCopyWithImpl<$Res>
    implements $DayEntriesLoadedCopyWith<$Res> {
  _$DayEntriesLoadedCopyWithImpl(this._self, this._then);

  final DayEntriesLoaded _self;
  final $Res Function(DayEntriesLoaded) _then;

/// Create a copy of DayEntriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? day = null,}) {
  return _then(DayEntriesLoaded(
null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as LedgerDay,
  ));
}

/// Create a copy of DayEntriesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LedgerDayCopyWith<$Res> get day {
  
  return $LedgerDayCopyWith<$Res>(_self.day, (value) {
    return _then(_self.copyWith(day: value));
  });
}
}

// dart format on
