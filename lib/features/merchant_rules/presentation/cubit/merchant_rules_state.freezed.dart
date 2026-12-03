// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'merchant_rules_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MerchantRulesState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MerchantRulesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MerchantRulesState()';
}


}

/// @nodoc
class $MerchantRulesStateCopyWith<$Res>  {
$MerchantRulesStateCopyWith(MerchantRulesState _, $Res Function(MerchantRulesState) __);
}


/// Adds pattern-matching-related methods to [MerchantRulesState].
extension MerchantRulesStatePatterns on MerchantRulesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MerchantRulesLoading value)?  loading,TResult Function( MerchantRulesLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MerchantRulesLoading() when loading != null:
return loading(_that);case MerchantRulesLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MerchantRulesLoading value)  loading,required TResult Function( MerchantRulesLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case MerchantRulesLoading():
return loading(_that);case MerchantRulesLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MerchantRulesLoading value)?  loading,TResult? Function( MerchantRulesLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case MerchantRulesLoading() when loading != null:
return loading(_that);case MerchantRulesLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<MerchantRule> rules,  Map<int, Category> categories,  String query,  Set<int> fresh)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MerchantRulesLoading() when loading != null:
return loading();case MerchantRulesLoaded() when loaded != null:
return loaded(_that.rules,_that.categories,_that.query,_that.fresh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<MerchantRule> rules,  Map<int, Category> categories,  String query,  Set<int> fresh)  loaded,}) {final _that = this;
switch (_that) {
case MerchantRulesLoading():
return loading();case MerchantRulesLoaded():
return loaded(_that.rules,_that.categories,_that.query,_that.fresh);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<MerchantRule> rules,  Map<int, Category> categories,  String query,  Set<int> fresh)?  loaded,}) {final _that = this;
switch (_that) {
case MerchantRulesLoading() when loading != null:
return loading();case MerchantRulesLoaded() when loaded != null:
return loaded(_that.rules,_that.categories,_that.query,_that.fresh);case _:
  return null;

}
}

}

/// @nodoc


class MerchantRulesLoading implements MerchantRulesState {
  const MerchantRulesLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MerchantRulesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MerchantRulesState.loading()';
}


}




/// @nodoc


class MerchantRulesLoaded implements MerchantRulesState {
  const MerchantRulesLoaded({required final  List<MerchantRule> rules, required final  Map<int, Category> categories, this.query = '', final  Set<int> fresh = const <int>{}}): _rules = rules,_categories = categories,_fresh = fresh;
  

/// Правила под текущий поиск, свежие сверху.
 final  List<MerchantRule> _rules;
/// Правила под текущий поиск, свежие сверху.
 List<MerchantRule> get rules {
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rules);
}

/// Активные категории по id.
 final  Map<int, Category> _categories;
/// Активные категории по id.
 Map<int, Category> get categories {
  if (_categories is EqualUnmodifiableMapView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_categories);
}

@JsonKey() final  String query;
/// Правила, появившиеся, пока экран открыт, — с подсветкой.
 final  Set<int> _fresh;
/// Правила, появившиеся, пока экран открыт, — с подсветкой.
@JsonKey() Set<int> get fresh {
  if (_fresh is EqualUnmodifiableSetView) return _fresh;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_fresh);
}


/// Create a copy of MerchantRulesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MerchantRulesLoadedCopyWith<MerchantRulesLoaded> get copyWith => _$MerchantRulesLoadedCopyWithImpl<MerchantRulesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MerchantRulesLoaded&&const DeepCollectionEquality().equals(other._rules, _rules)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other._fresh, _fresh));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rules),const DeepCollectionEquality().hash(_categories),query,const DeepCollectionEquality().hash(_fresh));

@override
String toString() {
  return 'MerchantRulesState.loaded(rules: $rules, categories: $categories, query: $query, fresh: $fresh)';
}


}

/// @nodoc
abstract mixin class $MerchantRulesLoadedCopyWith<$Res> implements $MerchantRulesStateCopyWith<$Res> {
  factory $MerchantRulesLoadedCopyWith(MerchantRulesLoaded value, $Res Function(MerchantRulesLoaded) _then) = _$MerchantRulesLoadedCopyWithImpl;
@useResult
$Res call({
 List<MerchantRule> rules, Map<int, Category> categories, String query, Set<int> fresh
});




}
/// @nodoc
class _$MerchantRulesLoadedCopyWithImpl<$Res>
    implements $MerchantRulesLoadedCopyWith<$Res> {
  _$MerchantRulesLoadedCopyWithImpl(this._self, this._then);

  final MerchantRulesLoaded _self;
  final $Res Function(MerchantRulesLoaded) _then;

/// Create a copy of MerchantRulesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rules = null,Object? categories = null,Object? query = null,Object? fresh = null,}) {
  return _then(MerchantRulesLoaded(
rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<MerchantRule>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as Map<int, Category>,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,fresh: null == fresh ? _self._fresh : fresh // ignore: cast_nullable_to_non_nullable
as Set<int>,
  ));
}


}

// dart format on
