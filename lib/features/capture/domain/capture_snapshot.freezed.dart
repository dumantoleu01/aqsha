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
 String get theme;/// Стиль Aqsha (`AppSkin.name`: tun / dala / pop / classic).
 String get skin;/// Цвета стиля для окошка — светлые и тёмные.
 SnapshotPalette get palette; List<SnapshotCategory> get categories; List<SnapshotKey> get rules; List<SnapshotKey> get keywords;
/// Create a copy of CaptureSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptureSnapshotCopyWith<CaptureSnapshot> get copyWith => _$CaptureSnapshotCopyWithImpl<CaptureSnapshot>(this as CaptureSnapshot, _$identity);

  /// Serializes this CaptureSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptureSnapshot&&(identical(other.version, version) || other.version == version)&&(identical(other.lang, lang) || other.lang == lang)&&(identical(other.popupMode, popupMode) || other.popupMode == popupMode)&&(identical(other.showRecordedToast, showRecordedToast) || other.showRecordedToast == showRecordedToast)&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.skin, skin) || other.skin == skin)&&(identical(other.palette, palette) || other.palette == palette)&&const DeepCollectionEquality().equals(other.categories, categories)&&const DeepCollectionEquality().equals(other.rules, rules)&&const DeepCollectionEquality().equals(other.keywords, keywords));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,lang,popupMode,showRecordedToast,theme,skin,palette,const DeepCollectionEquality().hash(categories),const DeepCollectionEquality().hash(rules),const DeepCollectionEquality().hash(keywords));

@override
String toString() {
  return 'CaptureSnapshot(version: $version, lang: $lang, popupMode: $popupMode, showRecordedToast: $showRecordedToast, theme: $theme, skin: $skin, palette: $palette, categories: $categories, rules: $rules, keywords: $keywords)';
}


}

/// @nodoc
abstract mixin class $CaptureSnapshotCopyWith<$Res>  {
  factory $CaptureSnapshotCopyWith(CaptureSnapshot value, $Res Function(CaptureSnapshot) _then) = _$CaptureSnapshotCopyWithImpl;
@useResult
$Res call({
 int version, String lang, CapturePopupMode popupMode, bool showRecordedToast, String theme, String skin, SnapshotPalette palette, List<SnapshotCategory> categories, List<SnapshotKey> rules, List<SnapshotKey> keywords
});


$SnapshotPaletteCopyWith<$Res> get palette;

}
/// @nodoc
class _$CaptureSnapshotCopyWithImpl<$Res>
    implements $CaptureSnapshotCopyWith<$Res> {
  _$CaptureSnapshotCopyWithImpl(this._self, this._then);

  final CaptureSnapshot _self;
  final $Res Function(CaptureSnapshot) _then;

/// Create a copy of CaptureSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? lang = null,Object? popupMode = null,Object? showRecordedToast = null,Object? theme = null,Object? skin = null,Object? palette = null,Object? categories = null,Object? rules = null,Object? keywords = null,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,lang: null == lang ? _self.lang : lang // ignore: cast_nullable_to_non_nullable
as String,popupMode: null == popupMode ? _self.popupMode : popupMode // ignore: cast_nullable_to_non_nullable
as CapturePopupMode,showRecordedToast: null == showRecordedToast ? _self.showRecordedToast : showRecordedToast // ignore: cast_nullable_to_non_nullable
as bool,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,skin: null == skin ? _self.skin : skin // ignore: cast_nullable_to_non_nullable
as String,palette: null == palette ? _self.palette : palette // ignore: cast_nullable_to_non_nullable
as SnapshotPalette,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<SnapshotCategory>,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<SnapshotKey>,keywords: null == keywords ? _self.keywords : keywords // ignore: cast_nullable_to_non_nullable
as List<SnapshotKey>,
  ));
}
/// Create a copy of CaptureSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SnapshotPaletteCopyWith<$Res> get palette {
  
  return $SnapshotPaletteCopyWith<$Res>(_self.palette, (value) {
    return _then(_self.copyWith(palette: value));
  });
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  String lang,  CapturePopupMode popupMode,  bool showRecordedToast,  String theme,  String skin,  SnapshotPalette palette,  List<SnapshotCategory> categories,  List<SnapshotKey> rules,  List<SnapshotKey> keywords)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptureSnapshot() when $default != null:
return $default(_that.version,_that.lang,_that.popupMode,_that.showRecordedToast,_that.theme,_that.skin,_that.palette,_that.categories,_that.rules,_that.keywords);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  String lang,  CapturePopupMode popupMode,  bool showRecordedToast,  String theme,  String skin,  SnapshotPalette palette,  List<SnapshotCategory> categories,  List<SnapshotKey> rules,  List<SnapshotKey> keywords)  $default,) {final _that = this;
switch (_that) {
case _CaptureSnapshot():
return $default(_that.version,_that.lang,_that.popupMode,_that.showRecordedToast,_that.theme,_that.skin,_that.palette,_that.categories,_that.rules,_that.keywords);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  String lang,  CapturePopupMode popupMode,  bool showRecordedToast,  String theme,  String skin,  SnapshotPalette palette,  List<SnapshotCategory> categories,  List<SnapshotKey> rules,  List<SnapshotKey> keywords)?  $default,) {final _that = this;
switch (_that) {
case _CaptureSnapshot() when $default != null:
return $default(_that.version,_that.lang,_that.popupMode,_that.showRecordedToast,_that.theme,_that.skin,_that.palette,_that.categories,_that.rules,_that.keywords);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CaptureSnapshot implements CaptureSnapshot {
  const _CaptureSnapshot({this.version = CaptureSnapshot.formatVersion, required this.lang, required this.popupMode, required this.showRecordedToast, this.theme = 'system', required this.skin, required this.palette, required final  List<SnapshotCategory> categories, required final  List<SnapshotKey> rules, required final  List<SnapshotKey> keywords}): _categories = categories,_rules = rules,_keywords = keywords;
  factory _CaptureSnapshot.fromJson(Map<String, dynamic> json) => _$CaptureSnapshotFromJson(json);

@override@JsonKey() final  int version;
@override final  String lang;
@override final  CapturePopupMode popupMode;
@override final  bool showRecordedToast;
/// Тема Aqsha (`system` / `light` / `dark`): окошко рисуется в ней же.
@override@JsonKey() final  String theme;
/// Стиль Aqsha (`AppSkin.name`: tun / dala / pop / classic).
@override final  String skin;
/// Цвета стиля для окошка — светлые и тёмные.
@override final  SnapshotPalette palette;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptureSnapshot&&(identical(other.version, version) || other.version == version)&&(identical(other.lang, lang) || other.lang == lang)&&(identical(other.popupMode, popupMode) || other.popupMode == popupMode)&&(identical(other.showRecordedToast, showRecordedToast) || other.showRecordedToast == showRecordedToast)&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.skin, skin) || other.skin == skin)&&(identical(other.palette, palette) || other.palette == palette)&&const DeepCollectionEquality().equals(other._categories, _categories)&&const DeepCollectionEquality().equals(other._rules, _rules)&&const DeepCollectionEquality().equals(other._keywords, _keywords));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,lang,popupMode,showRecordedToast,theme,skin,palette,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_rules),const DeepCollectionEquality().hash(_keywords));

@override
String toString() {
  return 'CaptureSnapshot(version: $version, lang: $lang, popupMode: $popupMode, showRecordedToast: $showRecordedToast, theme: $theme, skin: $skin, palette: $palette, categories: $categories, rules: $rules, keywords: $keywords)';
}


}

/// @nodoc
abstract mixin class _$CaptureSnapshotCopyWith<$Res> implements $CaptureSnapshotCopyWith<$Res> {
  factory _$CaptureSnapshotCopyWith(_CaptureSnapshot value, $Res Function(_CaptureSnapshot) _then) = __$CaptureSnapshotCopyWithImpl;
@override @useResult
$Res call({
 int version, String lang, CapturePopupMode popupMode, bool showRecordedToast, String theme, String skin, SnapshotPalette palette, List<SnapshotCategory> categories, List<SnapshotKey> rules, List<SnapshotKey> keywords
});


@override $SnapshotPaletteCopyWith<$Res> get palette;

}
/// @nodoc
class __$CaptureSnapshotCopyWithImpl<$Res>
    implements _$CaptureSnapshotCopyWith<$Res> {
  __$CaptureSnapshotCopyWithImpl(this._self, this._then);

  final _CaptureSnapshot _self;
  final $Res Function(_CaptureSnapshot) _then;

/// Create a copy of CaptureSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? lang = null,Object? popupMode = null,Object? showRecordedToast = null,Object? theme = null,Object? skin = null,Object? palette = null,Object? categories = null,Object? rules = null,Object? keywords = null,}) {
  return _then(_CaptureSnapshot(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,lang: null == lang ? _self.lang : lang // ignore: cast_nullable_to_non_nullable
as String,popupMode: null == popupMode ? _self.popupMode : popupMode // ignore: cast_nullable_to_non_nullable
as CapturePopupMode,showRecordedToast: null == showRecordedToast ? _self.showRecordedToast : showRecordedToast // ignore: cast_nullable_to_non_nullable
as bool,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,skin: null == skin ? _self.skin : skin // ignore: cast_nullable_to_non_nullable
as String,palette: null == palette ? _self.palette : palette // ignore: cast_nullable_to_non_nullable
as SnapshotPalette,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<SnapshotCategory>,rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<SnapshotKey>,keywords: null == keywords ? _self._keywords : keywords // ignore: cast_nullable_to_non_nullable
as List<SnapshotKey>,
  ));
}

/// Create a copy of CaptureSnapshot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SnapshotPaletteCopyWith<$Res> get palette {
  
  return $SnapshotPaletteCopyWith<$Res>(_self.palette, (value) {
    return _then(_self.copyWith(palette: value));
  });
}
}


/// @nodoc
mixin _$SnapshotPalette {

 SnapshotColors get light; SnapshotColors get dark;
/// Create a copy of SnapshotPalette
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SnapshotPaletteCopyWith<SnapshotPalette> get copyWith => _$SnapshotPaletteCopyWithImpl<SnapshotPalette>(this as SnapshotPalette, _$identity);

  /// Serializes this SnapshotPalette to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SnapshotPalette&&(identical(other.light, light) || other.light == light)&&(identical(other.dark, dark) || other.dark == dark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,light,dark);

@override
String toString() {
  return 'SnapshotPalette(light: $light, dark: $dark)';
}


}

/// @nodoc
abstract mixin class $SnapshotPaletteCopyWith<$Res>  {
  factory $SnapshotPaletteCopyWith(SnapshotPalette value, $Res Function(SnapshotPalette) _then) = _$SnapshotPaletteCopyWithImpl;
@useResult
$Res call({
 SnapshotColors light, SnapshotColors dark
});


$SnapshotColorsCopyWith<$Res> get light;$SnapshotColorsCopyWith<$Res> get dark;

}
/// @nodoc
class _$SnapshotPaletteCopyWithImpl<$Res>
    implements $SnapshotPaletteCopyWith<$Res> {
  _$SnapshotPaletteCopyWithImpl(this._self, this._then);

  final SnapshotPalette _self;
  final $Res Function(SnapshotPalette) _then;

/// Create a copy of SnapshotPalette
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? light = null,Object? dark = null,}) {
  return _then(_self.copyWith(
light: null == light ? _self.light : light // ignore: cast_nullable_to_non_nullable
as SnapshotColors,dark: null == dark ? _self.dark : dark // ignore: cast_nullable_to_non_nullable
as SnapshotColors,
  ));
}
/// Create a copy of SnapshotPalette
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SnapshotColorsCopyWith<$Res> get light {
  
  return $SnapshotColorsCopyWith<$Res>(_self.light, (value) {
    return _then(_self.copyWith(light: value));
  });
}/// Create a copy of SnapshotPalette
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SnapshotColorsCopyWith<$Res> get dark {
  
  return $SnapshotColorsCopyWith<$Res>(_self.dark, (value) {
    return _then(_self.copyWith(dark: value));
  });
}
}


/// Adds pattern-matching-related methods to [SnapshotPalette].
extension SnapshotPalettePatterns on SnapshotPalette {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SnapshotPalette value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SnapshotPalette() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SnapshotPalette value)  $default,){
final _that = this;
switch (_that) {
case _SnapshotPalette():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SnapshotPalette value)?  $default,){
final _that = this;
switch (_that) {
case _SnapshotPalette() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SnapshotColors light,  SnapshotColors dark)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SnapshotPalette() when $default != null:
return $default(_that.light,_that.dark);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SnapshotColors light,  SnapshotColors dark)  $default,) {final _that = this;
switch (_that) {
case _SnapshotPalette():
return $default(_that.light,_that.dark);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SnapshotColors light,  SnapshotColors dark)?  $default,) {final _that = this;
switch (_that) {
case _SnapshotPalette() when $default != null:
return $default(_that.light,_that.dark);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _SnapshotPalette implements SnapshotPalette {
  const _SnapshotPalette({required this.light, required this.dark});
  factory _SnapshotPalette.fromJson(Map<String, dynamic> json) => _$SnapshotPaletteFromJson(json);

@override final  SnapshotColors light;
@override final  SnapshotColors dark;

/// Create a copy of SnapshotPalette
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SnapshotPaletteCopyWith<_SnapshotPalette> get copyWith => __$SnapshotPaletteCopyWithImpl<_SnapshotPalette>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SnapshotPaletteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SnapshotPalette&&(identical(other.light, light) || other.light == light)&&(identical(other.dark, dark) || other.dark == dark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,light,dark);

@override
String toString() {
  return 'SnapshotPalette(light: $light, dark: $dark)';
}


}

/// @nodoc
abstract mixin class _$SnapshotPaletteCopyWith<$Res> implements $SnapshotPaletteCopyWith<$Res> {
  factory _$SnapshotPaletteCopyWith(_SnapshotPalette value, $Res Function(_SnapshotPalette) _then) = __$SnapshotPaletteCopyWithImpl;
@override @useResult
$Res call({
 SnapshotColors light, SnapshotColors dark
});


@override $SnapshotColorsCopyWith<$Res> get light;@override $SnapshotColorsCopyWith<$Res> get dark;

}
/// @nodoc
class __$SnapshotPaletteCopyWithImpl<$Res>
    implements _$SnapshotPaletteCopyWith<$Res> {
  __$SnapshotPaletteCopyWithImpl(this._self, this._then);

  final _SnapshotPalette _self;
  final $Res Function(_SnapshotPalette) _then;

/// Create a copy of SnapshotPalette
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? light = null,Object? dark = null,}) {
  return _then(_SnapshotPalette(
light: null == light ? _self.light : light // ignore: cast_nullable_to_non_nullable
as SnapshotColors,dark: null == dark ? _self.dark : dark // ignore: cast_nullable_to_non_nullable
as SnapshotColors,
  ));
}

/// Create a copy of SnapshotPalette
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SnapshotColorsCopyWith<$Res> get light {
  
  return $SnapshotColorsCopyWith<$Res>(_self.light, (value) {
    return _then(_self.copyWith(light: value));
  });
}/// Create a copy of SnapshotPalette
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SnapshotColorsCopyWith<$Res> get dark {
  
  return $SnapshotColorsCopyWith<$Res>(_self.dark, (value) {
    return _then(_self.copyWith(dark: value));
  });
}
}


/// @nodoc
mixin _$SnapshotColors {

 int get surface; int get ink; int get muted; int get accent; int get accentContainer; int get onAccentContainer;
/// Create a copy of SnapshotColors
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SnapshotColorsCopyWith<SnapshotColors> get copyWith => _$SnapshotColorsCopyWithImpl<SnapshotColors>(this as SnapshotColors, _$identity);

  /// Serializes this SnapshotColors to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SnapshotColors&&(identical(other.surface, surface) || other.surface == surface)&&(identical(other.ink, ink) || other.ink == ink)&&(identical(other.muted, muted) || other.muted == muted)&&(identical(other.accent, accent) || other.accent == accent)&&(identical(other.accentContainer, accentContainer) || other.accentContainer == accentContainer)&&(identical(other.onAccentContainer, onAccentContainer) || other.onAccentContainer == onAccentContainer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,surface,ink,muted,accent,accentContainer,onAccentContainer);

@override
String toString() {
  return 'SnapshotColors(surface: $surface, ink: $ink, muted: $muted, accent: $accent, accentContainer: $accentContainer, onAccentContainer: $onAccentContainer)';
}


}

/// @nodoc
abstract mixin class $SnapshotColorsCopyWith<$Res>  {
  factory $SnapshotColorsCopyWith(SnapshotColors value, $Res Function(SnapshotColors) _then) = _$SnapshotColorsCopyWithImpl;
@useResult
$Res call({
 int surface, int ink, int muted, int accent, int accentContainer, int onAccentContainer
});




}
/// @nodoc
class _$SnapshotColorsCopyWithImpl<$Res>
    implements $SnapshotColorsCopyWith<$Res> {
  _$SnapshotColorsCopyWithImpl(this._self, this._then);

  final SnapshotColors _self;
  final $Res Function(SnapshotColors) _then;

/// Create a copy of SnapshotColors
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? surface = null,Object? ink = null,Object? muted = null,Object? accent = null,Object? accentContainer = null,Object? onAccentContainer = null,}) {
  return _then(_self.copyWith(
surface: null == surface ? _self.surface : surface // ignore: cast_nullable_to_non_nullable
as int,ink: null == ink ? _self.ink : ink // ignore: cast_nullable_to_non_nullable
as int,muted: null == muted ? _self.muted : muted // ignore: cast_nullable_to_non_nullable
as int,accent: null == accent ? _self.accent : accent // ignore: cast_nullable_to_non_nullable
as int,accentContainer: null == accentContainer ? _self.accentContainer : accentContainer // ignore: cast_nullable_to_non_nullable
as int,onAccentContainer: null == onAccentContainer ? _self.onAccentContainer : onAccentContainer // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SnapshotColors].
extension SnapshotColorsPatterns on SnapshotColors {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SnapshotColors value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SnapshotColors() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SnapshotColors value)  $default,){
final _that = this;
switch (_that) {
case _SnapshotColors():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SnapshotColors value)?  $default,){
final _that = this;
switch (_that) {
case _SnapshotColors() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int surface,  int ink,  int muted,  int accent,  int accentContainer,  int onAccentContainer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SnapshotColors() when $default != null:
return $default(_that.surface,_that.ink,_that.muted,_that.accent,_that.accentContainer,_that.onAccentContainer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int surface,  int ink,  int muted,  int accent,  int accentContainer,  int onAccentContainer)  $default,) {final _that = this;
switch (_that) {
case _SnapshotColors():
return $default(_that.surface,_that.ink,_that.muted,_that.accent,_that.accentContainer,_that.onAccentContainer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int surface,  int ink,  int muted,  int accent,  int accentContainer,  int onAccentContainer)?  $default,) {final _that = this;
switch (_that) {
case _SnapshotColors() when $default != null:
return $default(_that.surface,_that.ink,_that.muted,_that.accent,_that.accentContainer,_that.onAccentContainer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SnapshotColors implements SnapshotColors {
  const _SnapshotColors({required this.surface, required this.ink, required this.muted, required this.accent, required this.accentContainer, required this.onAccentContainer});
  factory _SnapshotColors.fromJson(Map<String, dynamic> json) => _$SnapshotColorsFromJson(json);

@override final  int surface;
@override final  int ink;
@override final  int muted;
@override final  int accent;
@override final  int accentContainer;
@override final  int onAccentContainer;

/// Create a copy of SnapshotColors
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SnapshotColorsCopyWith<_SnapshotColors> get copyWith => __$SnapshotColorsCopyWithImpl<_SnapshotColors>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SnapshotColorsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SnapshotColors&&(identical(other.surface, surface) || other.surface == surface)&&(identical(other.ink, ink) || other.ink == ink)&&(identical(other.muted, muted) || other.muted == muted)&&(identical(other.accent, accent) || other.accent == accent)&&(identical(other.accentContainer, accentContainer) || other.accentContainer == accentContainer)&&(identical(other.onAccentContainer, onAccentContainer) || other.onAccentContainer == onAccentContainer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,surface,ink,muted,accent,accentContainer,onAccentContainer);

@override
String toString() {
  return 'SnapshotColors(surface: $surface, ink: $ink, muted: $muted, accent: $accent, accentContainer: $accentContainer, onAccentContainer: $onAccentContainer)';
}


}

/// @nodoc
abstract mixin class _$SnapshotColorsCopyWith<$Res> implements $SnapshotColorsCopyWith<$Res> {
  factory _$SnapshotColorsCopyWith(_SnapshotColors value, $Res Function(_SnapshotColors) _then) = __$SnapshotColorsCopyWithImpl;
@override @useResult
$Res call({
 int surface, int ink, int muted, int accent, int accentContainer, int onAccentContainer
});




}
/// @nodoc
class __$SnapshotColorsCopyWithImpl<$Res>
    implements _$SnapshotColorsCopyWith<$Res> {
  __$SnapshotColorsCopyWithImpl(this._self, this._then);

  final _SnapshotColors _self;
  final $Res Function(_SnapshotColors) _then;

/// Create a copy of SnapshotColors
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? surface = null,Object? ink = null,Object? muted = null,Object? accent = null,Object? accentContainer = null,Object? onAccentContainer = null,}) {
  return _then(_SnapshotColors(
surface: null == surface ? _self.surface : surface // ignore: cast_nullable_to_non_nullable
as int,ink: null == ink ? _self.ink : ink // ignore: cast_nullable_to_non_nullable
as int,muted: null == muted ? _self.muted : muted // ignore: cast_nullable_to_non_nullable
as int,accent: null == accent ? _self.accent : accent // ignore: cast_nullable_to_non_nullable
as int,accentContainer: null == accentContainer ? _self.accentContainer : accentContainer // ignore: cast_nullable_to_non_nullable
as int,onAccentContainer: null == onAccentContainer ? _self.onAccentContainer : onAccentContainer // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SnapshotCategory {

 int get id; String get name; String get symbol;/// Цвет в стиле снимка для светлой темы (ARGB).
 int get color;/// Тот же цвет для тёмной темы.
 int get colorDark; int get usage;
/// Create a copy of SnapshotCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SnapshotCategoryCopyWith<SnapshotCategory> get copyWith => _$SnapshotCategoryCopyWithImpl<SnapshotCategory>(this as SnapshotCategory, _$identity);

  /// Serializes this SnapshotCategory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SnapshotCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.color, color) || other.color == color)&&(identical(other.colorDark, colorDark) || other.colorDark == colorDark)&&(identical(other.usage, usage) || other.usage == usage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,symbol,color,colorDark,usage);

@override
String toString() {
  return 'SnapshotCategory(id: $id, name: $name, symbol: $symbol, color: $color, colorDark: $colorDark, usage: $usage)';
}


}

/// @nodoc
abstract mixin class $SnapshotCategoryCopyWith<$Res>  {
  factory $SnapshotCategoryCopyWith(SnapshotCategory value, $Res Function(SnapshotCategory) _then) = _$SnapshotCategoryCopyWithImpl;
@useResult
$Res call({
 int id, String name, String symbol, int color, int colorDark, int usage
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? symbol = null,Object? color = null,Object? colorDark = null,Object? usage = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,colorDark: null == colorDark ? _self.colorDark : colorDark // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String symbol,  int color,  int colorDark,  int usage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SnapshotCategory() when $default != null:
return $default(_that.id,_that.name,_that.symbol,_that.color,_that.colorDark,_that.usage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String symbol,  int color,  int colorDark,  int usage)  $default,) {final _that = this;
switch (_that) {
case _SnapshotCategory():
return $default(_that.id,_that.name,_that.symbol,_that.color,_that.colorDark,_that.usage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String symbol,  int color,  int colorDark,  int usage)?  $default,) {final _that = this;
switch (_that) {
case _SnapshotCategory() when $default != null:
return $default(_that.id,_that.name,_that.symbol,_that.color,_that.colorDark,_that.usage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SnapshotCategory implements SnapshotCategory {
  const _SnapshotCategory({required this.id, required this.name, required this.symbol, required this.color, required this.colorDark, required this.usage});
  factory _SnapshotCategory.fromJson(Map<String, dynamic> json) => _$SnapshotCategoryFromJson(json);

@override final  int id;
@override final  String name;
@override final  String symbol;
/// Цвет в стиле снимка для светлой темы (ARGB).
@override final  int color;
/// Тот же цвет для тёмной темы.
@override final  int colorDark;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SnapshotCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.color, color) || other.color == color)&&(identical(other.colorDark, colorDark) || other.colorDark == colorDark)&&(identical(other.usage, usage) || other.usage == usage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,symbol,color,colorDark,usage);

@override
String toString() {
  return 'SnapshotCategory(id: $id, name: $name, symbol: $symbol, color: $color, colorDark: $colorDark, usage: $usage)';
}


}

/// @nodoc
abstract mixin class _$SnapshotCategoryCopyWith<$Res> implements $SnapshotCategoryCopyWith<$Res> {
  factory _$SnapshotCategoryCopyWith(_SnapshotCategory value, $Res Function(_SnapshotCategory) _then) = __$SnapshotCategoryCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String symbol, int color, int colorDark, int usage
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? symbol = null,Object? color = null,Object? colorDark = null,Object? usage = null,}) {
  return _then(_SnapshotCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,colorDark: null == colorDark ? _self.colorDark : colorDark // ignore: cast_nullable_to_non_nullable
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
