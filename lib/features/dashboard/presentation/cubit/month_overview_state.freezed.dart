// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'month_overview_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthOverviewState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthOverviewState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MonthOverviewState()';
}


}

/// @nodoc
class $MonthOverviewStateCopyWith<$Res>  {
$MonthOverviewStateCopyWith(MonthOverviewState _, $Res Function(MonthOverviewState) __);
}


/// Adds pattern-matching-related methods to [MonthOverviewState].
extension MonthOverviewStatePatterns on MonthOverviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MonthOverviewLoading value)?  loading,TResult Function( MonthOverviewLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MonthOverviewLoading() when loading != null:
return loading(_that);case MonthOverviewLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MonthOverviewLoading value)  loading,required TResult Function( MonthOverviewLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case MonthOverviewLoading():
return loading(_that);case MonthOverviewLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MonthOverviewLoading value)?  loading,TResult? Function( MonthOverviewLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case MonthOverviewLoading() when loading != null:
return loading(_that);case MonthOverviewLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( MonthOverview overview)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MonthOverviewLoading() when loading != null:
return loading();case MonthOverviewLoaded() when loaded != null:
return loaded(_that.overview);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( MonthOverview overview)  loaded,}) {final _that = this;
switch (_that) {
case MonthOverviewLoading():
return loading();case MonthOverviewLoaded():
return loaded(_that.overview);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( MonthOverview overview)?  loaded,}) {final _that = this;
switch (_that) {
case MonthOverviewLoading() when loading != null:
return loading();case MonthOverviewLoaded() when loaded != null:
return loaded(_that.overview);case _:
  return null;

}
}

}

/// @nodoc


class MonthOverviewLoading implements MonthOverviewState {
  const MonthOverviewLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthOverviewLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MonthOverviewState.loading()';
}


}




/// @nodoc


class MonthOverviewLoaded implements MonthOverviewState {
  const MonthOverviewLoaded(this.overview);
  

 final  MonthOverview overview;

/// Create a copy of MonthOverviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthOverviewLoadedCopyWith<MonthOverviewLoaded> get copyWith => _$MonthOverviewLoadedCopyWithImpl<MonthOverviewLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthOverviewLoaded&&(identical(other.overview, overview) || other.overview == overview));
}


@override
int get hashCode => Object.hash(runtimeType,overview);

@override
String toString() {
  return 'MonthOverviewState.loaded(overview: $overview)';
}


}

/// @nodoc
abstract mixin class $MonthOverviewLoadedCopyWith<$Res> implements $MonthOverviewStateCopyWith<$Res> {
  factory $MonthOverviewLoadedCopyWith(MonthOverviewLoaded value, $Res Function(MonthOverviewLoaded) _then) = _$MonthOverviewLoadedCopyWithImpl;
@useResult
$Res call({
 MonthOverview overview
});


$MonthOverviewCopyWith<$Res> get overview;

}
/// @nodoc
class _$MonthOverviewLoadedCopyWithImpl<$Res>
    implements $MonthOverviewLoadedCopyWith<$Res> {
  _$MonthOverviewLoadedCopyWithImpl(this._self, this._then);

  final MonthOverviewLoaded _self;
  final $Res Function(MonthOverviewLoaded) _then;

/// Create a copy of MonthOverviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? overview = null,}) {
  return _then(MonthOverviewLoaded(
null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as MonthOverview,
  ));
}

/// Create a copy of MonthOverviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthOverviewCopyWith<$Res> get overview {
  
  return $MonthOverviewCopyWith<$Res>(_self.overview, (value) {
    return _then(_self.copyWith(overview: value));
  });
}
}

// dart format on
