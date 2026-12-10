// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transactions_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionsState {

 CalendarMonth get month; List<Account> get accounts;
/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionsStateCopyWith<TransactionsState> get copyWith => _$TransactionsStateCopyWithImpl<TransactionsState>(this as TransactionsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionsState&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other.accounts, accounts));
}


@override
int get hashCode => Object.hash(runtimeType,month,const DeepCollectionEquality().hash(accounts));

@override
String toString() {
  return 'TransactionsState(month: $month, accounts: $accounts)';
}


}

/// @nodoc
abstract mixin class $TransactionsStateCopyWith<$Res>  {
  factory $TransactionsStateCopyWith(TransactionsState value, $Res Function(TransactionsState) _then) = _$TransactionsStateCopyWithImpl;
@useResult
$Res call({
 CalendarMonth month, List<Account> accounts
});




}
/// @nodoc
class _$TransactionsStateCopyWithImpl<$Res>
    implements $TransactionsStateCopyWith<$Res> {
  _$TransactionsStateCopyWithImpl(this._self, this._then);

  final TransactionsState _self;
  final $Res Function(TransactionsState) _then;

/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? accounts = null,}) {
  return _then(_self.copyWith(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonth,accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionsState].
extension TransactionsStatePatterns on TransactionsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransactionsLoading value)?  loading,TResult Function( TransactionsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionsLoading() when loading != null:
return loading(_that);case TransactionsLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransactionsLoading value)  loading,required TResult Function( TransactionsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case TransactionsLoading():
return loading(_that);case TransactionsLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransactionsLoading value)?  loading,TResult? Function( TransactionsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case TransactionsLoading() when loading != null:
return loading(_that);case TransactionsLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CalendarMonth month,  List<Account> accounts)?  loading,TResult Function( List<TransactionListItem> items,  CalendarMonth month,  Set<int> selected,  List<Account> accounts)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionsLoading() when loading != null:
return loading(_that.month,_that.accounts);case TransactionsLoaded() when loaded != null:
return loaded(_that.items,_that.month,_that.selected,_that.accounts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CalendarMonth month,  List<Account> accounts)  loading,required TResult Function( List<TransactionListItem> items,  CalendarMonth month,  Set<int> selected,  List<Account> accounts)  loaded,}) {final _that = this;
switch (_that) {
case TransactionsLoading():
return loading(_that.month,_that.accounts);case TransactionsLoaded():
return loaded(_that.items,_that.month,_that.selected,_that.accounts);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CalendarMonth month,  List<Account> accounts)?  loading,TResult? Function( List<TransactionListItem> items,  CalendarMonth month,  Set<int> selected,  List<Account> accounts)?  loaded,}) {final _that = this;
switch (_that) {
case TransactionsLoading() when loading != null:
return loading(_that.month,_that.accounts);case TransactionsLoaded() when loaded != null:
return loaded(_that.items,_that.month,_that.selected,_that.accounts);case _:
  return null;

}
}

}

/// @nodoc


class TransactionsLoading implements TransactionsState {
  const TransactionsLoading(this.month, {final  List<Account> accounts = const <Account>[]}): _accounts = accounts;
  

@override final  CalendarMonth month;
 final  List<Account> _accounts;
@override@JsonKey() List<Account> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}


/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionsLoadingCopyWith<TransactionsLoading> get copyWith => _$TransactionsLoadingCopyWithImpl<TransactionsLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionsLoading&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other._accounts, _accounts));
}


@override
int get hashCode => Object.hash(runtimeType,month,const DeepCollectionEquality().hash(_accounts));

@override
String toString() {
  return 'TransactionsState.loading(month: $month, accounts: $accounts)';
}


}

/// @nodoc
abstract mixin class $TransactionsLoadingCopyWith<$Res> implements $TransactionsStateCopyWith<$Res> {
  factory $TransactionsLoadingCopyWith(TransactionsLoading value, $Res Function(TransactionsLoading) _then) = _$TransactionsLoadingCopyWithImpl;
@override @useResult
$Res call({
 CalendarMonth month, List<Account> accounts
});




}
/// @nodoc
class _$TransactionsLoadingCopyWithImpl<$Res>
    implements $TransactionsLoadingCopyWith<$Res> {
  _$TransactionsLoadingCopyWithImpl(this._self, this._then);

  final TransactionsLoading _self;
  final $Res Function(TransactionsLoading) _then;

/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? accounts = null,}) {
  return _then(TransactionsLoading(
null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonth,accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,
  ));
}


}

/// @nodoc


class TransactionsLoaded implements TransactionsState {
  const TransactionsLoaded(final  List<TransactionListItem> items, {required this.month, final  Set<int> selected = const <int>{}, final  List<Account> accounts = const <Account>[]}): _items = items,_selected = selected,_accounts = accounts;
  

 final  List<TransactionListItem> _items;
 List<TransactionListItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  CalendarMonth month;
 final  Set<int> _selected;
@JsonKey() Set<int> get selected {
  if (_selected is EqualUnmodifiableSetView) return _selected;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selected);
}

 final  List<Account> _accounts;
@override@JsonKey() List<Account> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}


/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionsLoadedCopyWith<TransactionsLoaded> get copyWith => _$TransactionsLoadedCopyWithImpl<TransactionsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionsLoaded&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other._selected, _selected)&&const DeepCollectionEquality().equals(other._accounts, _accounts));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),month,const DeepCollectionEquality().hash(_selected),const DeepCollectionEquality().hash(_accounts));

@override
String toString() {
  return 'TransactionsState.loaded(items: $items, month: $month, selected: $selected, accounts: $accounts)';
}


}

/// @nodoc
abstract mixin class $TransactionsLoadedCopyWith<$Res> implements $TransactionsStateCopyWith<$Res> {
  factory $TransactionsLoadedCopyWith(TransactionsLoaded value, $Res Function(TransactionsLoaded) _then) = _$TransactionsLoadedCopyWithImpl;
@override @useResult
$Res call({
 List<TransactionListItem> items, CalendarMonth month, Set<int> selected, List<Account> accounts
});




}
/// @nodoc
class _$TransactionsLoadedCopyWithImpl<$Res>
    implements $TransactionsLoadedCopyWith<$Res> {
  _$TransactionsLoadedCopyWithImpl(this._self, this._then);

  final TransactionsLoaded _self;
  final $Res Function(TransactionsLoaded) _then;

/// Create a copy of TransactionsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? month = null,Object? selected = null,Object? accounts = null,}) {
  return _then(TransactionsLoaded(
null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<TransactionListItem>,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonth,selected: null == selected ? _self._selected : selected // ignore: cast_nullable_to_non_nullable
as Set<int>,accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,
  ));
}


}

// dart format on
