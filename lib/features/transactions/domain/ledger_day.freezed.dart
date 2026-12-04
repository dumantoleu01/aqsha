// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ledger_day.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LedgerDay {

/// Полночь дня.
 DateTime get date; List<TransactionListItem> get items;
/// Create a copy of LedgerDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedgerDayCopyWith<LedgerDay> get copyWith => _$LedgerDayCopyWithImpl<LedgerDay>(this as LedgerDay, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedgerDay&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.items, items));
}


@override
int get hashCode => Object.hash(runtimeType,date,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'LedgerDay(date: $date, items: $items)';
}


}

/// @nodoc
abstract mixin class $LedgerDayCopyWith<$Res>  {
  factory $LedgerDayCopyWith(LedgerDay value, $Res Function(LedgerDay) _then) = _$LedgerDayCopyWithImpl;
@useResult
$Res call({
 DateTime date, List<TransactionListItem> items
});




}
/// @nodoc
class _$LedgerDayCopyWithImpl<$Res>
    implements $LedgerDayCopyWith<$Res> {
  _$LedgerDayCopyWithImpl(this._self, this._then);

  final LedgerDay _self;
  final $Res Function(LedgerDay) _then;

/// Create a copy of LedgerDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? items = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<TransactionListItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [LedgerDay].
extension LedgerDayPatterns on LedgerDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedgerDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedgerDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedgerDay value)  $default,){
final _that = this;
switch (_that) {
case _LedgerDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedgerDay value)?  $default,){
final _that = this;
switch (_that) {
case _LedgerDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  List<TransactionListItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedgerDay() when $default != null:
return $default(_that.date,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  List<TransactionListItem> items)  $default,) {final _that = this;
switch (_that) {
case _LedgerDay():
return $default(_that.date,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  List<TransactionListItem> items)?  $default,) {final _that = this;
switch (_that) {
case _LedgerDay() when $default != null:
return $default(_that.date,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _LedgerDay extends LedgerDay {
  const _LedgerDay({required this.date, required final  List<TransactionListItem> items}): _items = items,super._();
  

/// Полночь дня.
@override final  DateTime date;
 final  List<TransactionListItem> _items;
@override List<TransactionListItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of LedgerDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedgerDayCopyWith<_LedgerDay> get copyWith => __$LedgerDayCopyWithImpl<_LedgerDay>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedgerDay&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other._items, _items));
}


@override
int get hashCode => Object.hash(runtimeType,date,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'LedgerDay(date: $date, items: $items)';
}


}

/// @nodoc
abstract mixin class _$LedgerDayCopyWith<$Res> implements $LedgerDayCopyWith<$Res> {
  factory _$LedgerDayCopyWith(_LedgerDay value, $Res Function(_LedgerDay) _then) = __$LedgerDayCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, List<TransactionListItem> items
});




}
/// @nodoc
class __$LedgerDayCopyWithImpl<$Res>
    implements _$LedgerDayCopyWith<$Res> {
  __$LedgerDayCopyWithImpl(this._self, this._then);

  final _LedgerDay _self;
  final $Res Function(_LedgerDay) _then;

/// Create a copy of LedgerDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? items = null,}) {
  return _then(_LedgerDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<TransactionListItem>,
  ));
}


}

// dart format on
