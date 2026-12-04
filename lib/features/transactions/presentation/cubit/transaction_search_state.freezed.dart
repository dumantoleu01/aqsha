// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionSearchState {

 TransactionFilter get filter;/// Активные счета и категории — варианты фильтров.
 List<Account> get accounts; List<Category> get categories;/// Найденное (свежие сверху); `null` — искать нечего.
 List<TransactionListItem>? get results;
/// Create a copy of TransactionSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionSearchStateCopyWith<TransactionSearchState> get copyWith => _$TransactionSearchStateCopyWithImpl<TransactionSearchState>(this as TransactionSearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionSearchState&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other.accounts, accounts)&&const DeepCollectionEquality().equals(other.categories, categories)&&const DeepCollectionEquality().equals(other.results, results));
}


@override
int get hashCode => Object.hash(runtimeType,filter,const DeepCollectionEquality().hash(accounts),const DeepCollectionEquality().hash(categories),const DeepCollectionEquality().hash(results));

@override
String toString() {
  return 'TransactionSearchState(filter: $filter, accounts: $accounts, categories: $categories, results: $results)';
}


}

/// @nodoc
abstract mixin class $TransactionSearchStateCopyWith<$Res>  {
  factory $TransactionSearchStateCopyWith(TransactionSearchState value, $Res Function(TransactionSearchState) _then) = _$TransactionSearchStateCopyWithImpl;
@useResult
$Res call({
 TransactionFilter filter, List<Account> accounts, List<Category> categories, List<TransactionListItem>? results
});


$TransactionFilterCopyWith<$Res> get filter;

}
/// @nodoc
class _$TransactionSearchStateCopyWithImpl<$Res>
    implements $TransactionSearchStateCopyWith<$Res> {
  _$TransactionSearchStateCopyWithImpl(this._self, this._then);

  final TransactionSearchState _self;
  final $Res Function(TransactionSearchState) _then;

/// Create a copy of TransactionSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = null,Object? accounts = null,Object? categories = null,Object? results = freezed,}) {
  return _then(_self.copyWith(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,results: freezed == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<TransactionListItem>?,
  ));
}
/// Create a copy of TransactionSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionFilterCopyWith<$Res> get filter {
  
  return $TransactionFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}


/// Adds pattern-matching-related methods to [TransactionSearchState].
extension TransactionSearchStatePatterns on TransactionSearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionSearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionSearchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionSearchState value)  $default,){
final _that = this;
switch (_that) {
case _TransactionSearchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionSearchState value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionSearchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionFilter filter,  List<Account> accounts,  List<Category> categories,  List<TransactionListItem>? results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionSearchState() when $default != null:
return $default(_that.filter,_that.accounts,_that.categories,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionFilter filter,  List<Account> accounts,  List<Category> categories,  List<TransactionListItem>? results)  $default,) {final _that = this;
switch (_that) {
case _TransactionSearchState():
return $default(_that.filter,_that.accounts,_that.categories,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionFilter filter,  List<Account> accounts,  List<Category> categories,  List<TransactionListItem>? results)?  $default,) {final _that = this;
switch (_that) {
case _TransactionSearchState() when $default != null:
return $default(_that.filter,_that.accounts,_that.categories,_that.results);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionSearchState extends TransactionSearchState {
  const _TransactionSearchState({this.filter = const TransactionFilter(), final  List<Account> accounts = const <Account>[], final  List<Category> categories = const <Category>[], final  List<TransactionListItem>? results}): _accounts = accounts,_categories = categories,_results = results,super._();
  

@override@JsonKey() final  TransactionFilter filter;
/// Активные счета и категории — варианты фильтров.
 final  List<Account> _accounts;
/// Активные счета и категории — варианты фильтров.
@override@JsonKey() List<Account> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

 final  List<Category> _categories;
@override@JsonKey() List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

/// Найденное (свежие сверху); `null` — искать нечего.
 final  List<TransactionListItem>? _results;
/// Найденное (свежие сверху); `null` — искать нечего.
@override List<TransactionListItem>? get results {
  final value = _results;
  if (value == null) return null;
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TransactionSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionSearchStateCopyWith<_TransactionSearchState> get copyWith => __$TransactionSearchStateCopyWithImpl<_TransactionSearchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionSearchState&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other._accounts, _accounts)&&const DeepCollectionEquality().equals(other._categories, _categories)&&const DeepCollectionEquality().equals(other._results, _results));
}


@override
int get hashCode => Object.hash(runtimeType,filter,const DeepCollectionEquality().hash(_accounts),const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'TransactionSearchState(filter: $filter, accounts: $accounts, categories: $categories, results: $results)';
}


}

/// @nodoc
abstract mixin class _$TransactionSearchStateCopyWith<$Res> implements $TransactionSearchStateCopyWith<$Res> {
  factory _$TransactionSearchStateCopyWith(_TransactionSearchState value, $Res Function(_TransactionSearchState) _then) = __$TransactionSearchStateCopyWithImpl;
@override @useResult
$Res call({
 TransactionFilter filter, List<Account> accounts, List<Category> categories, List<TransactionListItem>? results
});


@override $TransactionFilterCopyWith<$Res> get filter;

}
/// @nodoc
class __$TransactionSearchStateCopyWithImpl<$Res>
    implements _$TransactionSearchStateCopyWith<$Res> {
  __$TransactionSearchStateCopyWithImpl(this._self, this._then);

  final _TransactionSearchState _self;
  final $Res Function(_TransactionSearchState) _then;

/// Create a copy of TransactionSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,Object? accounts = null,Object? categories = null,Object? results = freezed,}) {
  return _then(_TransactionSearchState(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as TransactionFilter,accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,results: freezed == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<TransactionListItem>?,
  ));
}

/// Create a copy of TransactionSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionFilterCopyWith<$Res> get filter {
  
  return $TransactionFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

// dart format on
