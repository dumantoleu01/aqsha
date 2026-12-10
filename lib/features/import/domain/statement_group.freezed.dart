// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statement_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatementGroup {

 StatementCard get card; CardTarget get target; List<StatementRow> get rows; OpeningFix? get openingFix;
/// Create a copy of StatementGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatementGroupCopyWith<StatementGroup> get copyWith => _$StatementGroupCopyWithImpl<StatementGroup>(this as StatementGroup, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatementGroup&&(identical(other.card, card) || other.card == card)&&(identical(other.target, target) || other.target == target)&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.openingFix, openingFix) || other.openingFix == openingFix));
}


@override
int get hashCode => Object.hash(runtimeType,card,target,const DeepCollectionEquality().hash(rows),openingFix);

@override
String toString() {
  return 'StatementGroup(card: $card, target: $target, rows: $rows, openingFix: $openingFix)';
}


}

/// @nodoc
abstract mixin class $StatementGroupCopyWith<$Res>  {
  factory $StatementGroupCopyWith(StatementGroup value, $Res Function(StatementGroup) _then) = _$StatementGroupCopyWithImpl;
@useResult
$Res call({
 StatementCard card, CardTarget target, List<StatementRow> rows, OpeningFix? openingFix
});


$StatementCardCopyWith<$Res> get card;$CardTargetCopyWith<$Res> get target;$OpeningFixCopyWith<$Res>? get openingFix;

}
/// @nodoc
class _$StatementGroupCopyWithImpl<$Res>
    implements $StatementGroupCopyWith<$Res> {
  _$StatementGroupCopyWithImpl(this._self, this._then);

  final StatementGroup _self;
  final $Res Function(StatementGroup) _then;

/// Create a copy of StatementGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? card = null,Object? target = null,Object? rows = null,Object? openingFix = freezed,}) {
  return _then(_self.copyWith(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as StatementCard,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as CardTarget,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<StatementRow>,openingFix: freezed == openingFix ? _self.openingFix : openingFix // ignore: cast_nullable_to_non_nullable
as OpeningFix?,
  ));
}
/// Create a copy of StatementGroup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatementCardCopyWith<$Res> get card {
  
  return $StatementCardCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}/// Create a copy of StatementGroup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardTargetCopyWith<$Res> get target {
  
  return $CardTargetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}/// Create a copy of StatementGroup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpeningFixCopyWith<$Res>? get openingFix {
    if (_self.openingFix == null) {
    return null;
  }

  return $OpeningFixCopyWith<$Res>(_self.openingFix!, (value) {
    return _then(_self.copyWith(openingFix: value));
  });
}
}


/// Adds pattern-matching-related methods to [StatementGroup].
extension StatementGroupPatterns on StatementGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatementGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatementGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatementGroup value)  $default,){
final _that = this;
switch (_that) {
case _StatementGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatementGroup value)?  $default,){
final _that = this;
switch (_that) {
case _StatementGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatementCard card,  CardTarget target,  List<StatementRow> rows,  OpeningFix? openingFix)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatementGroup() when $default != null:
return $default(_that.card,_that.target,_that.rows,_that.openingFix);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatementCard card,  CardTarget target,  List<StatementRow> rows,  OpeningFix? openingFix)  $default,) {final _that = this;
switch (_that) {
case _StatementGroup():
return $default(_that.card,_that.target,_that.rows,_that.openingFix);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatementCard card,  CardTarget target,  List<StatementRow> rows,  OpeningFix? openingFix)?  $default,) {final _that = this;
switch (_that) {
case _StatementGroup() when $default != null:
return $default(_that.card,_that.target,_that.rows,_that.openingFix);case _:
  return null;

}
}

}

/// @nodoc


class _StatementGroup extends StatementGroup {
  const _StatementGroup({required this.card, required this.target, required final  List<StatementRow> rows, this.openingFix}): _rows = rows,super._();
  

@override final  StatementCard card;
@override final  CardTarget target;
 final  List<StatementRow> _rows;
@override List<StatementRow> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}

@override final  OpeningFix? openingFix;

/// Create a copy of StatementGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatementGroupCopyWith<_StatementGroup> get copyWith => __$StatementGroupCopyWithImpl<_StatementGroup>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatementGroup&&(identical(other.card, card) || other.card == card)&&(identical(other.target, target) || other.target == target)&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.openingFix, openingFix) || other.openingFix == openingFix));
}


@override
int get hashCode => Object.hash(runtimeType,card,target,const DeepCollectionEquality().hash(_rows),openingFix);

@override
String toString() {
  return 'StatementGroup(card: $card, target: $target, rows: $rows, openingFix: $openingFix)';
}


}

/// @nodoc
abstract mixin class _$StatementGroupCopyWith<$Res> implements $StatementGroupCopyWith<$Res> {
  factory _$StatementGroupCopyWith(_StatementGroup value, $Res Function(_StatementGroup) _then) = __$StatementGroupCopyWithImpl;
@override @useResult
$Res call({
 StatementCard card, CardTarget target, List<StatementRow> rows, OpeningFix? openingFix
});


@override $StatementCardCopyWith<$Res> get card;@override $CardTargetCopyWith<$Res> get target;@override $OpeningFixCopyWith<$Res>? get openingFix;

}
/// @nodoc
class __$StatementGroupCopyWithImpl<$Res>
    implements _$StatementGroupCopyWith<$Res> {
  __$StatementGroupCopyWithImpl(this._self, this._then);

  final _StatementGroup _self;
  final $Res Function(_StatementGroup) _then;

/// Create a copy of StatementGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? card = null,Object? target = null,Object? rows = null,Object? openingFix = freezed,}) {
  return _then(_StatementGroup(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as StatementCard,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as CardTarget,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<StatementRow>,openingFix: freezed == openingFix ? _self.openingFix : openingFix // ignore: cast_nullable_to_non_nullable
as OpeningFix?,
  ));
}

/// Create a copy of StatementGroup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatementCardCopyWith<$Res> get card {
  
  return $StatementCardCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}/// Create a copy of StatementGroup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardTargetCopyWith<$Res> get target {
  
  return $CardTargetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}/// Create a copy of StatementGroup
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpeningFixCopyWith<$Res>? get openingFix {
    if (_self.openingFix == null) {
    return null;
  }

  return $OpeningFixCopyWith<$Res>(_self.openingFix!, (value) {
    return _then(_self.copyWith(openingFix: value));
  });
}
}

// dart format on
