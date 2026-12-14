// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statement_row.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatementRow {

 ParsedEntry get entry; int? get categoryId; bool get categoryPicked; bool get isDuplicate; bool get include; StatementRowRef? get pair; StatementCounterpart? get counterpart; bool get linked; int? get draftId;
/// Create a copy of StatementRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatementRowCopyWith<StatementRow> get copyWith => _$StatementRowCopyWithImpl<StatementRow>(this as StatementRow, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatementRow&&(identical(other.entry, entry) || other.entry == entry)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryPicked, categoryPicked) || other.categoryPicked == categoryPicked)&&(identical(other.isDuplicate, isDuplicate) || other.isDuplicate == isDuplicate)&&(identical(other.include, include) || other.include == include)&&(identical(other.pair, pair) || other.pair == pair)&&(identical(other.counterpart, counterpart) || other.counterpart == counterpart)&&(identical(other.linked, linked) || other.linked == linked)&&(identical(other.draftId, draftId) || other.draftId == draftId));
}


@override
int get hashCode => Object.hash(runtimeType,entry,categoryId,categoryPicked,isDuplicate,include,pair,counterpart,linked,draftId);

@override
String toString() {
  return 'StatementRow(entry: $entry, categoryId: $categoryId, categoryPicked: $categoryPicked, isDuplicate: $isDuplicate, include: $include, pair: $pair, counterpart: $counterpart, linked: $linked, draftId: $draftId)';
}


}

/// @nodoc
abstract mixin class $StatementRowCopyWith<$Res>  {
  factory $StatementRowCopyWith(StatementRow value, $Res Function(StatementRow) _then) = _$StatementRowCopyWithImpl;
@useResult
$Res call({
 ParsedEntry entry, int? categoryId, bool categoryPicked, bool isDuplicate, bool include, StatementRowRef? pair, StatementCounterpart? counterpart, bool linked, int? draftId
});


$ParsedEntryCopyWith<$Res> get entry;

}
/// @nodoc
class _$StatementRowCopyWithImpl<$Res>
    implements $StatementRowCopyWith<$Res> {
  _$StatementRowCopyWithImpl(this._self, this._then);

  final StatementRow _self;
  final $Res Function(StatementRow) _then;

/// Create a copy of StatementRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entry = null,Object? categoryId = freezed,Object? categoryPicked = null,Object? isDuplicate = null,Object? include = null,Object? pair = freezed,Object? counterpart = freezed,Object? linked = null,Object? draftId = freezed,}) {
  return _then(_self.copyWith(
entry: null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as ParsedEntry,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,categoryPicked: null == categoryPicked ? _self.categoryPicked : categoryPicked // ignore: cast_nullable_to_non_nullable
as bool,isDuplicate: null == isDuplicate ? _self.isDuplicate : isDuplicate // ignore: cast_nullable_to_non_nullable
as bool,include: null == include ? _self.include : include // ignore: cast_nullable_to_non_nullable
as bool,pair: freezed == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as StatementRowRef?,counterpart: freezed == counterpart ? _self.counterpart : counterpart // ignore: cast_nullable_to_non_nullable
as StatementCounterpart?,linked: null == linked ? _self.linked : linked // ignore: cast_nullable_to_non_nullable
as bool,draftId: freezed == draftId ? _self.draftId : draftId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of StatementRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParsedEntryCopyWith<$Res> get entry {
  
  return $ParsedEntryCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatementRow].
extension StatementRowPatterns on StatementRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatementRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatementRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatementRow value)  $default,){
final _that = this;
switch (_that) {
case _StatementRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatementRow value)?  $default,){
final _that = this;
switch (_that) {
case _StatementRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ParsedEntry entry,  int? categoryId,  bool categoryPicked,  bool isDuplicate,  bool include,  StatementRowRef? pair,  StatementCounterpart? counterpart,  bool linked,  int? draftId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatementRow() when $default != null:
return $default(_that.entry,_that.categoryId,_that.categoryPicked,_that.isDuplicate,_that.include,_that.pair,_that.counterpart,_that.linked,_that.draftId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ParsedEntry entry,  int? categoryId,  bool categoryPicked,  bool isDuplicate,  bool include,  StatementRowRef? pair,  StatementCounterpart? counterpart,  bool linked,  int? draftId)  $default,) {final _that = this;
switch (_that) {
case _StatementRow():
return $default(_that.entry,_that.categoryId,_that.categoryPicked,_that.isDuplicate,_that.include,_that.pair,_that.counterpart,_that.linked,_that.draftId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ParsedEntry entry,  int? categoryId,  bool categoryPicked,  bool isDuplicate,  bool include,  StatementRowRef? pair,  StatementCounterpart? counterpart,  bool linked,  int? draftId)?  $default,) {final _that = this;
switch (_that) {
case _StatementRow() when $default != null:
return $default(_that.entry,_that.categoryId,_that.categoryPicked,_that.isDuplicate,_that.include,_that.pair,_that.counterpart,_that.linked,_that.draftId);case _:
  return null;

}
}

}

/// @nodoc


class _StatementRow implements StatementRow {
  const _StatementRow({required this.entry, this.categoryId, this.categoryPicked = false, this.isDuplicate = false, this.include = true, this.pair, this.counterpart, this.linked = true, this.draftId});
  

@override final  ParsedEntry entry;
@override final  int? categoryId;
@override@JsonKey() final  bool categoryPicked;
@override@JsonKey() final  bool isDuplicate;
@override@JsonKey() final  bool include;
@override final  StatementRowRef? pair;
@override final  StatementCounterpart? counterpart;
@override@JsonKey() final  bool linked;
@override final  int? draftId;

/// Create a copy of StatementRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatementRowCopyWith<_StatementRow> get copyWith => __$StatementRowCopyWithImpl<_StatementRow>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatementRow&&(identical(other.entry, entry) || other.entry == entry)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryPicked, categoryPicked) || other.categoryPicked == categoryPicked)&&(identical(other.isDuplicate, isDuplicate) || other.isDuplicate == isDuplicate)&&(identical(other.include, include) || other.include == include)&&(identical(other.pair, pair) || other.pair == pair)&&(identical(other.counterpart, counterpart) || other.counterpart == counterpart)&&(identical(other.linked, linked) || other.linked == linked)&&(identical(other.draftId, draftId) || other.draftId == draftId));
}


@override
int get hashCode => Object.hash(runtimeType,entry,categoryId,categoryPicked,isDuplicate,include,pair,counterpart,linked,draftId);

@override
String toString() {
  return 'StatementRow(entry: $entry, categoryId: $categoryId, categoryPicked: $categoryPicked, isDuplicate: $isDuplicate, include: $include, pair: $pair, counterpart: $counterpart, linked: $linked, draftId: $draftId)';
}


}

/// @nodoc
abstract mixin class _$StatementRowCopyWith<$Res> implements $StatementRowCopyWith<$Res> {
  factory _$StatementRowCopyWith(_StatementRow value, $Res Function(_StatementRow) _then) = __$StatementRowCopyWithImpl;
@override @useResult
$Res call({
 ParsedEntry entry, int? categoryId, bool categoryPicked, bool isDuplicate, bool include, StatementRowRef? pair, StatementCounterpart? counterpart, bool linked, int? draftId
});


@override $ParsedEntryCopyWith<$Res> get entry;

}
/// @nodoc
class __$StatementRowCopyWithImpl<$Res>
    implements _$StatementRowCopyWith<$Res> {
  __$StatementRowCopyWithImpl(this._self, this._then);

  final _StatementRow _self;
  final $Res Function(_StatementRow) _then;

/// Create a copy of StatementRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entry = null,Object? categoryId = freezed,Object? categoryPicked = null,Object? isDuplicate = null,Object? include = null,Object? pair = freezed,Object? counterpart = freezed,Object? linked = null,Object? draftId = freezed,}) {
  return _then(_StatementRow(
entry: null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as ParsedEntry,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,categoryPicked: null == categoryPicked ? _self.categoryPicked : categoryPicked // ignore: cast_nullable_to_non_nullable
as bool,isDuplicate: null == isDuplicate ? _self.isDuplicate : isDuplicate // ignore: cast_nullable_to_non_nullable
as bool,include: null == include ? _self.include : include // ignore: cast_nullable_to_non_nullable
as bool,pair: freezed == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as StatementRowRef?,counterpart: freezed == counterpart ? _self.counterpart : counterpart // ignore: cast_nullable_to_non_nullable
as StatementCounterpart?,linked: null == linked ? _self.linked : linked // ignore: cast_nullable_to_non_nullable
as bool,draftId: freezed == draftId ? _self.draftId : draftId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of StatementRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParsedEntryCopyWith<$Res> get entry {
  
  return $ParsedEntryCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}
}

// dart format on
