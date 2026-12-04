// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_fill.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryFill {

 CategorySpending get category;/// Месячный лимит бюджетов категории; `null` — бюджета нет.
 int? get limitMinor; int get totalExpenseMinor;
/// Create a copy of CategoryFill
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryFillCopyWith<CategoryFill> get copyWith => _$CategoryFillCopyWithImpl<CategoryFill>(this as CategoryFill, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryFill&&(identical(other.category, category) || other.category == category)&&(identical(other.limitMinor, limitMinor) || other.limitMinor == limitMinor)&&(identical(other.totalExpenseMinor, totalExpenseMinor) || other.totalExpenseMinor == totalExpenseMinor));
}


@override
int get hashCode => Object.hash(runtimeType,category,limitMinor,totalExpenseMinor);

@override
String toString() {
  return 'CategoryFill(category: $category, limitMinor: $limitMinor, totalExpenseMinor: $totalExpenseMinor)';
}


}

/// @nodoc
abstract mixin class $CategoryFillCopyWith<$Res>  {
  factory $CategoryFillCopyWith(CategoryFill value, $Res Function(CategoryFill) _then) = _$CategoryFillCopyWithImpl;
@useResult
$Res call({
 CategorySpending category, int? limitMinor, int totalExpenseMinor
});


$CategorySpendingCopyWith<$Res> get category;

}
/// @nodoc
class _$CategoryFillCopyWithImpl<$Res>
    implements $CategoryFillCopyWith<$Res> {
  _$CategoryFillCopyWithImpl(this._self, this._then);

  final CategoryFill _self;
  final $Res Function(CategoryFill) _then;

/// Create a copy of CategoryFill
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? limitMinor = freezed,Object? totalExpenseMinor = null,}) {
  return _then(_self.copyWith(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategorySpending,limitMinor: freezed == limitMinor ? _self.limitMinor : limitMinor // ignore: cast_nullable_to_non_nullable
as int?,totalExpenseMinor: null == totalExpenseMinor ? _self.totalExpenseMinor : totalExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of CategoryFill
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategorySpendingCopyWith<$Res> get category {
  
  return $CategorySpendingCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [CategoryFill].
extension CategoryFillPatterns on CategoryFill {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryFill value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryFill() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryFill value)  $default,){
final _that = this;
switch (_that) {
case _CategoryFill():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryFill value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryFill() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CategorySpending category,  int? limitMinor,  int totalExpenseMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryFill() when $default != null:
return $default(_that.category,_that.limitMinor,_that.totalExpenseMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CategorySpending category,  int? limitMinor,  int totalExpenseMinor)  $default,) {final _that = this;
switch (_that) {
case _CategoryFill():
return $default(_that.category,_that.limitMinor,_that.totalExpenseMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CategorySpending category,  int? limitMinor,  int totalExpenseMinor)?  $default,) {final _that = this;
switch (_that) {
case _CategoryFill() when $default != null:
return $default(_that.category,_that.limitMinor,_that.totalExpenseMinor);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryFill extends CategoryFill {
  const _CategoryFill({required this.category, this.limitMinor, required this.totalExpenseMinor}): super._();
  

@override final  CategorySpending category;
/// Месячный лимит бюджетов категории; `null` — бюджета нет.
@override final  int? limitMinor;
@override final  int totalExpenseMinor;

/// Create a copy of CategoryFill
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryFillCopyWith<_CategoryFill> get copyWith => __$CategoryFillCopyWithImpl<_CategoryFill>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryFill&&(identical(other.category, category) || other.category == category)&&(identical(other.limitMinor, limitMinor) || other.limitMinor == limitMinor)&&(identical(other.totalExpenseMinor, totalExpenseMinor) || other.totalExpenseMinor == totalExpenseMinor));
}


@override
int get hashCode => Object.hash(runtimeType,category,limitMinor,totalExpenseMinor);

@override
String toString() {
  return 'CategoryFill(category: $category, limitMinor: $limitMinor, totalExpenseMinor: $totalExpenseMinor)';
}


}

/// @nodoc
abstract mixin class _$CategoryFillCopyWith<$Res> implements $CategoryFillCopyWith<$Res> {
  factory _$CategoryFillCopyWith(_CategoryFill value, $Res Function(_CategoryFill) _then) = __$CategoryFillCopyWithImpl;
@override @useResult
$Res call({
 CategorySpending category, int? limitMinor, int totalExpenseMinor
});


@override $CategorySpendingCopyWith<$Res> get category;

}
/// @nodoc
class __$CategoryFillCopyWithImpl<$Res>
    implements _$CategoryFillCopyWith<$Res> {
  __$CategoryFillCopyWithImpl(this._self, this._then);

  final _CategoryFill _self;
  final $Res Function(_CategoryFill) _then;

/// Create a copy of CategoryFill
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? limitMinor = freezed,Object? totalExpenseMinor = null,}) {
  return _then(_CategoryFill(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategorySpending,limitMinor: freezed == limitMinor ? _self.limitMinor : limitMinor // ignore: cast_nullable_to_non_nullable
as int?,totalExpenseMinor: null == totalExpenseMinor ? _self.totalExpenseMinor : totalExpenseMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of CategoryFill
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategorySpendingCopyWith<$Res> get category {
  
  return $CategorySpendingCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

// dart format on
