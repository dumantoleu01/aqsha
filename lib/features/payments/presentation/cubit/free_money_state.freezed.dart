// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'free_money_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FreeMoneyState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FreeMoneyState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FreeMoneyState()';
}


}

/// @nodoc
class $FreeMoneyStateCopyWith<$Res>  {
$FreeMoneyStateCopyWith(FreeMoneyState _, $Res Function(FreeMoneyState) __);
}


/// Adds pattern-matching-related methods to [FreeMoneyState].
extension FreeMoneyStatePatterns on FreeMoneyState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FreeMoneyLoading value)?  loading,TResult Function( FreeMoneyLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FreeMoneyLoading() when loading != null:
return loading(_that);case FreeMoneyLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FreeMoneyLoading value)  loading,required TResult Function( FreeMoneyLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case FreeMoneyLoading():
return loading(_that);case FreeMoneyLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FreeMoneyLoading value)?  loading,TResult? Function( FreeMoneyLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case FreeMoneyLoading() when loading != null:
return loading(_that);case FreeMoneyLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( FreeUntilPayday free,  List<DuePayment> upcoming,  bool paydayGuessed,  bool hasPayments,  Map<int, Category> categories)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FreeMoneyLoading() when loading != null:
return loading();case FreeMoneyLoaded() when loaded != null:
return loaded(_that.free,_that.upcoming,_that.paydayGuessed,_that.hasPayments,_that.categories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( FreeUntilPayday free,  List<DuePayment> upcoming,  bool paydayGuessed,  bool hasPayments,  Map<int, Category> categories)  loaded,}) {final _that = this;
switch (_that) {
case FreeMoneyLoading():
return loading();case FreeMoneyLoaded():
return loaded(_that.free,_that.upcoming,_that.paydayGuessed,_that.hasPayments,_that.categories);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( FreeUntilPayday free,  List<DuePayment> upcoming,  bool paydayGuessed,  bool hasPayments,  Map<int, Category> categories)?  loaded,}) {final _that = this;
switch (_that) {
case FreeMoneyLoading() when loading != null:
return loading();case FreeMoneyLoaded() when loaded != null:
return loaded(_that.free,_that.upcoming,_that.paydayGuessed,_that.hasPayments,_that.categories);case _:
  return null;

}
}

}

/// @nodoc


class FreeMoneyLoading implements FreeMoneyState {
  const FreeMoneyLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FreeMoneyLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FreeMoneyState.loading()';
}


}




/// @nodoc


class FreeMoneyLoaded implements FreeMoneyState {
  const FreeMoneyLoaded({required this.free, required final  List<DuePayment> upcoming, required this.paydayGuessed, required this.hasPayments, required final  Map<int, Category> categories}): _upcoming = upcoming,_categories = categories;
  

 final  FreeUntilPayday free;
 final  List<DuePayment> _upcoming;
 List<DuePayment> get upcoming {
  if (_upcoming is EqualUnmodifiableListView) return _upcoming;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upcoming);
}

 final  bool paydayGuessed;
 final  bool hasPayments;
 final  Map<int, Category> _categories;
 Map<int, Category> get categories {
  if (_categories is EqualUnmodifiableMapView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_categories);
}


/// Create a copy of FreeMoneyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FreeMoneyLoadedCopyWith<FreeMoneyLoaded> get copyWith => _$FreeMoneyLoadedCopyWithImpl<FreeMoneyLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FreeMoneyLoaded&&(identical(other.free, free) || other.free == free)&&const DeepCollectionEquality().equals(other._upcoming, _upcoming)&&(identical(other.paydayGuessed, paydayGuessed) || other.paydayGuessed == paydayGuessed)&&(identical(other.hasPayments, hasPayments) || other.hasPayments == hasPayments)&&const DeepCollectionEquality().equals(other._categories, _categories));
}


@override
int get hashCode => Object.hash(runtimeType,free,const DeepCollectionEquality().hash(_upcoming),paydayGuessed,hasPayments,const DeepCollectionEquality().hash(_categories));

@override
String toString() {
  return 'FreeMoneyState.loaded(free: $free, upcoming: $upcoming, paydayGuessed: $paydayGuessed, hasPayments: $hasPayments, categories: $categories)';
}


}

/// @nodoc
abstract mixin class $FreeMoneyLoadedCopyWith<$Res> implements $FreeMoneyStateCopyWith<$Res> {
  factory $FreeMoneyLoadedCopyWith(FreeMoneyLoaded value, $Res Function(FreeMoneyLoaded) _then) = _$FreeMoneyLoadedCopyWithImpl;
@useResult
$Res call({
 FreeUntilPayday free, List<DuePayment> upcoming, bool paydayGuessed, bool hasPayments, Map<int, Category> categories
});


$FreeUntilPaydayCopyWith<$Res> get free;

}
/// @nodoc
class _$FreeMoneyLoadedCopyWithImpl<$Res>
    implements $FreeMoneyLoadedCopyWith<$Res> {
  _$FreeMoneyLoadedCopyWithImpl(this._self, this._then);

  final FreeMoneyLoaded _self;
  final $Res Function(FreeMoneyLoaded) _then;

/// Create a copy of FreeMoneyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? free = null,Object? upcoming = null,Object? paydayGuessed = null,Object? hasPayments = null,Object? categories = null,}) {
  return _then(FreeMoneyLoaded(
free: null == free ? _self.free : free // ignore: cast_nullable_to_non_nullable
as FreeUntilPayday,upcoming: null == upcoming ? _self._upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as List<DuePayment>,paydayGuessed: null == paydayGuessed ? _self.paydayGuessed : paydayGuessed // ignore: cast_nullable_to_non_nullable
as bool,hasPayments: null == hasPayments ? _self.hasPayments : hasPayments // ignore: cast_nullable_to_non_nullable
as bool,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as Map<int, Category>,
  ));
}

/// Create a copy of FreeMoneyState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FreeUntilPaydayCopyWith<$Res> get free {
  
  return $FreeUntilPaydayCopyWith<$Res>(_self.free, (value) {
    return _then(_self.copyWith(free: value));
  });
}
}

// dart format on
