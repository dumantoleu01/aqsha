// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statement_import_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatementImportState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatementImportState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StatementImportState()';
}


}

/// @nodoc
class $StatementImportStateCopyWith<$Res>  {
$StatementImportStateCopyWith(StatementImportState _, $Res Function(StatementImportState) __);
}


/// Adds pattern-matching-related methods to [StatementImportState].
extension StatementImportStatePatterns on StatementImportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StatementImportChoose value)?  choose,TResult Function( StatementImportReading value)?  reading,TResult Function( StatementImportUnrecognized value)?  unrecognized,TResult Function( StatementImportPreview value)?  preview,TResult Function( StatementImportDone value)?  done,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StatementImportChoose() when choose != null:
return choose(_that);case StatementImportReading() when reading != null:
return reading(_that);case StatementImportUnrecognized() when unrecognized != null:
return unrecognized(_that);case StatementImportPreview() when preview != null:
return preview(_that);case StatementImportDone() when done != null:
return done(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StatementImportChoose value)  choose,required TResult Function( StatementImportReading value)  reading,required TResult Function( StatementImportUnrecognized value)  unrecognized,required TResult Function( StatementImportPreview value)  preview,required TResult Function( StatementImportDone value)  done,}){
final _that = this;
switch (_that) {
case StatementImportChoose():
return choose(_that);case StatementImportReading():
return reading(_that);case StatementImportUnrecognized():
return unrecognized(_that);case StatementImportPreview():
return preview(_that);case StatementImportDone():
return done(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StatementImportChoose value)?  choose,TResult? Function( StatementImportReading value)?  reading,TResult? Function( StatementImportUnrecognized value)?  unrecognized,TResult? Function( StatementImportPreview value)?  preview,TResult? Function( StatementImportDone value)?  done,}){
final _that = this;
switch (_that) {
case StatementImportChoose() when choose != null:
return choose(_that);case StatementImportReading() when reading != null:
return reading(_that);case StatementImportUnrecognized() when unrecognized != null:
return unrecognized(_that);case StatementImportPreview() when preview != null:
return preview(_that);case StatementImportDone() when done != null:
return done(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( StatementImportProblem? problem)?  choose,TResult Function()?  reading,TResult Function( String rawText)?  unrecognized,TResult Function( List<Account> accounts,  List<Category> categories,  StatementBank bank,  List<StatementGroup> groups,  bool importing)?  preview,TResult Function( int count,  int transfers,  int accounts,  int openings)?  done,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StatementImportChoose() when choose != null:
return choose(_that.problem);case StatementImportReading() when reading != null:
return reading();case StatementImportUnrecognized() when unrecognized != null:
return unrecognized(_that.rawText);case StatementImportPreview() when preview != null:
return preview(_that.accounts,_that.categories,_that.bank,_that.groups,_that.importing);case StatementImportDone() when done != null:
return done(_that.count,_that.transfers,_that.accounts,_that.openings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( StatementImportProblem? problem)  choose,required TResult Function()  reading,required TResult Function( String rawText)  unrecognized,required TResult Function( List<Account> accounts,  List<Category> categories,  StatementBank bank,  List<StatementGroup> groups,  bool importing)  preview,required TResult Function( int count,  int transfers,  int accounts,  int openings)  done,}) {final _that = this;
switch (_that) {
case StatementImportChoose():
return choose(_that.problem);case StatementImportReading():
return reading();case StatementImportUnrecognized():
return unrecognized(_that.rawText);case StatementImportPreview():
return preview(_that.accounts,_that.categories,_that.bank,_that.groups,_that.importing);case StatementImportDone():
return done(_that.count,_that.transfers,_that.accounts,_that.openings);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( StatementImportProblem? problem)?  choose,TResult? Function()?  reading,TResult? Function( String rawText)?  unrecognized,TResult? Function( List<Account> accounts,  List<Category> categories,  StatementBank bank,  List<StatementGroup> groups,  bool importing)?  preview,TResult? Function( int count,  int transfers,  int accounts,  int openings)?  done,}) {final _that = this;
switch (_that) {
case StatementImportChoose() when choose != null:
return choose(_that.problem);case StatementImportReading() when reading != null:
return reading();case StatementImportUnrecognized() when unrecognized != null:
return unrecognized(_that.rawText);case StatementImportPreview() when preview != null:
return preview(_that.accounts,_that.categories,_that.bank,_that.groups,_that.importing);case StatementImportDone() when done != null:
return done(_that.count,_that.transfers,_that.accounts,_that.openings);case _:
  return null;

}
}

}

/// @nodoc


class StatementImportChoose implements StatementImportState {
  const StatementImportChoose({this.problem});
  

 final  StatementImportProblem? problem;

/// Create a copy of StatementImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatementImportChooseCopyWith<StatementImportChoose> get copyWith => _$StatementImportChooseCopyWithImpl<StatementImportChoose>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatementImportChoose&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode => Object.hash(runtimeType,problem);

@override
String toString() {
  return 'StatementImportState.choose(problem: $problem)';
}


}

/// @nodoc
abstract mixin class $StatementImportChooseCopyWith<$Res> implements $StatementImportStateCopyWith<$Res> {
  factory $StatementImportChooseCopyWith(StatementImportChoose value, $Res Function(StatementImportChoose) _then) = _$StatementImportChooseCopyWithImpl;
@useResult
$Res call({
 StatementImportProblem? problem
});




}
/// @nodoc
class _$StatementImportChooseCopyWithImpl<$Res>
    implements $StatementImportChooseCopyWith<$Res> {
  _$StatementImportChooseCopyWithImpl(this._self, this._then);

  final StatementImportChoose _self;
  final $Res Function(StatementImportChoose) _then;

/// Create a copy of StatementImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? problem = freezed,}) {
  return _then(StatementImportChoose(
problem: freezed == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as StatementImportProblem?,
  ));
}


}

/// @nodoc


class StatementImportReading implements StatementImportState {
  const StatementImportReading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatementImportReading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StatementImportState.reading()';
}


}




/// @nodoc


class StatementImportUnrecognized implements StatementImportState {
  const StatementImportUnrecognized({required this.rawText});
  

 final  String rawText;

/// Create a copy of StatementImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatementImportUnrecognizedCopyWith<StatementImportUnrecognized> get copyWith => _$StatementImportUnrecognizedCopyWithImpl<StatementImportUnrecognized>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatementImportUnrecognized&&(identical(other.rawText, rawText) || other.rawText == rawText));
}


@override
int get hashCode => Object.hash(runtimeType,rawText);

@override
String toString() {
  return 'StatementImportState.unrecognized(rawText: $rawText)';
}


}

/// @nodoc
abstract mixin class $StatementImportUnrecognizedCopyWith<$Res> implements $StatementImportStateCopyWith<$Res> {
  factory $StatementImportUnrecognizedCopyWith(StatementImportUnrecognized value, $Res Function(StatementImportUnrecognized) _then) = _$StatementImportUnrecognizedCopyWithImpl;
@useResult
$Res call({
 String rawText
});




}
/// @nodoc
class _$StatementImportUnrecognizedCopyWithImpl<$Res>
    implements $StatementImportUnrecognizedCopyWith<$Res> {
  _$StatementImportUnrecognizedCopyWithImpl(this._self, this._then);

  final StatementImportUnrecognized _self;
  final $Res Function(StatementImportUnrecognized) _then;

/// Create a copy of StatementImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rawText = null,}) {
  return _then(StatementImportUnrecognized(
rawText: null == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class StatementImportPreview implements StatementImportState {
  const StatementImportPreview({required final  List<Account> accounts, required final  List<Category> categories, required this.bank, required final  List<StatementGroup> groups, this.importing = false}): _accounts = accounts,_categories = categories,_groups = groups;
  

/// Активные счета — куда записать карту.
 final  List<Account> _accounts;
/// Активные счета — куда записать карту.
 List<Account> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

 final  List<Category> _categories;
 List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

 final  StatementBank bank;
 final  List<StatementGroup> _groups;
 List<StatementGroup> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}

@JsonKey() final  bool importing;

/// Create a copy of StatementImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatementImportPreviewCopyWith<StatementImportPreview> get copyWith => _$StatementImportPreviewCopyWithImpl<StatementImportPreview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatementImportPreview&&const DeepCollectionEquality().equals(other._accounts, _accounts)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.bank, bank) || other.bank == bank)&&const DeepCollectionEquality().equals(other._groups, _groups)&&(identical(other.importing, importing) || other.importing == importing));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_accounts),const DeepCollectionEquality().hash(_categories),bank,const DeepCollectionEquality().hash(_groups),importing);

@override
String toString() {
  return 'StatementImportState.preview(accounts: $accounts, categories: $categories, bank: $bank, groups: $groups, importing: $importing)';
}


}

/// @nodoc
abstract mixin class $StatementImportPreviewCopyWith<$Res> implements $StatementImportStateCopyWith<$Res> {
  factory $StatementImportPreviewCopyWith(StatementImportPreview value, $Res Function(StatementImportPreview) _then) = _$StatementImportPreviewCopyWithImpl;
@useResult
$Res call({
 List<Account> accounts, List<Category> categories, StatementBank bank, List<StatementGroup> groups, bool importing
});




}
/// @nodoc
class _$StatementImportPreviewCopyWithImpl<$Res>
    implements $StatementImportPreviewCopyWith<$Res> {
  _$StatementImportPreviewCopyWithImpl(this._self, this._then);

  final StatementImportPreview _self;
  final $Res Function(StatementImportPreview) _then;

/// Create a copy of StatementImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accounts = null,Object? categories = null,Object? bank = null,Object? groups = null,Object? importing = null,}) {
  return _then(StatementImportPreview(
accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,bank: null == bank ? _self.bank : bank // ignore: cast_nullable_to_non_nullable
as StatementBank,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<StatementGroup>,importing: null == importing ? _self.importing : importing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class StatementImportDone implements StatementImportState {
  const StatementImportDone(this.count, {this.transfers = 0, this.accounts = 0, this.openings = 0});
  

 final  int count;
@JsonKey() final  int transfers;
@JsonKey() final  int accounts;
@JsonKey() final  int openings;

/// Create a copy of StatementImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatementImportDoneCopyWith<StatementImportDone> get copyWith => _$StatementImportDoneCopyWithImpl<StatementImportDone>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatementImportDone&&(identical(other.count, count) || other.count == count)&&(identical(other.transfers, transfers) || other.transfers == transfers)&&(identical(other.accounts, accounts) || other.accounts == accounts)&&(identical(other.openings, openings) || other.openings == openings));
}


@override
int get hashCode => Object.hash(runtimeType,count,transfers,accounts,openings);

@override
String toString() {
  return 'StatementImportState.done(count: $count, transfers: $transfers, accounts: $accounts, openings: $openings)';
}


}

/// @nodoc
abstract mixin class $StatementImportDoneCopyWith<$Res> implements $StatementImportStateCopyWith<$Res> {
  factory $StatementImportDoneCopyWith(StatementImportDone value, $Res Function(StatementImportDone) _then) = _$StatementImportDoneCopyWithImpl;
@useResult
$Res call({
 int count, int transfers, int accounts, int openings
});




}
/// @nodoc
class _$StatementImportDoneCopyWithImpl<$Res>
    implements $StatementImportDoneCopyWith<$Res> {
  _$StatementImportDoneCopyWithImpl(this._self, this._then);

  final StatementImportDone _self;
  final $Res Function(StatementImportDone) _then;

/// Create a copy of StatementImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,Object? transfers = null,Object? accounts = null,Object? openings = null,}) {
  return _then(StatementImportDone(
null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,transfers: null == transfers ? _self.transfers : transfers // ignore: cast_nullable_to_non_nullable
as int,accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as int,openings: null == openings ? _self.openings : openings // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
