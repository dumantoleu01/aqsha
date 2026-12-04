// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryFormState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryFormState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CategoryFormState()';
}


}

/// @nodoc
class $CategoryFormStateCopyWith<$Res>  {
$CategoryFormStateCopyWith(CategoryFormState _, $Res Function(CategoryFormState) __);
}


/// Adds pattern-matching-related methods to [CategoryFormState].
extension CategoryFormStatePatterns on CategoryFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CategoryFormLoading value)?  loading,TResult Function( CategoryFormNotFound value)?  notFound,TResult Function( CategoryFormReady value)?  ready,TResult Function( CategoryFormDone value)?  done,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CategoryFormLoading() when loading != null:
return loading(_that);case CategoryFormNotFound() when notFound != null:
return notFound(_that);case CategoryFormReady() when ready != null:
return ready(_that);case CategoryFormDone() when done != null:
return done(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CategoryFormLoading value)  loading,required TResult Function( CategoryFormNotFound value)  notFound,required TResult Function( CategoryFormReady value)  ready,required TResult Function( CategoryFormDone value)  done,}){
final _that = this;
switch (_that) {
case CategoryFormLoading():
return loading(_that);case CategoryFormNotFound():
return notFound(_that);case CategoryFormReady():
return ready(_that);case CategoryFormDone():
return done(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CategoryFormLoading value)?  loading,TResult? Function( CategoryFormNotFound value)?  notFound,TResult? Function( CategoryFormReady value)?  ready,TResult? Function( CategoryFormDone value)?  done,}){
final _that = this;
switch (_that) {
case CategoryFormLoading() when loading != null:
return loading(_that);case CategoryFormNotFound() when notFound != null:
return notFound(_that);case CategoryFormReady() when ready != null:
return ready(_that);case CategoryFormDone() when done != null:
return done(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  notFound,TResult Function( Category? original,  EntryType type,  int? iconCodePoint,  int? colorValue,  bool nameMissing,  bool saving)?  ready,TResult Function()?  done,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CategoryFormLoading() when loading != null:
return loading();case CategoryFormNotFound() when notFound != null:
return notFound();case CategoryFormReady() when ready != null:
return ready(_that.original,_that.type,_that.iconCodePoint,_that.colorValue,_that.nameMissing,_that.saving);case CategoryFormDone() when done != null:
return done();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  notFound,required TResult Function( Category? original,  EntryType type,  int? iconCodePoint,  int? colorValue,  bool nameMissing,  bool saving)  ready,required TResult Function()  done,}) {final _that = this;
switch (_that) {
case CategoryFormLoading():
return loading();case CategoryFormNotFound():
return notFound();case CategoryFormReady():
return ready(_that.original,_that.type,_that.iconCodePoint,_that.colorValue,_that.nameMissing,_that.saving);case CategoryFormDone():
return done();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  notFound,TResult? Function( Category? original,  EntryType type,  int? iconCodePoint,  int? colorValue,  bool nameMissing,  bool saving)?  ready,TResult? Function()?  done,}) {final _that = this;
switch (_that) {
case CategoryFormLoading() when loading != null:
return loading();case CategoryFormNotFound() when notFound != null:
return notFound();case CategoryFormReady() when ready != null:
return ready(_that.original,_that.type,_that.iconCodePoint,_that.colorValue,_that.nameMissing,_that.saving);case CategoryFormDone() when done != null:
return done();case _:
  return null;

}
}

}

/// @nodoc


class CategoryFormLoading implements CategoryFormState {
  const CategoryFormLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryFormLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CategoryFormState.loading()';
}


}




/// @nodoc


class CategoryFormNotFound implements CategoryFormState {
  const CategoryFormNotFound();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryFormNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CategoryFormState.notFound()';
}


}




/// @nodoc


class CategoryFormReady implements CategoryFormState {
  const CategoryFormReady({this.original, required this.type, this.iconCodePoint, this.colorValue, this.nameMissing = false, this.saving = false});
  

/// Категория на правке; `null` — новая.
 final  Category? original;
/// Тип; у сохранённой категории не меняется.
 final  EntryType type;
 final  int? iconCodePoint;
 final  int? colorValue;
@JsonKey() final  bool nameMissing;
@JsonKey() final  bool saving;

/// Create a copy of CategoryFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryFormReadyCopyWith<CategoryFormReady> get copyWith => _$CategoryFormReadyCopyWithImpl<CategoryFormReady>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryFormReady&&(identical(other.original, original) || other.original == original)&&(identical(other.type, type) || other.type == type)&&(identical(other.iconCodePoint, iconCodePoint) || other.iconCodePoint == iconCodePoint)&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.nameMissing, nameMissing) || other.nameMissing == nameMissing)&&(identical(other.saving, saving) || other.saving == saving));
}


@override
int get hashCode => Object.hash(runtimeType,original,type,iconCodePoint,colorValue,nameMissing,saving);

@override
String toString() {
  return 'CategoryFormState.ready(original: $original, type: $type, iconCodePoint: $iconCodePoint, colorValue: $colorValue, nameMissing: $nameMissing, saving: $saving)';
}


}

/// @nodoc
abstract mixin class $CategoryFormReadyCopyWith<$Res> implements $CategoryFormStateCopyWith<$Res> {
  factory $CategoryFormReadyCopyWith(CategoryFormReady value, $Res Function(CategoryFormReady) _then) = _$CategoryFormReadyCopyWithImpl;
@useResult
$Res call({
 Category? original, EntryType type, int? iconCodePoint, int? colorValue, bool nameMissing, bool saving
});


$CategoryCopyWith<$Res>? get original;

}
/// @nodoc
class _$CategoryFormReadyCopyWithImpl<$Res>
    implements $CategoryFormReadyCopyWith<$Res> {
  _$CategoryFormReadyCopyWithImpl(this._self, this._then);

  final CategoryFormReady _self;
  final $Res Function(CategoryFormReady) _then;

/// Create a copy of CategoryFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? original = freezed,Object? type = null,Object? iconCodePoint = freezed,Object? colorValue = freezed,Object? nameMissing = null,Object? saving = null,}) {
  return _then(CategoryFormReady(
original: freezed == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as Category?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EntryType,iconCodePoint: freezed == iconCodePoint ? _self.iconCodePoint : iconCodePoint // ignore: cast_nullable_to_non_nullable
as int?,colorValue: freezed == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int?,nameMissing: null == nameMissing ? _self.nameMissing : nameMissing // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CategoryFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryCopyWith<$Res>? get original {
    if (_self.original == null) {
    return null;
  }

  return $CategoryCopyWith<$Res>(_self.original!, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}

/// @nodoc


class CategoryFormDone implements CategoryFormState {
  const CategoryFormDone();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryFormDone);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CategoryFormState.done()';
}


}




// dart format on
