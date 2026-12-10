// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parsed_statement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParsedStatement {

 StatementBank get bank; List<StatementCard> get cards;
/// Create a copy of ParsedStatement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParsedStatementCopyWith<ParsedStatement> get copyWith => _$ParsedStatementCopyWithImpl<ParsedStatement>(this as ParsedStatement, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParsedStatement&&(identical(other.bank, bank) || other.bank == bank)&&const DeepCollectionEquality().equals(other.cards, cards));
}


@override
int get hashCode => Object.hash(runtimeType,bank,const DeepCollectionEquality().hash(cards));

@override
String toString() {
  return 'ParsedStatement(bank: $bank, cards: $cards)';
}


}

/// @nodoc
abstract mixin class $ParsedStatementCopyWith<$Res>  {
  factory $ParsedStatementCopyWith(ParsedStatement value, $Res Function(ParsedStatement) _then) = _$ParsedStatementCopyWithImpl;
@useResult
$Res call({
 StatementBank bank, List<StatementCard> cards
});




}
/// @nodoc
class _$ParsedStatementCopyWithImpl<$Res>
    implements $ParsedStatementCopyWith<$Res> {
  _$ParsedStatementCopyWithImpl(this._self, this._then);

  final ParsedStatement _self;
  final $Res Function(ParsedStatement) _then;

/// Create a copy of ParsedStatement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bank = null,Object? cards = null,}) {
  return _then(_self.copyWith(
bank: null == bank ? _self.bank : bank // ignore: cast_nullable_to_non_nullable
as StatementBank,cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<StatementCard>,
  ));
}

}


/// Adds pattern-matching-related methods to [ParsedStatement].
extension ParsedStatementPatterns on ParsedStatement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParsedStatement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParsedStatement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParsedStatement value)  $default,){
final _that = this;
switch (_that) {
case _ParsedStatement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParsedStatement value)?  $default,){
final _that = this;
switch (_that) {
case _ParsedStatement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatementBank bank,  List<StatementCard> cards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParsedStatement() when $default != null:
return $default(_that.bank,_that.cards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatementBank bank,  List<StatementCard> cards)  $default,) {final _that = this;
switch (_that) {
case _ParsedStatement():
return $default(_that.bank,_that.cards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatementBank bank,  List<StatementCard> cards)?  $default,) {final _that = this;
switch (_that) {
case _ParsedStatement() when $default != null:
return $default(_that.bank,_that.cards);case _:
  return null;

}
}

}

/// @nodoc


class _ParsedStatement extends ParsedStatement {
  const _ParsedStatement({required this.bank, required final  List<StatementCard> cards}): _cards = cards,super._();
  

@override final  StatementBank bank;
 final  List<StatementCard> _cards;
@override List<StatementCard> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}


/// Create a copy of ParsedStatement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParsedStatementCopyWith<_ParsedStatement> get copyWith => __$ParsedStatementCopyWithImpl<_ParsedStatement>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParsedStatement&&(identical(other.bank, bank) || other.bank == bank)&&const DeepCollectionEquality().equals(other._cards, _cards));
}


@override
int get hashCode => Object.hash(runtimeType,bank,const DeepCollectionEquality().hash(_cards));

@override
String toString() {
  return 'ParsedStatement(bank: $bank, cards: $cards)';
}


}

/// @nodoc
abstract mixin class _$ParsedStatementCopyWith<$Res> implements $ParsedStatementCopyWith<$Res> {
  factory _$ParsedStatementCopyWith(_ParsedStatement value, $Res Function(_ParsedStatement) _then) = __$ParsedStatementCopyWithImpl;
@override @useResult
$Res call({
 StatementBank bank, List<StatementCard> cards
});




}
/// @nodoc
class __$ParsedStatementCopyWithImpl<$Res>
    implements _$ParsedStatementCopyWith<$Res> {
  __$ParsedStatementCopyWithImpl(this._self, this._then);

  final _ParsedStatement _self;
  final $Res Function(_ParsedStatement) _then;

/// Create a copy of ParsedStatement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bank = null,Object? cards = null,}) {
  return _then(_ParsedStatement(
bank: null == bank ? _self.bank : bank // ignore: cast_nullable_to_non_nullable
as StatementBank,cards: null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<StatementCard>,
  ));
}


}

/// @nodoc
mixin _$StatementCard {

 String? get lastDigits; String? get product; int? get balanceMinor; DateTime? get periodStart; int? get openingMinor; List<ParsedEntry> get entries;
/// Create a copy of StatementCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatementCardCopyWith<StatementCard> get copyWith => _$StatementCardCopyWithImpl<StatementCard>(this as StatementCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatementCard&&(identical(other.lastDigits, lastDigits) || other.lastDigits == lastDigits)&&(identical(other.product, product) || other.product == product)&&(identical(other.balanceMinor, balanceMinor) || other.balanceMinor == balanceMinor)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.openingMinor, openingMinor) || other.openingMinor == openingMinor)&&const DeepCollectionEquality().equals(other.entries, entries));
}


@override
int get hashCode => Object.hash(runtimeType,lastDigits,product,balanceMinor,periodStart,openingMinor,const DeepCollectionEquality().hash(entries));

@override
String toString() {
  return 'StatementCard(lastDigits: $lastDigits, product: $product, balanceMinor: $balanceMinor, periodStart: $periodStart, openingMinor: $openingMinor, entries: $entries)';
}


}

/// @nodoc
abstract mixin class $StatementCardCopyWith<$Res>  {
  factory $StatementCardCopyWith(StatementCard value, $Res Function(StatementCard) _then) = _$StatementCardCopyWithImpl;
@useResult
$Res call({
 String? lastDigits, String? product, int? balanceMinor, DateTime? periodStart, int? openingMinor, List<ParsedEntry> entries
});




}
/// @nodoc
class _$StatementCardCopyWithImpl<$Res>
    implements $StatementCardCopyWith<$Res> {
  _$StatementCardCopyWithImpl(this._self, this._then);

  final StatementCard _self;
  final $Res Function(StatementCard) _then;

/// Create a copy of StatementCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lastDigits = freezed,Object? product = freezed,Object? balanceMinor = freezed,Object? periodStart = freezed,Object? openingMinor = freezed,Object? entries = null,}) {
  return _then(_self.copyWith(
lastDigits: freezed == lastDigits ? _self.lastDigits : lastDigits // ignore: cast_nullable_to_non_nullable
as String?,product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as String?,balanceMinor: freezed == balanceMinor ? _self.balanceMinor : balanceMinor // ignore: cast_nullable_to_non_nullable
as int?,periodStart: freezed == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime?,openingMinor: freezed == openingMinor ? _self.openingMinor : openingMinor // ignore: cast_nullable_to_non_nullable
as int?,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<ParsedEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatementCard].
extension StatementCardPatterns on StatementCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatementCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatementCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatementCard value)  $default,){
final _that = this;
switch (_that) {
case _StatementCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatementCard value)?  $default,){
final _that = this;
switch (_that) {
case _StatementCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? lastDigits,  String? product,  int? balanceMinor,  DateTime? periodStart,  int? openingMinor,  List<ParsedEntry> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatementCard() when $default != null:
return $default(_that.lastDigits,_that.product,_that.balanceMinor,_that.periodStart,_that.openingMinor,_that.entries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? lastDigits,  String? product,  int? balanceMinor,  DateTime? periodStart,  int? openingMinor,  List<ParsedEntry> entries)  $default,) {final _that = this;
switch (_that) {
case _StatementCard():
return $default(_that.lastDigits,_that.product,_that.balanceMinor,_that.periodStart,_that.openingMinor,_that.entries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? lastDigits,  String? product,  int? balanceMinor,  DateTime? periodStart,  int? openingMinor,  List<ParsedEntry> entries)?  $default,) {final _that = this;
switch (_that) {
case _StatementCard() when $default != null:
return $default(_that.lastDigits,_that.product,_that.balanceMinor,_that.periodStart,_that.openingMinor,_that.entries);case _:
  return null;

}
}

}

/// @nodoc


class _StatementCard extends StatementCard {
  const _StatementCard({this.lastDigits, this.product, this.balanceMinor, this.periodStart, this.openingMinor, required final  List<ParsedEntry> entries}): _entries = entries,super._();
  

@override final  String? lastDigits;
@override final  String? product;
@override final  int? balanceMinor;
@override final  DateTime? periodStart;
@override final  int? openingMinor;
 final  List<ParsedEntry> _entries;
@override List<ParsedEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


/// Create a copy of StatementCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatementCardCopyWith<_StatementCard> get copyWith => __$StatementCardCopyWithImpl<_StatementCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatementCard&&(identical(other.lastDigits, lastDigits) || other.lastDigits == lastDigits)&&(identical(other.product, product) || other.product == product)&&(identical(other.balanceMinor, balanceMinor) || other.balanceMinor == balanceMinor)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.openingMinor, openingMinor) || other.openingMinor == openingMinor)&&const DeepCollectionEquality().equals(other._entries, _entries));
}


@override
int get hashCode => Object.hash(runtimeType,lastDigits,product,balanceMinor,periodStart,openingMinor,const DeepCollectionEquality().hash(_entries));

@override
String toString() {
  return 'StatementCard(lastDigits: $lastDigits, product: $product, balanceMinor: $balanceMinor, periodStart: $periodStart, openingMinor: $openingMinor, entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$StatementCardCopyWith<$Res> implements $StatementCardCopyWith<$Res> {
  factory _$StatementCardCopyWith(_StatementCard value, $Res Function(_StatementCard) _then) = __$StatementCardCopyWithImpl;
@override @useResult
$Res call({
 String? lastDigits, String? product, int? balanceMinor, DateTime? periodStart, int? openingMinor, List<ParsedEntry> entries
});




}
/// @nodoc
class __$StatementCardCopyWithImpl<$Res>
    implements _$StatementCardCopyWith<$Res> {
  __$StatementCardCopyWithImpl(this._self, this._then);

  final _StatementCard _self;
  final $Res Function(_StatementCard) _then;

/// Create a copy of StatementCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lastDigits = freezed,Object? product = freezed,Object? balanceMinor = freezed,Object? periodStart = freezed,Object? openingMinor = freezed,Object? entries = null,}) {
  return _then(_StatementCard(
lastDigits: freezed == lastDigits ? _self.lastDigits : lastDigits // ignore: cast_nullable_to_non_nullable
as String?,product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as String?,balanceMinor: freezed == balanceMinor ? _self.balanceMinor : balanceMinor // ignore: cast_nullable_to_non_nullable
as int?,periodStart: freezed == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime?,openingMinor: freezed == openingMinor ? _self.openingMinor : openingMinor // ignore: cast_nullable_to_non_nullable
as int?,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<ParsedEntry>,
  ));
}


}

// dart format on
