// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'merchant_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MerchantRule {

 int get id; String get key; int get categoryId; int get hits; DateTime get updatedAt;
/// Create a copy of MerchantRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MerchantRuleCopyWith<MerchantRule> get copyWith => _$MerchantRuleCopyWithImpl<MerchantRule>(this as MerchantRule, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MerchantRule&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.hits, hits) || other.hits == hits)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,key,categoryId,hits,updatedAt);

@override
String toString() {
  return 'MerchantRule(id: $id, key: $key, categoryId: $categoryId, hits: $hits, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $MerchantRuleCopyWith<$Res>  {
  factory $MerchantRuleCopyWith(MerchantRule value, $Res Function(MerchantRule) _then) = _$MerchantRuleCopyWithImpl;
@useResult
$Res call({
 int id, String key, int categoryId, int hits, DateTime updatedAt
});




}
/// @nodoc
class _$MerchantRuleCopyWithImpl<$Res>
    implements $MerchantRuleCopyWith<$Res> {
  _$MerchantRuleCopyWithImpl(this._self, this._then);

  final MerchantRule _self;
  final $Res Function(MerchantRule) _then;

/// Create a copy of MerchantRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? key = null,Object? categoryId = null,Object? hits = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,hits: null == hits ? _self.hits : hits // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MerchantRule].
extension MerchantRulePatterns on MerchantRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MerchantRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MerchantRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MerchantRule value)  $default,){
final _that = this;
switch (_that) {
case _MerchantRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MerchantRule value)?  $default,){
final _that = this;
switch (_that) {
case _MerchantRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String key,  int categoryId,  int hits,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MerchantRule() when $default != null:
return $default(_that.id,_that.key,_that.categoryId,_that.hits,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String key,  int categoryId,  int hits,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MerchantRule():
return $default(_that.id,_that.key,_that.categoryId,_that.hits,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String key,  int categoryId,  int hits,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MerchantRule() when $default != null:
return $default(_that.id,_that.key,_that.categoryId,_that.hits,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _MerchantRule implements MerchantRule {
  const _MerchantRule({required this.id, required this.key, required this.categoryId, this.hits = 0, required this.updatedAt});
  

@override final  int id;
@override final  String key;
@override final  int categoryId;
@override@JsonKey() final  int hits;
@override final  DateTime updatedAt;

/// Create a copy of MerchantRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MerchantRuleCopyWith<_MerchantRule> get copyWith => __$MerchantRuleCopyWithImpl<_MerchantRule>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MerchantRule&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.hits, hits) || other.hits == hits)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,key,categoryId,hits,updatedAt);

@override
String toString() {
  return 'MerchantRule(id: $id, key: $key, categoryId: $categoryId, hits: $hits, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MerchantRuleCopyWith<$Res> implements $MerchantRuleCopyWith<$Res> {
  factory _$MerchantRuleCopyWith(_MerchantRule value, $Res Function(_MerchantRule) _then) = __$MerchantRuleCopyWithImpl;
@override @useResult
$Res call({
 int id, String key, int categoryId, int hits, DateTime updatedAt
});




}
/// @nodoc
class __$MerchantRuleCopyWithImpl<$Res>
    implements _$MerchantRuleCopyWith<$Res> {
  __$MerchantRuleCopyWithImpl(this._self, this._then);

  final _MerchantRule _self;
  final $Res Function(_MerchantRule) _then;

/// Create a copy of MerchantRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? key = null,Object? categoryId = null,Object? hits = null,Object? updatedAt = null,}) {
  return _then(_MerchantRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,hits: null == hits ? _self.hits : hits // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
