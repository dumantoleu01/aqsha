// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'table_import_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewTableCategory {

 String get name; EntryType get type;
/// Create a copy of NewTableCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewTableCategoryCopyWith<NewTableCategory> get copyWith => _$NewTableCategoryCopyWithImpl<NewTableCategory>(this as NewTableCategory, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewTableCategory&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,name,type);

@override
String toString() {
  return 'NewTableCategory(name: $name, type: $type)';
}


}

/// @nodoc
abstract mixin class $NewTableCategoryCopyWith<$Res>  {
  factory $NewTableCategoryCopyWith(NewTableCategory value, $Res Function(NewTableCategory) _then) = _$NewTableCategoryCopyWithImpl;
@useResult
$Res call({
 String name, EntryType type
});




}
/// @nodoc
class _$NewTableCategoryCopyWithImpl<$Res>
    implements $NewTableCategoryCopyWith<$Res> {
  _$NewTableCategoryCopyWithImpl(this._self, this._then);

  final NewTableCategory _self;
  final $Res Function(NewTableCategory) _then;

/// Create a copy of NewTableCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? type = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EntryType,
  ));
}

}


/// Adds pattern-matching-related methods to [NewTableCategory].
extension NewTableCategoryPatterns on NewTableCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewTableCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewTableCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewTableCategory value)  $default,){
final _that = this;
switch (_that) {
case _NewTableCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewTableCategory value)?  $default,){
final _that = this;
switch (_that) {
case _NewTableCategory() when $default != null:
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
case _NewTableCategory() when $default != null:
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
case _NewTableCategory():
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
case _NewTableCategory() when $default != null:
return $default(_that.name,_that.type);case _:
  return null;

}
}

}

/// @nodoc


class _NewTableCategory implements NewTableCategory {
  const _NewTableCategory({required this.name, required this.type});
  

@override final  String name;
@override final  EntryType type;

/// Create a copy of NewTableCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewTableCategoryCopyWith<_NewTableCategory> get copyWith => __$NewTableCategoryCopyWithImpl<_NewTableCategory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewTableCategory&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,name,type);

@override
String toString() {
  return 'NewTableCategory(name: $name, type: $type)';
}


}

/// @nodoc
abstract mixin class _$NewTableCategoryCopyWith<$Res> implements $NewTableCategoryCopyWith<$Res> {
  factory _$NewTableCategoryCopyWith(_NewTableCategory value, $Res Function(_NewTableCategory) _then) = __$NewTableCategoryCopyWithImpl;
@override @useResult
$Res call({
 String name, EntryType type
});




}
/// @nodoc
class __$NewTableCategoryCopyWithImpl<$Res>
    implements _$NewTableCategoryCopyWith<$Res> {
  __$NewTableCategoryCopyWithImpl(this._self, this._then);

  final _NewTableCategory _self;
  final $Res Function(_NewTableCategory) _then;

/// Create a copy of NewTableCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? type = null,}) {
  return _then(_NewTableCategory(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EntryType,
  ));
}


}

/// @nodoc
mixin _$TableImportEntry {

 TableEntryDraft get draft; int get accountId; int? get transferAccountId; int? get categoryId;/// Индекс в [TableImportPlan.newCategories], если категорию создаём.
 int? get newCategory;
/// Create a copy of TableImportEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TableImportEntryCopyWith<TableImportEntry> get copyWith => _$TableImportEntryCopyWithImpl<TableImportEntry>(this as TableImportEntry, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableImportEntry&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.transferAccountId, transferAccountId) || other.transferAccountId == transferAccountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.newCategory, newCategory) || other.newCategory == newCategory));
}


@override
int get hashCode => Object.hash(runtimeType,draft,accountId,transferAccountId,categoryId,newCategory);

@override
String toString() {
  return 'TableImportEntry(draft: $draft, accountId: $accountId, transferAccountId: $transferAccountId, categoryId: $categoryId, newCategory: $newCategory)';
}


}

/// @nodoc
abstract mixin class $TableImportEntryCopyWith<$Res>  {
  factory $TableImportEntryCopyWith(TableImportEntry value, $Res Function(TableImportEntry) _then) = _$TableImportEntryCopyWithImpl;
@useResult
$Res call({
 TableEntryDraft draft, int accountId, int? transferAccountId, int? categoryId, int? newCategory
});


$TableEntryDraftCopyWith<$Res> get draft;

}
/// @nodoc
class _$TableImportEntryCopyWithImpl<$Res>
    implements $TableImportEntryCopyWith<$Res> {
  _$TableImportEntryCopyWithImpl(this._self, this._then);

  final TableImportEntry _self;
  final $Res Function(TableImportEntry) _then;

/// Create a copy of TableImportEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draft = null,Object? accountId = null,Object? transferAccountId = freezed,Object? categoryId = freezed,Object? newCategory = freezed,}) {
  return _then(_self.copyWith(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as TableEntryDraft,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,transferAccountId: freezed == transferAccountId ? _self.transferAccountId : transferAccountId // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,newCategory: freezed == newCategory ? _self.newCategory : newCategory // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of TableImportEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TableEntryDraftCopyWith<$Res> get draft {
  
  return $TableEntryDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [TableImportEntry].
extension TableImportEntryPatterns on TableImportEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TableImportEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TableImportEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TableImportEntry value)  $default,){
final _that = this;
switch (_that) {
case _TableImportEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TableImportEntry value)?  $default,){
final _that = this;
switch (_that) {
case _TableImportEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TableEntryDraft draft,  int accountId,  int? transferAccountId,  int? categoryId,  int? newCategory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TableImportEntry() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TableEntryDraft draft,  int accountId,  int? transferAccountId,  int? categoryId,  int? newCategory)  $default,) {final _that = this;
switch (_that) {
case _TableImportEntry():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TableEntryDraft draft,  int accountId,  int? transferAccountId,  int? categoryId,  int? newCategory)?  $default,) {final _that = this;
switch (_that) {
case _TableImportEntry() when $default != null:
return $default(_that.draft,_that.accountId,_that.transferAccountId,_that.categoryId,_that.newCategory);case _:
  return null;

}
}

}

/// @nodoc


class _TableImportEntry implements TableImportEntry {
  const _TableImportEntry({required this.draft, required this.accountId, this.transferAccountId, this.categoryId, this.newCategory});
  

@override final  TableEntryDraft draft;
@override final  int accountId;
@override final  int? transferAccountId;
@override final  int? categoryId;
/// Индекс в [TableImportPlan.newCategories], если категорию создаём.
@override final  int? newCategory;

/// Create a copy of TableImportEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TableImportEntryCopyWith<_TableImportEntry> get copyWith => __$TableImportEntryCopyWithImpl<_TableImportEntry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TableImportEntry&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.transferAccountId, transferAccountId) || other.transferAccountId == transferAccountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.newCategory, newCategory) || other.newCategory == newCategory));
}


@override
int get hashCode => Object.hash(runtimeType,draft,accountId,transferAccountId,categoryId,newCategory);

@override
String toString() {
  return 'TableImportEntry(draft: $draft, accountId: $accountId, transferAccountId: $transferAccountId, categoryId: $categoryId, newCategory: $newCategory)';
}


}

/// @nodoc
abstract mixin class _$TableImportEntryCopyWith<$Res> implements $TableImportEntryCopyWith<$Res> {
  factory _$TableImportEntryCopyWith(_TableImportEntry value, $Res Function(_TableImportEntry) _then) = __$TableImportEntryCopyWithImpl;
@override @useResult
$Res call({
 TableEntryDraft draft, int accountId, int? transferAccountId, int? categoryId, int? newCategory
});


@override $TableEntryDraftCopyWith<$Res> get draft;

}
/// @nodoc
class __$TableImportEntryCopyWithImpl<$Res>
    implements _$TableImportEntryCopyWith<$Res> {
  __$TableImportEntryCopyWithImpl(this._self, this._then);

  final _TableImportEntry _self;
  final $Res Function(_TableImportEntry) _then;

/// Create a copy of TableImportEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? accountId = null,Object? transferAccountId = freezed,Object? categoryId = freezed,Object? newCategory = freezed,}) {
  return _then(_TableImportEntry(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as TableEntryDraft,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,transferAccountId: freezed == transferAccountId ? _self.transferAccountId : transferAccountId // ignore: cast_nullable_to_non_nullable
as int?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,newCategory: freezed == newCategory ? _self.newCategory : newCategory // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of TableImportEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TableEntryDraftCopyWith<$Res> get draft {
  
  return $TableEntryDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc
mixin _$TableImportPlan {

 List<TableImportEntry> get entries; List<NewTableCategory> get newCategories; Map<TableSkipReason, int> get skipped;
/// Create a copy of TableImportPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TableImportPlanCopyWith<TableImportPlan> get copyWith => _$TableImportPlanCopyWithImpl<TableImportPlan>(this as TableImportPlan, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableImportPlan&&const DeepCollectionEquality().equals(other.entries, entries)&&const DeepCollectionEquality().equals(other.newCategories, newCategories)&&const DeepCollectionEquality().equals(other.skipped, skipped));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(entries),const DeepCollectionEquality().hash(newCategories),const DeepCollectionEquality().hash(skipped));

@override
String toString() {
  return 'TableImportPlan(entries: $entries, newCategories: $newCategories, skipped: $skipped)';
}


}

/// @nodoc
abstract mixin class $TableImportPlanCopyWith<$Res>  {
  factory $TableImportPlanCopyWith(TableImportPlan value, $Res Function(TableImportPlan) _then) = _$TableImportPlanCopyWithImpl;
@useResult
$Res call({
 List<TableImportEntry> entries, List<NewTableCategory> newCategories, Map<TableSkipReason, int> skipped
});




}
/// @nodoc
class _$TableImportPlanCopyWithImpl<$Res>
    implements $TableImportPlanCopyWith<$Res> {
  _$TableImportPlanCopyWithImpl(this._self, this._then);

  final TableImportPlan _self;
  final $Res Function(TableImportPlan) _then;

/// Create a copy of TableImportPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,Object? newCategories = null,Object? skipped = null,}) {
  return _then(_self.copyWith(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<TableImportEntry>,newCategories: null == newCategories ? _self.newCategories : newCategories // ignore: cast_nullable_to_non_nullable
as List<NewTableCategory>,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as Map<TableSkipReason, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [TableImportPlan].
extension TableImportPlanPatterns on TableImportPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TableImportPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TableImportPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TableImportPlan value)  $default,){
final _that = this;
switch (_that) {
case _TableImportPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TableImportPlan value)?  $default,){
final _that = this;
switch (_that) {
case _TableImportPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TableImportEntry> entries,  List<NewTableCategory> newCategories,  Map<TableSkipReason, int> skipped)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TableImportPlan() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TableImportEntry> entries,  List<NewTableCategory> newCategories,  Map<TableSkipReason, int> skipped)  $default,) {final _that = this;
switch (_that) {
case _TableImportPlan():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TableImportEntry> entries,  List<NewTableCategory> newCategories,  Map<TableSkipReason, int> skipped)?  $default,) {final _that = this;
switch (_that) {
case _TableImportPlan() when $default != null:
return $default(_that.entries,_that.newCategories,_that.skipped);case _:
  return null;

}
}

}

/// @nodoc


class _TableImportPlan implements TableImportPlan {
  const _TableImportPlan({required final  List<TableImportEntry> entries, required final  List<NewTableCategory> newCategories, required final  Map<TableSkipReason, int> skipped}): _entries = entries,_newCategories = newCategories,_skipped = skipped;
  

 final  List<TableImportEntry> _entries;
@override List<TableImportEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

 final  List<NewTableCategory> _newCategories;
@override List<NewTableCategory> get newCategories {
  if (_newCategories is EqualUnmodifiableListView) return _newCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_newCategories);
}

 final  Map<TableSkipReason, int> _skipped;
@override Map<TableSkipReason, int> get skipped {
  if (_skipped is EqualUnmodifiableMapView) return _skipped;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_skipped);
}


/// Create a copy of TableImportPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TableImportPlanCopyWith<_TableImportPlan> get copyWith => __$TableImportPlanCopyWithImpl<_TableImportPlan>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TableImportPlan&&const DeepCollectionEquality().equals(other._entries, _entries)&&const DeepCollectionEquality().equals(other._newCategories, _newCategories)&&const DeepCollectionEquality().equals(other._skipped, _skipped));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries),const DeepCollectionEquality().hash(_newCategories),const DeepCollectionEquality().hash(_skipped));

@override
String toString() {
  return 'TableImportPlan(entries: $entries, newCategories: $newCategories, skipped: $skipped)';
}


}

/// @nodoc
abstract mixin class _$TableImportPlanCopyWith<$Res> implements $TableImportPlanCopyWith<$Res> {
  factory _$TableImportPlanCopyWith(_TableImportPlan value, $Res Function(_TableImportPlan) _then) = __$TableImportPlanCopyWithImpl;
@override @useResult
$Res call({
 List<TableImportEntry> entries, List<NewTableCategory> newCategories, Map<TableSkipReason, int> skipped
});




}
/// @nodoc
class __$TableImportPlanCopyWithImpl<$Res>
    implements _$TableImportPlanCopyWith<$Res> {
  __$TableImportPlanCopyWithImpl(this._self, this._then);

  final _TableImportPlan _self;
  final $Res Function(_TableImportPlan) _then;

/// Create a copy of TableImportPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,Object? newCategories = null,Object? skipped = null,}) {
  return _then(_TableImportPlan(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<TableImportEntry>,newCategories: null == newCategories ? _self._newCategories : newCategories // ignore: cast_nullable_to_non_nullable
as List<NewTableCategory>,skipped: null == skipped ? _self._skipped : skipped // ignore: cast_nullable_to_non_nullable
as Map<TableSkipReason, int>,
  ));
}


}

// dart format on
