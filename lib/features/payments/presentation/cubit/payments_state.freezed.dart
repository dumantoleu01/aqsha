// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payments_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaymentsState()';
}


}

/// @nodoc
class $PaymentsStateCopyWith<$Res>  {
$PaymentsStateCopyWith(PaymentsState _, $Res Function(PaymentsState) __);
}


/// Adds pattern-matching-related methods to [PaymentsState].
extension PaymentsStatePatterns on PaymentsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PaymentsLoading value)?  loading,TResult Function( PaymentsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PaymentsLoading() when loading != null:
return loading(_that);case PaymentsLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PaymentsLoading value)  loading,required TResult Function( PaymentsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case PaymentsLoading():
return loading(_that);case PaymentsLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PaymentsLoading value)?  loading,TResult? Function( PaymentsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case PaymentsLoading() when loading != null:
return loading(_that);case PaymentsLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( PaymentsOverview overview,  Map<int, Category> categories)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PaymentsLoading() when loading != null:
return loading();case PaymentsLoaded() when loaded != null:
return loaded(_that.overview,_that.categories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( PaymentsOverview overview,  Map<int, Category> categories)  loaded,}) {final _that = this;
switch (_that) {
case PaymentsLoading():
return loading();case PaymentsLoaded():
return loaded(_that.overview,_that.categories);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( PaymentsOverview overview,  Map<int, Category> categories)?  loaded,}) {final _that = this;
switch (_that) {
case PaymentsLoading() when loading != null:
return loading();case PaymentsLoaded() when loaded != null:
return loaded(_that.overview,_that.categories);case _:
  return null;

}
}

}

/// @nodoc


class PaymentsLoading implements PaymentsState {
  const PaymentsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaymentsState.loading()';
}


}




/// @nodoc


class PaymentsLoaded implements PaymentsState {
  const PaymentsLoaded({required this.overview, required final  Map<int, Category> categories}): _categories = categories;
  

 final  PaymentsOverview overview;
 final  Map<int, Category> _categories;
 Map<int, Category> get categories {
  if (_categories is EqualUnmodifiableMapView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_categories);
}


/// Create a copy of PaymentsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentsLoadedCopyWith<PaymentsLoaded> get copyWith => _$PaymentsLoadedCopyWithImpl<PaymentsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentsLoaded&&(identical(other.overview, overview) || other.overview == overview)&&const DeepCollectionEquality().equals(other._categories, _categories));
}


@override
int get hashCode => Object.hash(runtimeType,overview,const DeepCollectionEquality().hash(_categories));

@override
String toString() {
  return 'PaymentsState.loaded(overview: $overview, categories: $categories)';
}


}

/// @nodoc
abstract mixin class $PaymentsLoadedCopyWith<$Res> implements $PaymentsStateCopyWith<$Res> {
  factory $PaymentsLoadedCopyWith(PaymentsLoaded value, $Res Function(PaymentsLoaded) _then) = _$PaymentsLoadedCopyWithImpl;
@useResult
$Res call({
 PaymentsOverview overview, Map<int, Category> categories
});


$PaymentsOverviewCopyWith<$Res> get overview;

}
/// @nodoc
class _$PaymentsLoadedCopyWithImpl<$Res>
    implements $PaymentsLoadedCopyWith<$Res> {
  _$PaymentsLoadedCopyWithImpl(this._self, this._then);

  final PaymentsLoaded _self;
  final $Res Function(PaymentsLoaded) _then;

/// Create a copy of PaymentsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? overview = null,Object? categories = null,}) {
  return _then(PaymentsLoaded(
overview: null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as PaymentsOverview,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as Map<int, Category>,
  ));
}

/// Create a copy of PaymentsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentsOverviewCopyWith<$Res> get overview {
  
  return $PaymentsOverviewCopyWith<$Res>(_self.overview, (value) {
    return _then(_self.copyWith(overview: value));
  });
}
}

// dart format on
