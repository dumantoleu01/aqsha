// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'table_import_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TableImportState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableImportState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TableImportState()';
}


}

/// @nodoc
class $TableImportStateCopyWith<$Res>  {
$TableImportStateCopyWith(TableImportState _, $Res Function(TableImportState) __);
}


/// Adds pattern-matching-related methods to [TableImportState].
extension TableImportStatePatterns on TableImportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TableImportChoose value)?  choose,TResult Function( TableImportReading value)?  reading,TResult Function( TableImportMapping value)?  mapping,TResult Function( TableImportDone value)?  done,TResult Function( TableImportStatement value)?  statement,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TableImportChoose() when choose != null:
return choose(_that);case TableImportReading() when reading != null:
return reading(_that);case TableImportMapping() when mapping != null:
return mapping(_that);case TableImportDone() when done != null:
return done(_that);case TableImportStatement() when statement != null:
return statement(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TableImportChoose value)  choose,required TResult Function( TableImportReading value)  reading,required TResult Function( TableImportMapping value)  mapping,required TResult Function( TableImportDone value)  done,required TResult Function( TableImportStatement value)  statement,}){
final _that = this;
switch (_that) {
case TableImportChoose():
return choose(_that);case TableImportReading():
return reading(_that);case TableImportMapping():
return mapping(_that);case TableImportDone():
return done(_that);case TableImportStatement():
return statement(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TableImportChoose value)?  choose,TResult? Function( TableImportReading value)?  reading,TResult? Function( TableImportMapping value)?  mapping,TResult? Function( TableImportDone value)?  done,TResult? Function( TableImportStatement value)?  statement,}){
final _that = this;
switch (_that) {
case TableImportChoose() when choose != null:
return choose(_that);case TableImportReading() when reading != null:
return reading(_that);case TableImportMapping() when mapping != null:
return mapping(_that);case TableImportDone() when done != null:
return done(_that);case TableImportStatement() when statement != null:
return statement(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TableImportProblem? problem)?  choose,TResult Function()?  reading,TResult Function( String fileName,  ImportTable table,  TablePreset preset,  List<TableField> fields,  List<Account> accounts,  int accountId,  TableImportPreview? preview,  bool importing)?  mapping,TResult Function( int count)?  done,TResult Function( String fileName,  Uint8List bytes)?  statement,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TableImportChoose() when choose != null:
return choose(_that.problem);case TableImportReading() when reading != null:
return reading();case TableImportMapping() when mapping != null:
return mapping(_that.fileName,_that.table,_that.preset,_that.fields,_that.accounts,_that.accountId,_that.preview,_that.importing);case TableImportDone() when done != null:
return done(_that.count);case TableImportStatement() when statement != null:
return statement(_that.fileName,_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TableImportProblem? problem)  choose,required TResult Function()  reading,required TResult Function( String fileName,  ImportTable table,  TablePreset preset,  List<TableField> fields,  List<Account> accounts,  int accountId,  TableImportPreview? preview,  bool importing)  mapping,required TResult Function( int count)  done,required TResult Function( String fileName,  Uint8List bytes)  statement,}) {final _that = this;
switch (_that) {
case TableImportChoose():
return choose(_that.problem);case TableImportReading():
return reading();case TableImportMapping():
return mapping(_that.fileName,_that.table,_that.preset,_that.fields,_that.accounts,_that.accountId,_that.preview,_that.importing);case TableImportDone():
return done(_that.count);case TableImportStatement():
return statement(_that.fileName,_that.bytes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TableImportProblem? problem)?  choose,TResult? Function()?  reading,TResult? Function( String fileName,  ImportTable table,  TablePreset preset,  List<TableField> fields,  List<Account> accounts,  int accountId,  TableImportPreview? preview,  bool importing)?  mapping,TResult? Function( int count)?  done,TResult? Function( String fileName,  Uint8List bytes)?  statement,}) {final _that = this;
switch (_that) {
case TableImportChoose() when choose != null:
return choose(_that.problem);case TableImportReading() when reading != null:
return reading();case TableImportMapping() when mapping != null:
return mapping(_that.fileName,_that.table,_that.preset,_that.fields,_that.accounts,_that.accountId,_that.preview,_that.importing);case TableImportDone() when done != null:
return done(_that.count);case TableImportStatement() when statement != null:
return statement(_that.fileName,_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class TableImportChoose implements TableImportState {
  const TableImportChoose({this.problem});
  

 final  TableImportProblem? problem;

/// Create a copy of TableImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TableImportChooseCopyWith<TableImportChoose> get copyWith => _$TableImportChooseCopyWithImpl<TableImportChoose>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableImportChoose&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode => Object.hash(runtimeType,problem);

@override
String toString() {
  return 'TableImportState.choose(problem: $problem)';
}


}

/// @nodoc
abstract mixin class $TableImportChooseCopyWith<$Res> implements $TableImportStateCopyWith<$Res> {
  factory $TableImportChooseCopyWith(TableImportChoose value, $Res Function(TableImportChoose) _then) = _$TableImportChooseCopyWithImpl;
@useResult
$Res call({
 TableImportProblem? problem
});




}
/// @nodoc
class _$TableImportChooseCopyWithImpl<$Res>
    implements $TableImportChooseCopyWith<$Res> {
  _$TableImportChooseCopyWithImpl(this._self, this._then);

  final TableImportChoose _self;
  final $Res Function(TableImportChoose) _then;

/// Create a copy of TableImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? problem = freezed,}) {
  return _then(TableImportChoose(
problem: freezed == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as TableImportProblem?,
  ));
}


}

/// @nodoc


class TableImportReading implements TableImportState {
  const TableImportReading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableImportReading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TableImportState.reading()';
}


}




/// @nodoc


class TableImportMapping implements TableImportState {
  const TableImportMapping({required this.fileName, required this.table, required this.preset, required final  List<TableField> fields, required final  List<Account> accounts, required this.accountId, this.preview, this.importing = false}): _fields = fields,_accounts = accounts;
  

 final  String fileName;
 final  ImportTable table;
 final  TablePreset preset;
 final  List<TableField> _fields;
 List<TableField> get fields {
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
 final  TableImportPreview? preview;
@JsonKey() final  bool importing;

/// Create a copy of TableImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TableImportMappingCopyWith<TableImportMapping> get copyWith => _$TableImportMappingCopyWithImpl<TableImportMapping>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableImportMapping&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.table, table) || other.table == table)&&(identical(other.preset, preset) || other.preset == preset)&&const DeepCollectionEquality().equals(other._fields, _fields)&&const DeepCollectionEquality().equals(other._accounts, _accounts)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.preview, preview) || other.preview == preview)&&(identical(other.importing, importing) || other.importing == importing));
}


@override
int get hashCode => Object.hash(runtimeType,fileName,table,preset,const DeepCollectionEquality().hash(_fields),const DeepCollectionEquality().hash(_accounts),accountId,preview,importing);

@override
String toString() {
  return 'TableImportState.mapping(fileName: $fileName, table: $table, preset: $preset, fields: $fields, accounts: $accounts, accountId: $accountId, preview: $preview, importing: $importing)';
}


}

/// @nodoc
abstract mixin class $TableImportMappingCopyWith<$Res> implements $TableImportStateCopyWith<$Res> {
  factory $TableImportMappingCopyWith(TableImportMapping value, $Res Function(TableImportMapping) _then) = _$TableImportMappingCopyWithImpl;
@useResult
$Res call({
 String fileName, ImportTable table, TablePreset preset, List<TableField> fields, List<Account> accounts, int accountId, TableImportPreview? preview, bool importing
});




}
/// @nodoc
class _$TableImportMappingCopyWithImpl<$Res>
    implements $TableImportMappingCopyWith<$Res> {
  _$TableImportMappingCopyWithImpl(this._self, this._then);

  final TableImportMapping _self;
  final $Res Function(TableImportMapping) _then;

/// Create a copy of TableImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fileName = null,Object? table = null,Object? preset = null,Object? fields = null,Object? accounts = null,Object? accountId = null,Object? preview = freezed,Object? importing = null,}) {
  return _then(TableImportMapping(
fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,table: null == table ? _self.table : table // ignore: cast_nullable_to_non_nullable
as ImportTable,preset: null == preset ? _self.preset : preset // ignore: cast_nullable_to_non_nullable
as TablePreset,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<TableField>,accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as TableImportPreview?,importing: null == importing ? _self.importing : importing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class TableImportDone implements TableImportState {
  const TableImportDone(this.count);
  

 final  int count;

/// Create a copy of TableImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TableImportDoneCopyWith<TableImportDone> get copyWith => _$TableImportDoneCopyWithImpl<TableImportDone>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableImportDone&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,count);

@override
String toString() {
  return 'TableImportState.done(count: $count)';
}


}

/// @nodoc
abstract mixin class $TableImportDoneCopyWith<$Res> implements $TableImportStateCopyWith<$Res> {
  factory $TableImportDoneCopyWith(TableImportDone value, $Res Function(TableImportDone) _then) = _$TableImportDoneCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class _$TableImportDoneCopyWithImpl<$Res>
    implements $TableImportDoneCopyWith<$Res> {
  _$TableImportDoneCopyWithImpl(this._self, this._then);

  final TableImportDone _self;
  final $Res Function(TableImportDone) _then;

/// Create a copy of TableImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(TableImportDone(
null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class TableImportStatement implements TableImportState {
  const TableImportStatement({required this.fileName, required this.bytes});
  

 final  String fileName;
 final  Uint8List bytes;

/// Create a copy of TableImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TableImportStatementCopyWith<TableImportStatement> get copyWith => _$TableImportStatementCopyWithImpl<TableImportStatement>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableImportStatement&&(identical(other.fileName, fileName) || other.fileName == fileName)&&const DeepCollectionEquality().equals(other.bytes, bytes));
}


@override
int get hashCode => Object.hash(runtimeType,fileName,const DeepCollectionEquality().hash(bytes));

@override
String toString() {
  return 'TableImportState.statement(fileName: $fileName, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $TableImportStatementCopyWith<$Res> implements $TableImportStateCopyWith<$Res> {
  factory $TableImportStatementCopyWith(TableImportStatement value, $Res Function(TableImportStatement) _then) = _$TableImportStatementCopyWithImpl;
@useResult
$Res call({
 String fileName, Uint8List bytes
});




}
/// @nodoc
class _$TableImportStatementCopyWithImpl<$Res>
    implements $TableImportStatementCopyWith<$Res> {
  _$TableImportStatementCopyWithImpl(this._self, this._then);

  final TableImportStatement _self;
  final $Res Function(TableImportStatement) _then;

/// Create a copy of TableImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fileName = null,Object? bytes = null,}) {
  return _then(TableImportStatement(
fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

// dart format on
