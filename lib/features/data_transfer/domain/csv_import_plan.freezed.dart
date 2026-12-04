// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'csv_import_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewCsvCategory {

 String get name; EntryType get type;
/// Create a copy of NewCsvCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewCsvCategoryCopyWith<NewCsvCategory> get copyWith => _$NewCsvCategoryCopyWithImpl<NewCsvCategory>(this as NewCsvCategory, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewCsvCategory&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,name,type);

@override
String toString() {
  return 'NewCsvCategory(name: $name, type: $type)';
}


}

/// @nodoc
abstract mixin class $NewCsvCategoryCopyWith<$Res>  {
  factory $NewCsvCategoryCopyWith(NewCsvCategory value, $Res Function(NewCsvCategory) _then) = _$NewCsvCategoryCopyWithImpl;
@useResult
$Res call({
 String name, EntryType type
});




}
/// @nodoc
class _$NewCsvCategoryCopyWithImpl<$Res>
    implements $NewCsvCategoryCopyWith<$Res> {
  _$NewCsvCategoryCopyWithImpl(this._self, this._then);

  final NewCsvCategory _self;
  final $Res Function(NewCsvCategory) _then;

/// Create a copy of NewCsvCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? type = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EntryType,
  ));
}

}


/// Adds pattern-matching-related methods to [NewCsvCategory].
extension NewCsvCategoryPatterns on NewCsvCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewCsvCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewCsvCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewCsvCategory value)  $default,){
final _that = this;
switch (_that) {
case _NewCsvCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewCsvCategory value)?  $default,){
final _that = this;
switch (_that) {
case _NewCsvCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  EntryType type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewCsvCategory() when $default != null:
return $default(_that.name,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  EntryType type)  $default,) {final _that = this;
switch (_that) {
case _NewCsvCategory():
return $default(_that.name,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  EntryType type)?  $default,) {final _that = this;
switch (_that) {
case _NewCsvCategory() when $default != null:
return $default(_that.name,_that.type);case _:
  return null;

}
}

}

/// @nodoc


class _NewCsvCategory implements NewCsvCategory {
  const _NewCsvCategory({required this.name, required this.type});
  

@override final  String name;
@override final  EntryType type;

/// Create a copy of NewCsvCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewCsvCategoryCopyWith<_NewCsvCategory> get copyWith => __$NewCsvCategoryCopyWithImpl<_NewCsvCategory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewCsvCategory&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,name,type);

@override
String toString() {
  return 'NewCsvCategory(name: $name, type: $type)';
}


}

/// @nodoc
abstract mixin class _$NewCsvCategoryCopyWith<$Res> implements $NewCsvCategoryCopyWith<$Res> {
  factory _$NewCsvCategoryCopyWith(_NewCsvCategory value, $Res Function(_NewCsvCategory) _then) = __$NewCsvCategoryCopyWithImpl;
@override @useResult
$Res call({
 String name, EntryType type
});




}
/// @nodoc
class __$NewCsvCategoryCopyWithImpl<$Res>
    implements _$NewCsvCategoryCopyWith<$Res> {
  __$NewCsvCategoryCopyWithImpl(this._self, this._then);

  final _NewCsvCategory _self;
  final $Res Function(_NewCsvCategory) _then;

/// Create a copy of NewCsvCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? type = null,}) {
  return _then(_NewCsvCategory(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EntryType,
  ));
}


}

/// @nodoc
mixin _$CsvImportEntry {

 CsvEntryDraft get draft; int get accountId; int? get transferAccountId; int? get categoryId;/// Индекс в [CsvImportPlan.newCategories], если категорию создаём.
 int? get newCategory;
/// Create a copy of CsvImportEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvImportEntryCopyWith<CsvImportEntry> get copyWith => _$CsvImportEntryCopyWithImpl<CsvImportEntry>(this as CsvImportEntry, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvImportEntry&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.transferAccountId, transferAccountId) || other.transferAccountId == transferAccountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.newCategory, newCategory) || other.newCategory == newCategory));
}


@override
int get hashCode => Object.hash(runtimeType,draft,accountId,transferAccountId,categoryId,newCategory);

@override
String toString() {
  return 'CsvImportEntry(draft: $draft, accountId: $accountId, transferAccountId: $transferAccountId, categoryId: $categoryId, newCategory: $newCategory)';
}


}

/// @nodoc
abstract mixin class $CsvImportEntryCopyWith<$Res>  {
  factory $CsvImportEntryCopyWith(CsvImportEntry value, $Res Function(CsvImportEntry) _then) = _$CsvImportEntryCopyWithImpl;
@useResult
$Res call({
 CsvEntryDraft draft, int accountId, int? transferAccountId, int? categoryId, int? newCategory
});


$CsvEntryDraftCopyWith<$Res> get draft;

}
/// @nodoc
class _$CsvImportEntryCopyWithImpl<$Res>
    implements $CsvImportEntryCopyWith<$Res> {
  _$CsvImportEntryCopyWithImpl(this._self, this._then);

  final CsvImportEntry _self;
  final $Res Function(CsvImportEntry) _then;

/// Create a copy of CsvImportEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = null,Object? accountId = null,Object? transferAccountId = freezed,Object? categoryId = freezed,Object? newCategory = freezed,}) {
  return _then(_self.copyWith(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as CsvEntryDraft,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,transferAccountId: freezed == transferAccountId ? _self.transferAccountId : transferAccountId // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,newCategory: freezed == newCategory ? _self.newCategory : newCategory // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CsvImportEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CsvEntryDraftCopyWith<$Res> get draft {
  
  return $CsvEntryDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [CsvImportEntry].
extension CsvImportEntryPatterns on CsvImportEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvImportEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvImportEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvImportEntry value)  $default,){
final _that = this;
switch (_that) {
case _CsvImportEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvImportEntry value)?  $default,){
final _that = this;
switch (_that) {
case _CsvImportEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CsvEntryDraft draft,  int accountId,  int? transferAccountId,  int? categoryId,  int? newCategory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvImportEntry() when $default != null:
return $default(_that.draft,_that.accountId,_that.transferAccountId,_that.categoryId,_that.newCategory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CsvEntryDraft draft,  int accountId,  int? transferAccountId,  int? categoryId,  int? newCategory)  $default,) {final _that = this;
switch (_that) {
case _CsvImportEntry():
return $default(_that.draft,_that.accountId,_that.transferAccountId,_that.categoryId,_that.newCategory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CsvEntryDraft draft,  int accountId,  int? transferAccountId,  int? categoryId,  int? newCategory)?  $default,) {final _that = this;
switch (_that) {
case _CsvImportEntry() when $default != null:
return $default(_that.draft,_that.accountId,_that.transferAccountId,_that.categoryId,_that.newCategory);case _:
  return null;

}
}

}

/// @nodoc


class _CsvImportEntry implements CsvImportEntry {
  const _CsvImportEntry({required this.draft, required this.accountId, this.transferAccountId, this.categoryId, this.newCategory});
  

@override final  CsvEntryDraft draft;
@override final  int accountId;
@override final  int? transferAccountId;
@override final  int? categoryId;
/// Индекс в [CsvImportPlan.newCategories], если категорию создаём.
@override final  int? newCategory;

/// Create a copy of CsvImportEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvImportEntryCopyWith<_CsvImportEntry> get copyWith => __$CsvImportEntryCopyWithImpl<_CsvImportEntry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvImportEntry&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.transferAccountId, transferAccountId) || other.transferAccountId == transferAccountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.newCategory, newCategory) || other.newCategory == newCategory));
}


@override
int get hashCode => Object.hash(runtimeType,draft,accountId,transferAccountId,categoryId,newCategory);

@override
String toString() {
  return 'CsvImportEntry(draft: $draft, accountId: $accountId, transferAccountId: $transferAccountId, categoryId: $categoryId, newCategory: $newCategory)';
}


}

/// @nodoc
abstract mixin class _$CsvImportEntryCopyWith<$Res> implements $CsvImportEntryCopyWith<$Res> {
  factory _$CsvImportEntryCopyWith(_CsvImportEntry value, $Res Function(_CsvImportEntry) _then) = __$CsvImportEntryCopyWithImpl;
@override @useResult
$Res call({
 CsvEntryDraft draft, int accountId, int? transferAccountId, int? categoryId, int? newCategory
});


@override $CsvEntryDraftCopyWith<$Res> get draft;

}
/// @nodoc
class __$CsvImportEntryCopyWithImpl<$Res>
    implements _$CsvImportEntryCopyWith<$Res> {
  __$CsvImportEntryCopyWithImpl(this._self, this._then);

  final _CsvImportEntry _self;
  final $Res Function(_CsvImportEntry) _then;

/// Create a copy of CsvImportEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? accountId = null,Object? transferAccountId = freezed,Object? categoryId = freezed,Object? newCategory = freezed,}) {
  return _then(_CsvImportEntry(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as CsvEntryDraft,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,transferAccountId: freezed == transferAccountId ? _self.transferAccountId : transferAccountId // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,newCategory: freezed == newCategory ? _self.newCategory : newCategory // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CsvImportEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CsvEntryDraftCopyWith<$Res> get draft {
  
  return $CsvEntryDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc
mixin _$CsvImportPlan {

 List<CsvImportEntry> get entries; List<NewCsvCategory> get newCategories; Map<CsvSkipReason, int> get skipped;
/// Create a copy of CsvImportPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvImportPlanCopyWith<CsvImportPlan> get copyWith => _$CsvImportPlanCopyWithImpl<CsvImportPlan>(this as CsvImportPlan, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvImportPlan&&const DeepCollectionEquality().equals(other.entries, entries)&&const DeepCollectionEquality().equals(other.newCategories, newCategories)&&const DeepCollectionEquality().equals(other.skipped, skipped));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(entries),const DeepCollectionEquality().hash(newCategories),const DeepCollectionEquality().hash(skipped));

@override
String toString() {
  return 'CsvImportPlan(entries: $entries, newCategories: $newCategories, skipped: $skipped)';
}


}

/// @nodoc
abstract mixin class $CsvImportPlanCopyWith<$Res>  {
  factory $CsvImportPlanCopyWith(CsvImportPlan value, $Res Function(CsvImportPlan) _then) = _$CsvImportPlanCopyWithImpl;
@useResult
$Res call({
 List<CsvImportEntry> entries, List<NewCsvCategory> newCategories, Map<CsvSkipReason, int> skipped
});




}
/// @nodoc
class _$CsvImportPlanCopyWithImpl<$Res>
    implements $CsvImportPlanCopyWith<$Res> {
  _$CsvImportPlanCopyWithImpl(this._self, this._then);

  final CsvImportPlan _self;
  final $Res Function(CsvImportPlan) _then;

/// Create a copy of CsvImportPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,Object? newCategories = null,Object? skipped = null,}) {
  return _then(_self.copyWith(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<CsvImportEntry>,newCategories: null == newCategories ? _self.newCategories : newCategories // ignore: cast_nullable_to_non_nullable
as List<NewCsvCategory>,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as Map<CsvSkipReason, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvImportPlan].
extension CsvImportPlanPatterns on CsvImportPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvImportPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvImportPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvImportPlan value)  $default,){
final _that = this;
switch (_that) {
case _CsvImportPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvImportPlan value)?  $default,){
final _that = this;
switch (_that) {
case _CsvImportPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CsvImportEntry> entries,  List<NewCsvCategory> newCategories,  Map<CsvSkipReason, int> skipped)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvImportPlan() when $default != null:
return $default(_that.entries,_that.newCategories,_that.skipped);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CsvImportEntry> entries,  List<NewCsvCategory> newCategories,  Map<CsvSkipReason, int> skipped)  $default,) {final _that = this;
switch (_that) {
case _CsvImportPlan():
return $default(_that.entries,_that.newCategories,_that.skipped);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CsvImportEntry> entries,  List<NewCsvCategory> newCategories,  Map<CsvSkipReason, int> skipped)?  $default,) {final _that = this;
switch (_that) {
case _CsvImportPlan() when $default != null:
return $default(_that.entries,_that.newCategories,_that.skipped);case _:
  return null;

}
}

}

/// @nodoc


class _CsvImportPlan implements CsvImportPlan {
  const _CsvImportPlan({required final  List<CsvImportEntry> entries, required final  List<NewCsvCategory> newCategories, required final  Map<CsvSkipReason, int> skipped}): _entries = entries,_newCategories = newCategories,_skipped = skipped;
  

 final  List<CsvImportEntry> _entries;
@override List<CsvImportEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

 final  List<NewCsvCategory> _newCategories;
@override List<NewCsvCategory> get newCategories {
  if (_newCategories is EqualUnmodifiableListView) return _newCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_newCategories);
}

 final  Map<CsvSkipReason, int> _skipped;
@override Map<CsvSkipReason, int> get skipped {
  if (_skipped is EqualUnmodifiableMapView) return _skipped;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_skipped);
}


/// Create a copy of CsvImportPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvImportPlanCopyWith<_CsvImportPlan> get copyWith => __$CsvImportPlanCopyWithImpl<_CsvImportPlan>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvImportPlan&&const DeepCollectionEquality().equals(other._entries, _entries)&&const DeepCollectionEquality().equals(other._newCategories, _newCategories)&&const DeepCollectionEquality().equals(other._skipped, _skipped));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries),const DeepCollectionEquality().hash(_newCategories),const DeepCollectionEquality().hash(_skipped));

@override
String toString() {
  return 'CsvImportPlan(entries: $entries, newCategories: $newCategories, skipped: $skipped)';
}


}

/// @nodoc
abstract mixin class _$CsvImportPlanCopyWith<$Res> implements $CsvImportPlanCopyWith<$Res> {
  factory _$CsvImportPlanCopyWith(_CsvImportPlan value, $Res Function(_CsvImportPlan) _then) = __$CsvImportPlanCopyWithImpl;
@override @useResult
$Res call({
 List<CsvImportEntry> entries, List<NewCsvCategory> newCategories, Map<CsvSkipReason, int> skipped
});




}
/// @nodoc
class __$CsvImportPlanCopyWithImpl<$Res>
    implements _$CsvImportPlanCopyWith<$Res> {
  __$CsvImportPlanCopyWithImpl(this._self, this._then);

  final _CsvImportPlan _self;
  final $Res Function(_CsvImportPlan) _then;

/// Create a copy of CsvImportPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,Object? newCategories = null,Object? skipped = null,}) {
  return _then(_CsvImportPlan(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<CsvImportEntry>,newCategories: null == newCategories ? _self._newCategories : newCategories // ignore: cast_nullable_to_non_nullable
as List<NewCsvCategory>,skipped: null == skipped ? _self._skipped : skipped // ignore: cast_nullable_to_non_nullable
as Map<CsvSkipReason, int>,
  ));
}


}

// dart format on
