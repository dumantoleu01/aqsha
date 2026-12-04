// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'csv_import_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CsvImportState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvImportState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CsvImportState()';
}


}

/// @nodoc
class $CsvImportStateCopyWith<$Res>  {
$CsvImportStateCopyWith(CsvImportState _, $Res Function(CsvImportState) __);
}


/// Adds pattern-matching-related methods to [CsvImportState].
extension CsvImportStatePatterns on CsvImportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CsvImportChoose value)?  choose,TResult Function( CsvImportReading value)?  reading,TResult Function( CsvImportMapping value)?  mapping,TResult Function( CsvImportDone value)?  done,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CsvImportChoose() when choose != null:
return choose(_that);case CsvImportReading() when reading != null:
return reading(_that);case CsvImportMapping() when mapping != null:
return mapping(_that);case CsvImportDone() when done != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CsvImportChoose value)  choose,required TResult Function( CsvImportReading value)  reading,required TResult Function( CsvImportMapping value)  mapping,required TResult Function( CsvImportDone value)  done,}){
final _that = this;
switch (_that) {
case CsvImportChoose():
return choose(_that);case CsvImportReading():
return reading(_that);case CsvImportMapping():
return mapping(_that);case CsvImportDone():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CsvImportChoose value)?  choose,TResult? Function( CsvImportReading value)?  reading,TResult? Function( CsvImportMapping value)?  mapping,TResult? Function( CsvImportDone value)?  done,}){
final _that = this;
switch (_that) {
case CsvImportChoose() when choose != null:
return choose(_that);case CsvImportReading() when reading != null:
return reading(_that);case CsvImportMapping() when mapping != null:
return mapping(_that);case CsvImportDone() when done != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CsvImportProblem? problem)?  choose,TResult Function()?  reading,TResult Function( String fileName,  CsvTable table,  CsvPreset preset,  List<CsvField> fields,  List<Account> accounts,  int accountId,  CsvImportPreview? preview,  bool importing)?  mapping,TResult Function( int count)?  done,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CsvImportChoose() when choose != null:
return choose(_that.problem);case CsvImportReading() when reading != null:
return reading();case CsvImportMapping() when mapping != null:
return mapping(_that.fileName,_that.table,_that.preset,_that.fields,_that.accounts,_that.accountId,_that.preview,_that.importing);case CsvImportDone() when done != null:
return done(_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CsvImportProblem? problem)  choose,required TResult Function()  reading,required TResult Function( String fileName,  CsvTable table,  CsvPreset preset,  List<CsvField> fields,  List<Account> accounts,  int accountId,  CsvImportPreview? preview,  bool importing)  mapping,required TResult Function( int count)  done,}) {final _that = this;
switch (_that) {
case CsvImportChoose():
return choose(_that.problem);case CsvImportReading():
return reading();case CsvImportMapping():
return mapping(_that.fileName,_that.table,_that.preset,_that.fields,_that.accounts,_that.accountId,_that.preview,_that.importing);case CsvImportDone():
return done(_that.count);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CsvImportProblem? problem)?  choose,TResult? Function()?  reading,TResult? Function( String fileName,  CsvTable table,  CsvPreset preset,  List<CsvField> fields,  List<Account> accounts,  int accountId,  CsvImportPreview? preview,  bool importing)?  mapping,TResult? Function( int count)?  done,}) {final _that = this;
switch (_that) {
case CsvImportChoose() when choose != null:
return choose(_that.problem);case CsvImportReading() when reading != null:
return reading();case CsvImportMapping() when mapping != null:
return mapping(_that.fileName,_that.table,_that.preset,_that.fields,_that.accounts,_that.accountId,_that.preview,_that.importing);case CsvImportDone() when done != null:
return done(_that.count);case _:
  return null;

}
}

}

/// @nodoc


class CsvImportChoose implements CsvImportState {
  const CsvImportChoose({this.problem});
  

 final  CsvImportProblem? problem;

/// Create a copy of CsvImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvImportChooseCopyWith<CsvImportChoose> get copyWith => _$CsvImportChooseCopyWithImpl<CsvImportChoose>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvImportChoose&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode => Object.hash(runtimeType,problem);

@override
String toString() {
  return 'CsvImportState.choose(problem: $problem)';
}


}

/// @nodoc
abstract mixin class $CsvImportChooseCopyWith<$Res> implements $CsvImportStateCopyWith<$Res> {
  factory $CsvImportChooseCopyWith(CsvImportChoose value, $Res Function(CsvImportChoose) _then) = _$CsvImportChooseCopyWithImpl;
@useResult
$Res call({
 CsvImportProblem? problem
});




}
/// @nodoc
class _$CsvImportChooseCopyWithImpl<$Res>
    implements $CsvImportChooseCopyWith<$Res> {
  _$CsvImportChooseCopyWithImpl(this._self, this._then);

  final CsvImportChoose _self;
  final $Res Function(CsvImportChoose) _then;

/// Create a copy of CsvImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? problem = freezed,}) {
  return _then(CsvImportChoose(
problem: freezed == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as CsvImportProblem?,
  ));
}


}

/// @nodoc


class CsvImportReading implements CsvImportState {
  const CsvImportReading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvImportReading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CsvImportState.reading()';
}


}




/// @nodoc


class CsvImportMapping implements CsvImportState {
  const CsvImportMapping({required this.fileName, required this.table, required this.preset, required final  List<CsvField> fields, required final  List<Account> accounts, required this.accountId, this.preview, this.importing = false}): _fields = fields,_accounts = accounts;
  

 final  String fileName;
 final  CsvTable table;
 final  CsvPreset preset;
 final  List<CsvField> _fields;
 List<CsvField> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}

/// Активные счета — для «Счёта по умолчанию».
 final  List<Account> _accounts;
/// Активные счета — для «Счёта по умолчанию».
 List<Account> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

 final  int accountId;
/// `null` — считается или не хватает даты и суммы.
 final  CsvImportPreview? preview;
@JsonKey() final  bool importing;

/// Create a copy of CsvImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvImportMappingCopyWith<CsvImportMapping> get copyWith => _$CsvImportMappingCopyWithImpl<CsvImportMapping>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvImportMapping&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.table, table) || other.table == table)&&(identical(other.preset, preset) || other.preset == preset)&&const DeepCollectionEquality().equals(other._fields, _fields)&&const DeepCollectionEquality().equals(other._accounts, _accounts)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.preview, preview) || other.preview == preview)&&(identical(other.importing, importing) || other.importing == importing));
}


@override
int get hashCode => Object.hash(runtimeType,fileName,table,preset,const DeepCollectionEquality().hash(_fields),const DeepCollectionEquality().hash(_accounts),accountId,preview,importing);

@override
String toString() {
  return 'CsvImportState.mapping(fileName: $fileName, table: $table, preset: $preset, fields: $fields, accounts: $accounts, accountId: $accountId, preview: $preview, importing: $importing)';
}


}

/// @nodoc
abstract mixin class $CsvImportMappingCopyWith<$Res> implements $CsvImportStateCopyWith<$Res> {
  factory $CsvImportMappingCopyWith(CsvImportMapping value, $Res Function(CsvImportMapping) _then) = _$CsvImportMappingCopyWithImpl;
@useResult
$Res call({
 String fileName, CsvTable table, CsvPreset preset, List<CsvField> fields, List<Account> accounts, int accountId, CsvImportPreview? preview, bool importing
});




}
/// @nodoc
class _$CsvImportMappingCopyWithImpl<$Res>
    implements $CsvImportMappingCopyWith<$Res> {
  _$CsvImportMappingCopyWithImpl(this._self, this._then);

  final CsvImportMapping _self;
  final $Res Function(CsvImportMapping) _then;

/// Create a copy of CsvImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fileName = null,Object? table = null,Object? preset = null,Object? fields = null,Object? accounts = null,Object? accountId = null,Object? preview = freezed,Object? importing = null,}) {
  return _then(CsvImportMapping(
fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,table: null == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as CsvTable,preset: null == preset ? _self.preset : preset // ignore: cast_nullable_to_non_nullable
as CsvPreset,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<CsvField>,accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as CsvImportPreview?,importing: null == importing ? _self.importing : importing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CsvImportDone implements CsvImportState {
  const CsvImportDone(this.count);
  

 final  int count;

/// Create a copy of CsvImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvImportDoneCopyWith<CsvImportDone> get copyWith => _$CsvImportDoneCopyWithImpl<CsvImportDone>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvImportDone&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,count);

@override
String toString() {
  return 'CsvImportState.done(count: $count)';
}


}

/// @nodoc
abstract mixin class $CsvImportDoneCopyWith<$Res> implements $CsvImportStateCopyWith<$Res> {
  factory $CsvImportDoneCopyWith(CsvImportDone value, $Res Function(CsvImportDone) _then) = _$CsvImportDoneCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class _$CsvImportDoneCopyWithImpl<$Res>
    implements $CsvImportDoneCopyWith<$Res> {
  _$CsvImportDoneCopyWithImpl(this._self, this._then);

  final CsvImportDone _self;
  final $Res Function(CsvImportDone) _then;

/// Create a copy of CsvImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(CsvImportDone(
null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
