// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ledger_month.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthTotals {

 int get expenseMinor; int get incomeMinor;
/// Create a copy of MonthTotals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthTotalsCopyWith<MonthTotals> get copyWith => _$MonthTotalsCopyWithImpl<MonthTotals>(this as MonthTotals, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthTotals&&(identical(other.expenseMinor, expenseMinor) || other.expenseMinor == expenseMinor)&&(identical(other.incomeMinor, incomeMinor) || other.incomeMinor == incomeMinor));
}


@override
int get hashCode => Object.hash(runtimeType,expenseMinor,incomeMinor);

@override
String toString() {
  return 'MonthTotals(expenseMinor: $expenseMinor, incomeMinor: $incomeMinor)';
}


}

/// @nodoc
abstract mixin class $MonthTotalsCopyWith<$Res>  {
  factory $MonthTotalsCopyWith(MonthTotals value, $Res Function(MonthTotals) _then) = _$MonthTotalsCopyWithImpl;
@useResult
$Res call({
 int expenseMinor, int incomeMinor
});




}
/// @nodoc
class _$MonthTotalsCopyWithImpl<$Res>
    implements $MonthTotalsCopyWith<$Res> {
  _$MonthTotalsCopyWithImpl(this._self, this._then);

  final MonthTotals _self;
  final $Res Function(MonthTotals) _then;

/// Create a copy of MonthTotals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expenseMinor = null,Object? incomeMinor = null,}) {
  return _then(_self.copyWith(
expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthTotals].
extension MonthTotalsPatterns on MonthTotals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthTotals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthTotals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthTotals value)  $default,){
final _that = this;
switch (_that) {
case _MonthTotals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthTotals value)?  $default,){
final _that = this;
switch (_that) {
case _MonthTotals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int expenseMinor,  int incomeMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthTotals() when $default != null:
return $default(_that.expenseMinor,_that.incomeMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int expenseMinor,  int incomeMinor)  $default,) {final _that = this;
switch (_that) {
case _MonthTotals():
return $default(_that.expenseMinor,_that.incomeMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int expenseMinor,  int incomeMinor)?  $default,) {final _that = this;
switch (_that) {
case _MonthTotals() when $default != null:
return $default(_that.expenseMinor,_that.incomeMinor);case _:
  return null;

}
}

}

/// @nodoc


class _MonthTotals extends MonthTotals {
  const _MonthTotals({required this.expenseMinor, required this.incomeMinor}): super._();
  

@override final  int expenseMinor;
@override final  int incomeMinor;

/// Create a copy of MonthTotals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthTotalsCopyWith<_MonthTotals> get copyWith => __$MonthTotalsCopyWithImpl<_MonthTotals>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthTotals&&(identical(other.expenseMinor, expenseMinor) || other.expenseMinor == expenseMinor)&&(identical(other.incomeMinor, incomeMinor) || other.incomeMinor == incomeMinor));
}


@override
int get hashCode => Object.hash(runtimeType,expenseMinor,incomeMinor);

@override
String toString() {
  return 'MonthTotals(expenseMinor: $expenseMinor, incomeMinor: $incomeMinor)';
}


}

/// @nodoc
abstract mixin class _$MonthTotalsCopyWith<$Res> implements $MonthTotalsCopyWith<$Res> {
  factory _$MonthTotalsCopyWith(_MonthTotals value, $Res Function(_MonthTotals) _then) = __$MonthTotalsCopyWithImpl;
@override @useResult
$Res call({
 int expenseMinor, int incomeMinor
});




}
/// @nodoc
class __$MonthTotalsCopyWithImpl<$Res>
    implements _$MonthTotalsCopyWith<$Res> {
  __$MonthTotalsCopyWithImpl(this._self, this._then);

  final _MonthTotals _self;
  final $Res Function(_MonthTotals) _then;

/// Create a copy of MonthTotals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expenseMinor = null,Object? incomeMinor = null,}) {
  return _then(_MonthTotals(
expenseMinor: null == expenseMinor ? _self.expenseMinor : expenseMinor // ignore: cast_nullable_to_non_nullable
as int,incomeMinor: null == incomeMinor ? _self.incomeMinor : incomeMinor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$LedgerMonthGroup {

 CalendarMonth get month; List<TransactionListItem> get items;
/// Create a copy of LedgerMonthGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedgerMonthGroupCopyWith<LedgerMonthGroup> get copyWith => _$LedgerMonthGroupCopyWithImpl<LedgerMonthGroup>(this as LedgerMonthGroup, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedgerMonthGroup&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other.items, items));
}


@override
int get hashCode => Object.hash(runtimeType,month,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'LedgerMonthGroup(month: $month, items: $items)';
}


}

/// @nodoc
abstract mixin class $LedgerMonthGroupCopyWith<$Res>  {
  factory $LedgerMonthGroupCopyWith(LedgerMonthGroup value, $Res Function(LedgerMonthGroup) _then) = _$LedgerMonthGroupCopyWithImpl;
@useResult
$Res call({
 CalendarMonth month, List<TransactionListItem> items
});




}
/// @nodoc
class _$LedgerMonthGroupCopyWithImpl<$Res>
    implements $LedgerMonthGroupCopyWith<$Res> {
  _$LedgerMonthGroupCopyWithImpl(this._self, this._then);

  final LedgerMonthGroup _self;
  final $Res Function(LedgerMonthGroup) _then;

/// Create a copy of LedgerMonthGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? items = null,}) {
  return _then(_self.copyWith(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonth,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<TransactionListItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [LedgerMonthGroup].
extension LedgerMonthGroupPatterns on LedgerMonthGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedgerMonthGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedgerMonthGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedgerMonthGroup value)  $default,){
final _that = this;
switch (_that) {
case _LedgerMonthGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedgerMonthGroup value)?  $default,){
final _that = this;
switch (_that) {
case _LedgerMonthGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CalendarMonth month,  List<TransactionListItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedgerMonthGroup() when $default != null:
return $default(_that.month,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CalendarMonth month,  List<TransactionListItem> items)  $default,) {final _that = this;
switch (_that) {
case _LedgerMonthGroup():
return $default(_that.month,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CalendarMonth month,  List<TransactionListItem> items)?  $default,) {final _that = this;
switch (_that) {
case _LedgerMonthGroup() when $default != null:
return $default(_that.month,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _LedgerMonthGroup implements LedgerMonthGroup {
  const _LedgerMonthGroup({required this.month, required final  List<TransactionListItem> items}): _items = items;
  

@override final  CalendarMonth month;
 final  List<TransactionListItem> _items;
@override List<TransactionListItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of LedgerMonthGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedgerMonthGroupCopyWith<_LedgerMonthGroup> get copyWith => __$LedgerMonthGroupCopyWithImpl<_LedgerMonthGroup>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedgerMonthGroup&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other._items, _items));
}


@override
int get hashCode => Object.hash(runtimeType,month,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'LedgerMonthGroup(month: $month, items: $items)';
}


}

/// @nodoc
abstract mixin class _$LedgerMonthGroupCopyWith<$Res> implements $LedgerMonthGroupCopyWith<$Res> {
  factory _$LedgerMonthGroupCopyWith(_LedgerMonthGroup value, $Res Function(_LedgerMonthGroup) _then) = __$LedgerMonthGroupCopyWithImpl;
@override @useResult
$Res call({
 CalendarMonth month, List<TransactionListItem> items
});




}
/// @nodoc
class __$LedgerMonthGroupCopyWithImpl<$Res>
    implements _$LedgerMonthGroupCopyWith<$Res> {
  __$LedgerMonthGroupCopyWithImpl(this._self, this._then);

  final _LedgerMonthGroup _self;
  final $Res Function(_LedgerMonthGroup) _then;

/// Create a copy of LedgerMonthGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? items = null,}) {
  return _then(_LedgerMonthGroup(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as CalendarMonth,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<TransactionListItem>,
  ));
}


}

// dart format on
