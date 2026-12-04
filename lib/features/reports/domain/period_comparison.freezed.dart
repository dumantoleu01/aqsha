// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'period_comparison.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PeriodComparison {

/// Дни выбранного периода, что сравниваются.
 PeriodRange get current;/// Столько же первых дней предыдущего периода.
 PeriodRange get previous; int get currentMinor; int get previousMinor;/// Что изменилось: категории с разницей, крупные изменения сверху.
 List<CategoryChange> get changes;
/// Create a copy of PeriodComparison
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeriodComparisonCopyWith<PeriodComparison> get copyWith => _$PeriodComparisonCopyWithImpl<PeriodComparison>(this as PeriodComparison, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeriodComparison&&(identical(other.current, current) || other.current == current)&&(identical(other.previous, previous) || other.previous == previous)&&(identical(other.currentMinor, currentMinor) || other.currentMinor == currentMinor)&&(identical(other.previousMinor, previousMinor) || other.previousMinor == previousMinor)&&const DeepCollectionEquality().equals(other.changes, changes));
}


@override
int get hashCode => Object.hash(runtimeType,current,previous,currentMinor,previousMinor,const DeepCollectionEquality().hash(changes));

@override
String toString() {
  return 'PeriodComparison(current: $current, previous: $previous, currentMinor: $currentMinor, previousMinor: $previousMinor, changes: $changes)';
}


}

/// @nodoc
abstract mixin class $PeriodComparisonCopyWith<$Res>  {
  factory $PeriodComparisonCopyWith(PeriodComparison value, $Res Function(PeriodComparison) _then) = _$PeriodComparisonCopyWithImpl;
@useResult
$Res call({
 PeriodRange current, PeriodRange previous, int currentMinor, int previousMinor, List<CategoryChange> changes
});




}
/// @nodoc
class _$PeriodComparisonCopyWithImpl<$Res>
    implements $PeriodComparisonCopyWith<$Res> {
  _$PeriodComparisonCopyWithImpl(this._self, this._then);

  final PeriodComparison _self;
  final $Res Function(PeriodComparison) _then;

/// Create a copy of PeriodComparison
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = null,Object? previous = null,Object? currentMinor = null,Object? previousMinor = null,Object? changes = null,}) {
  return _then(_self.copyWith(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as PeriodRange,previous: null == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as PeriodRange,currentMinor: null == currentMinor ? _self.currentMinor : currentMinor // ignore: cast_nullable_to_non_nullable
as int,previousMinor: null == previousMinor ? _self.previousMinor : previousMinor // ignore: cast_nullable_to_non_nullable
as int,changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as List<CategoryChange>,
  ));
}

}


/// Adds pattern-matching-related methods to [PeriodComparison].
extension PeriodComparisonPatterns on PeriodComparison {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeriodComparison value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeriodComparison() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeriodComparison value)  $default,){
final _that = this;
switch (_that) {
case _PeriodComparison():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeriodComparison value)?  $default,){
final _that = this;
switch (_that) {
case _PeriodComparison() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PeriodRange current,  PeriodRange previous,  int currentMinor,  int previousMinor,  List<CategoryChange> changes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeriodComparison() when $default != null:
return $default(_that.current,_that.previous,_that.currentMinor,_that.previousMinor,_that.changes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PeriodRange current,  PeriodRange previous,  int currentMinor,  int previousMinor,  List<CategoryChange> changes)  $default,) {final _that = this;
switch (_that) {
case _PeriodComparison():
return $default(_that.current,_that.previous,_that.currentMinor,_that.previousMinor,_that.changes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PeriodRange current,  PeriodRange previous,  int currentMinor,  int previousMinor,  List<CategoryChange> changes)?  $default,) {final _that = this;
switch (_that) {
case _PeriodComparison() when $default != null:
return $default(_that.current,_that.previous,_that.currentMinor,_that.previousMinor,_that.changes);case _:
  return null;

}
}

}

/// @nodoc


class _PeriodComparison extends PeriodComparison {
  const _PeriodComparison({required this.current, required this.previous, required this.currentMinor, required this.previousMinor, required final  List<CategoryChange> changes}): _changes = changes,super._();
  

/// Дни выбранного периода, что сравниваются.
@override final  PeriodRange current;
/// Столько же первых дней предыдущего периода.
@override final  PeriodRange previous;
@override final  int currentMinor;
@override final  int previousMinor;
/// Что изменилось: категории с разницей, крупные изменения сверху.
 final  List<CategoryChange> _changes;
/// Что изменилось: категории с разницей, крупные изменения сверху.
@override List<CategoryChange> get changes {
  if (_changes is EqualUnmodifiableListView) return _changes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_changes);
}


/// Create a copy of PeriodComparison
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeriodComparisonCopyWith<_PeriodComparison> get copyWith => __$PeriodComparisonCopyWithImpl<_PeriodComparison>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeriodComparison&&(identical(other.current, current) || other.current == current)&&(identical(other.previous, previous) || other.previous == previous)&&(identical(other.currentMinor, currentMinor) || other.currentMinor == currentMinor)&&(identical(other.previousMinor, previousMinor) || other.previousMinor == previousMinor)&&const DeepCollectionEquality().equals(other._changes, _changes));
}


@override
int get hashCode => Object.hash(runtimeType,current,previous,currentMinor,previousMinor,const DeepCollectionEquality().hash(_changes));

@override
String toString() {
  return 'PeriodComparison(current: $current, previous: $previous, currentMinor: $currentMinor, previousMinor: $previousMinor, changes: $changes)';
}


}

/// @nodoc
abstract mixin class _$PeriodComparisonCopyWith<$Res> implements $PeriodComparisonCopyWith<$Res> {
  factory _$PeriodComparisonCopyWith(_PeriodComparison value, $Res Function(_PeriodComparison) _then) = __$PeriodComparisonCopyWithImpl;
@override @useResult
$Res call({
 PeriodRange current, PeriodRange previous, int currentMinor, int previousMinor, List<CategoryChange> changes
});




}
/// @nodoc
class __$PeriodComparisonCopyWithImpl<$Res>
    implements _$PeriodComparisonCopyWith<$Res> {
  __$PeriodComparisonCopyWithImpl(this._self, this._then);

  final _PeriodComparison _self;
  final $Res Function(_PeriodComparison) _then;

/// Create a copy of PeriodComparison
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = null,Object? previous = null,Object? currentMinor = null,Object? previousMinor = null,Object? changes = null,}) {
  return _then(_PeriodComparison(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as PeriodRange,previous: null == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as PeriodRange,currentMinor: null == currentMinor ? _self.currentMinor : currentMinor // ignore: cast_nullable_to_non_nullable
as int,previousMinor: null == previousMinor ? _self.previousMinor : previousMinor // ignore: cast_nullable_to_non_nullable
as int,changes: null == changes ? _self._changes : changes // ignore: cast_nullable_to_non_nullable
as List<CategoryChange>,
  ));
}


}

/// @nodoc
mixin _$CategoryChange {

 int? get categoryId; String? get nameKk; String? get nameRu; int? get iconCodePoint; int? get colorValue; int get currentMinor; int get previousMinor;
/// Create a copy of CategoryChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryChangeCopyWith<CategoryChange> get copyWith => _$CategoryChangeCopyWithImpl<CategoryChange>(this as CategoryChange, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryChange&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.nameKk, nameKk) || other.nameKk == nameKk)&&(identical(other.nameRu, nameRu) || other.nameRu == nameRu)&&(identical(other.iconCodePoint, iconCodePoint) || other.iconCodePoint == iconCodePoint)&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.currentMinor, currentMinor) || other.currentMinor == currentMinor)&&(identical(other.previousMinor, previousMinor) || other.previousMinor == previousMinor));
}


@override
int get hashCode => Object.hash(runtimeType,categoryId,nameKk,nameRu,iconCodePoint,colorValue,currentMinor,previousMinor);

@override
String toString() {
  return 'CategoryChange(categoryId: $categoryId, nameKk: $nameKk, nameRu: $nameRu, iconCodePoint: $iconCodePoint, colorValue: $colorValue, currentMinor: $currentMinor, previousMinor: $previousMinor)';
}


}

/// @nodoc
abstract mixin class $CategoryChangeCopyWith<$Res>  {
  factory $CategoryChangeCopyWith(CategoryChange value, $Res Function(CategoryChange) _then) = _$CategoryChangeCopyWithImpl;
@useResult
$Res call({
 int? categoryId, String? nameKk, String? nameRu, int? iconCodePoint, int? colorValue, int currentMinor, int previousMinor
});




}
/// @nodoc
class _$CategoryChangeCopyWithImpl<$Res>
    implements $CategoryChangeCopyWith<$Res> {
  _$CategoryChangeCopyWithImpl(this._self, this._then);

  final CategoryChange _self;
  final $Res Function(CategoryChange) _then;

/// Create a copy of CategoryChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = freezed,Object? nameKk = freezed,Object? nameRu = freezed,Object? iconCodePoint = freezed,Object? colorValue = freezed,Object? currentMinor = null,Object? previousMinor = null,}) {
  return _then(_self.copyWith(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,nameKk: freezed == nameKk ? _self.nameKk : nameKk // ignore: cast_nullable_to_non_nullable
as String?,nameRu: freezed == nameRu ? _self.nameRu : nameRu // ignore: cast_nullable_to_non_nullable
as String?,iconCodePoint: freezed == iconCodePoint ? _self.iconCodePoint : iconCodePoint // ignore: cast_nullable_to_non_nullable
as int?,colorValue: freezed == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int?,currentMinor: null == currentMinor ? _self.currentMinor : currentMinor // ignore: cast_nullable_to_non_nullable
as int,previousMinor: null == previousMinor ? _self.previousMinor : previousMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryChange].
extension CategoryChangePatterns on CategoryChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryChange value)  $default,){
final _that = this;
switch (_that) {
case _CategoryChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryChange value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? categoryId,  String? nameKk,  String? nameRu,  int? iconCodePoint,  int? colorValue,  int currentMinor,  int previousMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryChange() when $default != null:
return $default(_that.categoryId,_that.nameKk,_that.nameRu,_that.iconCodePoint,_that.colorValue,_that.currentMinor,_that.previousMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? categoryId,  String? nameKk,  String? nameRu,  int? iconCodePoint,  int? colorValue,  int currentMinor,  int previousMinor)  $default,) {final _that = this;
switch (_that) {
case _CategoryChange():
return $default(_that.categoryId,_that.nameKk,_that.nameRu,_that.iconCodePoint,_that.colorValue,_that.currentMinor,_that.previousMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? categoryId,  String? nameKk,  String? nameRu,  int? iconCodePoint,  int? colorValue,  int currentMinor,  int previousMinor)?  $default,) {final _that = this;
switch (_that) {
case _CategoryChange() when $default != null:
return $default(_that.categoryId,_that.nameKk,_that.nameRu,_that.iconCodePoint,_that.colorValue,_that.currentMinor,_that.previousMinor);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryChange extends CategoryChange {
  const _CategoryChange({this.categoryId, this.nameKk, this.nameRu, this.iconCodePoint, this.colorValue, this.currentMinor = 0, this.previousMinor = 0}): super._();
  

@override final  int? categoryId;
@override final  String? nameKk;
@override final  String? nameRu;
@override final  int? iconCodePoint;
@override final  int? colorValue;
@override@JsonKey() final  int currentMinor;
@override@JsonKey() final  int previousMinor;

/// Create a copy of CategoryChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryChangeCopyWith<_CategoryChange> get copyWith => __$CategoryChangeCopyWithImpl<_CategoryChange>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryChange&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.nameKk, nameKk) || other.nameKk == nameKk)&&(identical(other.nameRu, nameRu) || other.nameRu == nameRu)&&(identical(other.iconCodePoint, iconCodePoint) || other.iconCodePoint == iconCodePoint)&&(identical(other.colorValue, colorValue) || other.colorValue == colorValue)&&(identical(other.currentMinor, currentMinor) || other.currentMinor == currentMinor)&&(identical(other.previousMinor, previousMinor) || other.previousMinor == previousMinor));
}


@override
int get hashCode => Object.hash(runtimeType,categoryId,nameKk,nameRu,iconCodePoint,colorValue,currentMinor,previousMinor);

@override
String toString() {
  return 'CategoryChange(categoryId: $categoryId, nameKk: $nameKk, nameRu: $nameRu, iconCodePoint: $iconCodePoint, colorValue: $colorValue, currentMinor: $currentMinor, previousMinor: $previousMinor)';
}


}

/// @nodoc
abstract mixin class _$CategoryChangeCopyWith<$Res> implements $CategoryChangeCopyWith<$Res> {
  factory _$CategoryChangeCopyWith(_CategoryChange value, $Res Function(_CategoryChange) _then) = __$CategoryChangeCopyWithImpl;
@override @useResult
$Res call({
 int? categoryId, String? nameKk, String? nameRu, int? iconCodePoint, int? colorValue, int currentMinor, int previousMinor
});




}
/// @nodoc
class __$CategoryChangeCopyWithImpl<$Res>
    implements _$CategoryChangeCopyWith<$Res> {
  __$CategoryChangeCopyWithImpl(this._self, this._then);

  final _CategoryChange _self;
  final $Res Function(_CategoryChange) _then;

/// Create a copy of CategoryChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = freezed,Object? nameKk = freezed,Object? nameRu = freezed,Object? iconCodePoint = freezed,Object? colorValue = freezed,Object? currentMinor = null,Object? previousMinor = null,}) {
  return _then(_CategoryChange(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,nameKk: freezed == nameKk ? _self.nameKk : nameKk // ignore: cast_nullable_to_non_nullable
as String?,nameRu: freezed == nameRu ? _self.nameRu : nameRu // ignore: cast_nullable_to_non_nullable
as String?,iconCodePoint: freezed == iconCodePoint ? _self.iconCodePoint : iconCodePoint // ignore: cast_nullable_to_non_nullable
as int?,colorValue: freezed == colorValue ? _self.colorValue : colorValue // ignore: cast_nullable_to_non_nullable
as int?,currentMinor: null == currentMinor ? _self.currentMinor : currentMinor // ignore: cast_nullable_to_non_nullable
as int,previousMinor: null == previousMinor ? _self.previousMinor : previousMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
