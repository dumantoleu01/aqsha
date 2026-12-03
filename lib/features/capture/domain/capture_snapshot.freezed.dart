// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'capture_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CaptureSnapshot {

 int get version; String get lang; CapturePopupMode get popupMode; bool get showRecordedToast;/// Тема Aqsha (`system` / `light` / `dark`): окошко рисуется в ней же.
 String get theme; List<SnapshotCategory> get categories; List<SnapshotKey> get rules; List<SnapshotKey> get keywords;
/// Create a copy of CaptureSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptureSnapshotCopyWith<CaptureSnapshot> get copyWith => _$CaptureSnapshotCopyWithImpl<CaptureSnapshot>(this as CaptureSnapshot, _$identity);

  /// Serializes this CaptureSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptureSnapshot&&(identical(other.version, version) || other.version == version)&&(identical(other.lang, lang) || other.lang == lang)&&(identical(other.popupMode, popupMode) || other.popupMode == popupMode)&&(identical(other.showRecordedToast, showRecordedToast) || other.showRecordedToast == showRecordedToast)&&(identical(other.theme, theme) || other.theme == theme)&&const DeepCollectionEquality().equals(other.categories, categories)&&const DeepCollectionEquality().equals(other.rules, rules)&&const DeepCollectionEquality().equals(other.keywords, keywords));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,lang,popupMode,showRecordedToast,theme,const DeepCollectionEquality().hash(categories),const DeepCollectionEquality().hash(rules),const DeepCollectionEquality().hash(keywords));

@override
String toString() {
  return 'CaptureSnapshot(version: $version, lang: $lang, popupMode: $popupMode, showRecordedToast: $showRecordedToast, theme: $theme, categories: $categories, rules: $rules, keywords: $keywords)';
}


}

/// @nodoc
abstract mixin class $CaptureSnapshotCopyWith<$Res>  {
  factory $CaptureSnapshotCopyWith(CaptureSnapshot value, $Res Function(CaptureSnapshot) _then) = _$CaptureSnapshotCopyWithImpl;
@useResult
$Res call({
 int version, String lang, CapturePopupMode popupMode, bool showRecordedToast, String theme, List<SnapshotCategory> categories, List<SnapshotKey> rules, List<SnapshotKey> keywords
});




}
/// @nodoc
class _$CaptureSnapshotCopyWithImpl<$Res>
    implements $CaptureSnapshotCopyWith<$Res> {
  _$CaptureSnapshotCopyWithImpl(this._self, this._then);

  final CaptureSnapshot _self;
  final $Res Function(CaptureSnapshot) _then;

/// Create a copy of CaptureSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? lang = null,Object? popupMode = null,Object? showRecordedToast = null,Object? theme = null,Object? categories = null,Object? rules = null,Object? keywords = null,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,lang: null == lang ? _self.lang : lang // ignore: cast_nullable_to_non_nullable
as String,popupMode: null == popupMode ? _self.popupMode : popupMode // ignore: cast_nullable_to_non_nullable
as CapturePopupMode,showRecordedToast: null == showRecordedToast ? _self.showRecordedToast : showRecordedToast // ignore: cast_nullable_to_non_nullable
as bool,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<SnapshotCategory>,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<SnapshotKey>,keywords: null == keywords ? _self.keywords : keywords // ignore: cast_nullable_to_non_nullable
as List<SnapshotKey>,
  ));
}

}


/// Adds pattern-matching-related methods to [CaptureSnapshot].
extension CaptureSnapshotPatterns on CaptureSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CaptureSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CaptureSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CaptureSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _CaptureSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CaptureSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _CaptureSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  String lang,  CapturePopupMode popupMode,  bool showRecordedToast,  String theme,  List<SnapshotCategory> categories,  List<SnapshotKey> rules,  List<SnapshotKey> keywords)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptureSnapshot() when $default != null:
return $default(_that.version,_that.lang,_that.popupMode,_that.showRecordedToast,_that.theme,_that.categories,_that.rules,_that.keywords);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  String lang,  CapturePopupMode popupMode,  bool showRecordedToast,  String theme,  List<SnapshotCategory> categories,  List<SnapshotKey> rules,  List<SnapshotKey> keywords)  $default,) {final _that = this;
switch (_that) {
case _CaptureSnapshot():
return $default(_that.version,_that.lang,_that.popupMode,_that.showRecordedToast,_that.theme,_that.categories,_that.rules,_that.keywords);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  String lang,  CapturePopupMode popupMode,  bool showRecordedToast,  String theme,  List<SnapshotCategory> categories,  List<SnapshotKey> rules,  List<SnapshotKey> keywords)?  $default,) {final _that = this;
switch (_that) {
case _CaptureSnapshot() when $default != null:
return $default(_that.version,_that.lang,_that.popupMode,_that.showRecordedToast,_that.theme,_that.categories,_that.rules,_that.keywords);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CaptureSnapshot implements CaptureSnapshot {
  const _CaptureSnapshot({this.version = CaptureSnapshot.formatVersion, required this.lang, required this.popupMode, required this.showRecordedToast, this.theme = 'system', required final  List<SnapshotCategory> categories, required final  List<SnapshotKey> rules, required final  List<SnapshotKey> keywords}): _categories = categories,_rules = rules,_keywords = keywords;
  factory _CaptureSnapshot.fromJson(Map<String, dynamic> json) => _$CaptureSnapshotFromJson(json);

@override@JsonKey() final  int version;
@override final  String lang;
@override final  CapturePopupMode popupMode;
@override final  bool showRecordedToast;
/// Тема Aqsha (`system` / `light` / `dark`): окошко рисуется в ней же.
@override@JsonKey() final  String theme;
 final  List<SnapshotCategory> _categories;
@override List<SnapshotCategory> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

 final  List<SnapshotKey> _rules;
@override List<SnapshotKey> get rules {
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rules);
}

 final  List<SnapshotKey> _keywords;
@override List<SnapshotKey> get keywords {
  if (_keywords is EqualUnmodifiableListView) return _keywords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keywords);
}


/// Create a copy of CaptureSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptureSnapshotCopyWith<_CaptureSnapshot> get copyWith => __$CaptureSnapshotCopyWithImpl<_CaptureSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CaptureSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptureSnapshot&&(identical(other.version, version) || other.version == version)&&(identical(other.lang, lang) || other.lang == lang)&&(identical(other.popupMode, popupMode) || other.popupMode == popupMode)&&(identical(other.showRecordedToast, showRecordedToast) || other.showRecordedToast == showRecordedToast)&&(identical(other.theme, theme) || other.theme == theme)&&const DeepCollectionEquality().equals(other._categories, _categories)&&const DeepCollectionEquality().equals(other._rules, _rules)&&const DeepCollectionEquality().equals(other._keywords, _keywords));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,lang,popupMode,showRecordedToast,theme,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_rules),const DeepCollectionEquality().hash(_keywords));

@override
String toString() {
  return 'CaptureSnapshot(version: $version, lang: $lang, popupMode: $popupMode, showRecordedToast: $showRecordedToast, theme: $theme, categories: $categories, rules: $rules, keywords: $keywords)';
}


}

/// @nodoc
abstract mixin class _$CaptureSnapshotCopyWith<$Res> implements $CaptureSnapshotCopyWith<$Res> {
  factory _$CaptureSnapshotCopyWith(_CaptureSnapshot value, $Res Function(_CaptureSnapshot) _then) = __$CaptureSnapshotCopyWithImpl;
@override @useResult
$Res call({
 int version, String lang, CapturePopupMode popupMode, bool showRecordedToast, String theme, List<SnapshotCategory> categories, List<SnapshotKey> rules, List<SnapshotKey> keywords
});




}
/// @nodoc
class __$CaptureSnapshotCopyWithImpl<$Res>
    implements _$CaptureSnapshotCopyWith<$Res> {
  __$CaptureSnapshotCopyWithImpl(this._self, this._then);

  final _CaptureSnapshot _self;
  final $Res Function(_CaptureSnapshot) _then;

/// Create a copy of CaptureSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? lang = null,Object? popupMode = null,Object? showRecordedToast = null,Object? theme = null,Object? categories = null,Object? rules = null,Object? keywords = null,}) {
  return _then(_CaptureSnapshot(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,lang: null == lang ? _self.lang : lang // ignore: cast_nullable_to_non_nullable
as String,popupMode: null == popupMode ? _self.popupMode : popupMode // ignore: cast_nullable_to_non_nullable
as CapturePopupMode,showRecordedToast: null == showRecordedToast ? _self.showRecordedToast : showRecordedToast // ignore: cast_nullable_to_non_nullable
as bool,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<SnapshotCategory>,rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<SnapshotKey>,keywords: null == keywords ? _self._keywords : keywords // ignore: cast_nullable_to_non_nullable
as List<SnapshotKey>,
  ));
}


}


/// @nodoc
mixin _$SnapshotCategory {

 int get id; String get name; String get symbol; int get color; int get usage;
/// Create a copy of SnapshotCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SnapshotCategoryCopyWith<SnapshotCategory> get copyWith => _$SnapshotCategoryCopyWithImpl<SnapshotCategory>(this as SnapshotCategory, _$identity);

  /// Serializes this SnapshotCategory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SnapshotCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.color, color) || other.color == color)&&(identical(other.usage, usage) || other.usage == usage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,symbol,color,usage);

@override
String toString() {
  return 'SnapshotCategory(id: $id, name: $name, symbol: $symbol, color: $color, usage: $usage)';
}


}

/// @nodoc
abstract mixin class $SnapshotCategoryCopyWith<$Res>  {
  factory $SnapshotCategoryCopyWith(SnapshotCategory value, $Res Function(SnapshotCategory) _then) = _$SnapshotCategoryCopyWithImpl;
@useResult
$Res call({
 int id, String name, String symbol, int color, int usage
});




}
/// @nodoc
class _$SnapshotCategoryCopyWithImpl<$Res>
    implements $SnapshotCategoryCopyWith<$Res> {
  _$SnapshotCategoryCopyWithImpl(this._self, this._then);

  final SnapshotCategory _self;
  final $Res Function(SnapshotCategory) _then;

/// Create a copy of SnapshotCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? symbol = null,Object? color = null,Object? usage = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,usage: null == usage ? _self.usage : usage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SnapshotCategory].
extension SnapshotCategoryPatterns on SnapshotCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SnapshotCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SnapshotCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SnapshotCategory value)  $default,){
final _that = this;
switch (_that) {
case _SnapshotCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SnapshotCategory value)?  $default,){
final _that = this;
switch (_that) {
case _SnapshotCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String symbol,  int color,  int usage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SnapshotCategory() when $default != null:
return $default(_that.id,_that.name,_that.symbol,_that.color,_that.usage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String symbol,  int color,  int usage)  $default,) {final _that = this;
switch (_that) {
case _SnapshotCategory():
return $default(_that.id,_that.name,_that.symbol,_that.color,_that.usage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String symbol,  int color,  int usage)?  $default,) {final _that = this;
switch (_that) {
case _SnapshotCategory() when $default != null:
return $default(_that.id,_that.name,_that.symbol,_that.color,_that.usage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SnapshotCategory implements SnapshotCategory {
  const _SnapshotCategory({required this.id, required this.name, required this.symbol, required this.color, required this.usage});
  factory _SnapshotCategory.fromJson(Map<String, dynamic> json) => _$SnapshotCategoryFromJson(json);

@override final  int id;
@override final  String name;
@override final  String symbol;
@override final  int color;
@override final  int usage;

/// Create a copy of SnapshotCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SnapshotCategoryCopyWith<_SnapshotCategory> get copyWith => __$SnapshotCategoryCopyWithImpl<_SnapshotCategory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SnapshotCategoryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SnapshotCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.color, color) || other.color == color)&&(identical(other.usage, usage) || other.usage == usage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,symbol,color,usage);

@override
String toString() {
  return 'SnapshotCategory(id: $id, name: $name, symbol: $symbol, color: $color, usage: $usage)';
}


}

/// @nodoc
abstract mixin class _$SnapshotCategoryCopyWith<$Res> implements $SnapshotCategoryCopyWith<$Res> {
  factory _$SnapshotCategoryCopyWith(_SnapshotCategory value, $Res Function(_SnapshotCategory) _then) = __$SnapshotCategoryCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String symbol, int color, int usage
});




}
/// @nodoc
class __$SnapshotCategoryCopyWithImpl<$Res>
    implements _$SnapshotCategoryCopyWith<$Res> {
  __$SnapshotCategoryCopyWithImpl(this._self, this._then);

  final _SnapshotCategory _self;
  final $Res Function(_SnapshotCategory) _then;

/// Create a copy of SnapshotCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? symbol = null,Object? color = null,Object? usage = null,}) {
  return _then(_SnapshotCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,usage: null == usage ? _self.usage : usage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SnapshotKey {

 String get key; int get categoryId;
/// Create a copy of SnapshotKey
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SnapshotKeyCopyWith<SnapshotKey> get copyWith => _$SnapshotKeyCopyWithImpl<SnapshotKey>(this as SnapshotKey, _$identity);

  /// Serializes this SnapshotKey to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SnapshotKey&&(identical(other.key, key) || other.key == key)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,categoryId);

@override
String toString() {
  return 'SnapshotKey(key: $key, categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class $SnapshotKeyCopyWith<$Res>  {
  factory $SnapshotKeyCopyWith(SnapshotKey value, $Res Function(SnapshotKey) _then) = _$SnapshotKeyCopyWithImpl;
@useResult
$Res call({
 String key, int categoryId
});




}
/// @nodoc
class _$SnapshotKeyCopyWithImpl<$Res>
    implements $SnapshotKeyCopyWith<$Res> {
  _$SnapshotKeyCopyWithImpl(this._self, this._then);

  final SnapshotKey _self;
  final $Res Function(SnapshotKey) _then;

/// Create a copy of SnapshotKey
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? categoryId = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SnapshotKey].
extension SnapshotKeyPatterns on SnapshotKey {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SnapshotKey value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SnapshotKey() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SnapshotKey value)  $default,){
final _that = this;
switch (_that) {
case _SnapshotKey():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SnapshotKey value)?  $default,){
final _that = this;
switch (_that) {
case _SnapshotKey() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  int categoryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SnapshotKey() when $default != null:
return $default(_that.key,_that.categoryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  int categoryId)  $default,) {final _that = this;
switch (_that) {
case _SnapshotKey():
return $default(_that.key,_that.categoryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  int categoryId)?  $default,) {final _that = this;
switch (_that) {
case _SnapshotKey() when $default != null:
return $default(_that.key,_that.categoryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SnapshotKey implements SnapshotKey {
  const _SnapshotKey({required this.key, required this.categoryId});
  factory _SnapshotKey.fromJson(Map<String, dynamic> json) => _$SnapshotKeyFromJson(json);

@override final  String key;
@override final  int categoryId;

/// Create a copy of SnapshotKey
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SnapshotKeyCopyWith<_SnapshotKey> get copyWith => __$SnapshotKeyCopyWithImpl<_SnapshotKey>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SnapshotKeyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SnapshotKey&&(identical(other.key, key) || other.key == key)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,categoryId);

@override
String toString() {
  return 'SnapshotKey(key: $key, categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class _$SnapshotKeyCopyWith<$Res> implements $SnapshotKeyCopyWith<$Res> {
  factory _$SnapshotKeyCopyWith(_SnapshotKey value, $Res Function(_SnapshotKey) _then) = __$SnapshotKeyCopyWithImpl;
@override @useResult
$Res call({
 String key, int categoryId
});




}
/// @nodoc
class __$SnapshotKeyCopyWithImpl<$Res>
    implements _$SnapshotKeyCopyWith<$Res> {
  __$SnapshotKeyCopyWithImpl(this._self, this._then);

  final _SnapshotKey _self;
  final $Res Function(_SnapshotKey) _then;

/// Create a copy of SnapshotKey
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? categoryId = null,}) {
  return _then(_SnapshotKey(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
