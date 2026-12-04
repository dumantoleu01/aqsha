// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_breakdown.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryBreakdown {

 List<CategorySpending> get categories;
/// Create a copy of CategoryBreakdown
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryBreakdownCopyWith<CategoryBreakdown> get copyWith => _$CategoryBreakdownCopyWithImpl<CategoryBreakdown>(this as CategoryBreakdown, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryBreakdown&&const DeepCollectionEquality().equals(other.categories, categories));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(categories));

@override
String toString() {
  return 'CategoryBreakdown(categories: $categories)';
}


}

/// @nodoc
abstract mixin class $CategoryBreakdownCopyWith<$Res>  {
  factory $CategoryBreakdownCopyWith(CategoryBreakdown value, $Res Function(CategoryBreakdown) _then) = _$CategoryBreakdownCopyWithImpl;
@useResult
$Res call({
 List<CategorySpending> categories
});




}
/// @nodoc
class _$CategoryBreakdownCopyWithImpl<$Res>
    implements $CategoryBreakdownCopyWith<$Res> {
  _$CategoryBreakdownCopyWithImpl(this._self, this._then);

  final CategoryBreakdown _self;
  final $Res Function(CategoryBreakdown) _then;

/// Create a copy of CategoryBreakdown
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categories = null,}) {
  return _then(_self.copyWith(
categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategorySpending>,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryBreakdown].
extension CategoryBreakdownPatterns on CategoryBreakdown {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryBreakdown value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryBreakdown() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryBreakdown value)  $default,){
final _that = this;
switch (_that) {
case _CategoryBreakdown():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryBreakdown value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryBreakdown() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CategorySpending> categories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryBreakdown() when $default != null:
return $default(_that.categories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CategorySpending> categories)  $default,) {final _that = this;
switch (_that) {
case _CategoryBreakdown():
return $default(_that.categories);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CategorySpending> categories)?  $default,) {final _that = this;
switch (_that) {
case _CategoryBreakdown() when $default != null:
return $default(_that.categories);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryBreakdown extends CategoryBreakdown {
  const _CategoryBreakdown({required final  List<CategorySpending> categories}): _categories = categories,super._();
  

 final  List<CategorySpending> _categories;
@override List<CategorySpending> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}


/// Create a copy of CategoryBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryBreakdownCopyWith<_CategoryBreakdown> get copyWith => __$CategoryBreakdownCopyWithImpl<_CategoryBreakdown>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryBreakdown&&const DeepCollectionEquality().equals(other._categories, _categories));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories));

@override
String toString() {
  return 'CategoryBreakdown(categories: $categories)';
}


}

/// @nodoc
abstract mixin class _$CategoryBreakdownCopyWith<$Res> implements $CategoryBreakdownCopyWith<$Res> {
  factory _$CategoryBreakdownCopyWith(_CategoryBreakdown value, $Res Function(_CategoryBreakdown) _then) = __$CategoryBreakdownCopyWithImpl;
@override @useResult
$Res call({
 List<CategorySpending> categories
});




}
/// @nodoc
class __$CategoryBreakdownCopyWithImpl<$Res>
    implements _$CategoryBreakdownCopyWith<$Res> {
  __$CategoryBreakdownCopyWithImpl(this._self, this._then);

  final _CategoryBreakdown _self;
  final $Res Function(_CategoryBreakdown) _then;

/// Create a copy of CategoryBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categories = null,}) {
  return _then(_CategoryBreakdown(
categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategorySpending>,
  ));
}


}

/// @nodoc
mixin _$BreakdownSlice {

 CategorySpending? get category; int get minor;
/// Create a copy of BreakdownSlice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BreakdownSliceCopyWith<BreakdownSlice> get copyWith => _$BreakdownSliceCopyWithImpl<BreakdownSlice>(this as BreakdownSlice, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BreakdownSlice&&(identical(other.category, category) || other.category == category)&&(identical(other.minor, minor) || other.minor == minor));
}


@override
int get hashCode => Object.hash(runtimeType,category,minor);

@override
String toString() {
  return 'BreakdownSlice(category: $category, minor: $minor)';
}


}

/// @nodoc
abstract mixin class $BreakdownSliceCopyWith<$Res>  {
  factory $BreakdownSliceCopyWith(BreakdownSlice value, $Res Function(BreakdownSlice) _then) = _$BreakdownSliceCopyWithImpl;
@useResult
$Res call({
 CategorySpending? category, int minor
});


$CategorySpendingCopyWith<$Res>? get category;

}
/// @nodoc
class _$BreakdownSliceCopyWithImpl<$Res>
    implements $BreakdownSliceCopyWith<$Res> {
  _$BreakdownSliceCopyWithImpl(this._self, this._then);

  final BreakdownSlice _self;
  final $Res Function(BreakdownSlice) _then;

/// Create a copy of BreakdownSlice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = freezed,Object? minor = null,}) {
  return _then(_self.copyWith(
category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategorySpending?,minor: null == minor ? _self.minor : minor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of BreakdownSlice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategorySpendingCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategorySpendingCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [BreakdownSlice].
extension BreakdownSlicePatterns on BreakdownSlice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BreakdownSlice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BreakdownSlice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BreakdownSlice value)  $default,){
final _that = this;
switch (_that) {
case _BreakdownSlice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BreakdownSlice value)?  $default,){
final _that = this;
switch (_that) {
case _BreakdownSlice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CategorySpending? category,  int minor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BreakdownSlice() when $default != null:
return $default(_that.category,_that.minor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CategorySpending? category,  int minor)  $default,) {final _that = this;
switch (_that) {
case _BreakdownSlice():
return $default(_that.category,_that.minor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CategorySpending? category,  int minor)?  $default,) {final _that = this;
switch (_that) {
case _BreakdownSlice() when $default != null:
return $default(_that.category,_that.minor);case _:
  return null;

}
}

}

/// @nodoc


class _BreakdownSlice extends BreakdownSlice {
  const _BreakdownSlice({this.category, required this.minor}): super._();
  

@override final  CategorySpending? category;
@override final  int minor;

/// Create a copy of BreakdownSlice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BreakdownSliceCopyWith<_BreakdownSlice> get copyWith => __$BreakdownSliceCopyWithImpl<_BreakdownSlice>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BreakdownSlice&&(identical(other.category, category) || other.category == category)&&(identical(other.minor, minor) || other.minor == minor));
}


@override
int get hashCode => Object.hash(runtimeType,category,minor);

@override
String toString() {
  return 'BreakdownSlice(category: $category, minor: $minor)';
}


}

/// @nodoc
abstract mixin class _$BreakdownSliceCopyWith<$Res> implements $BreakdownSliceCopyWith<$Res> {
  factory _$BreakdownSliceCopyWith(_BreakdownSlice value, $Res Function(_BreakdownSlice) _then) = __$BreakdownSliceCopyWithImpl;
@override @useResult
$Res call({
 CategorySpending? category, int minor
});


@override $CategorySpendingCopyWith<$Res>? get category;

}
/// @nodoc
class __$BreakdownSliceCopyWithImpl<$Res>
    implements _$BreakdownSliceCopyWith<$Res> {
  __$BreakdownSliceCopyWithImpl(this._self, this._then);

  final _BreakdownSlice _self;
  final $Res Function(_BreakdownSlice) _then;

/// Create a copy of BreakdownSlice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = freezed,Object? minor = null,}) {
  return _then(_BreakdownSlice(
category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategorySpending?,minor: null == minor ? _self.minor : minor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of BreakdownSlice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategorySpendingCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategorySpendingCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

// dart format on
