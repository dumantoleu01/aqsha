// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_payments_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewPaymentsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewPaymentsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewPaymentsState()';
}


}

/// @nodoc
class $NewPaymentsStateCopyWith<$Res>  {
$NewPaymentsStateCopyWith(NewPaymentsState _, $Res Function(NewPaymentsState) __);
}


/// Adds pattern-matching-related methods to [NewPaymentsState].
extension NewPaymentsStatePatterns on NewPaymentsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NewPaymentsLoading value)?  loading,TResult Function( NewPaymentsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NewPaymentsLoading() when loading != null:
return loading(_that);case NewPaymentsLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NewPaymentsLoading value)  loading,required TResult Function( NewPaymentsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case NewPaymentsLoading():
return loading(_that);case NewPaymentsLoaded():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NewPaymentsLoading value)?  loading,TResult? Function( NewPaymentsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case NewPaymentsLoading() when loading != null:
return loading(_that);case NewPaymentsLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<TransactionListItem> drafts,  List<Category> categories,  Map<int, int> usage,  DateTime? lastCapturedAt,  Map<int, int> selected)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NewPaymentsLoading() when loading != null:
return loading();case NewPaymentsLoaded() when loaded != null:
return loaded(_that.drafts,_that.categories,_that.usage,_that.lastCapturedAt,_that.selected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<TransactionListItem> drafts,  List<Category> categories,  Map<int, int> usage,  DateTime? lastCapturedAt,  Map<int, int> selected)  loaded,}) {final _that = this;
switch (_that) {
case NewPaymentsLoading():
return loading();case NewPaymentsLoaded():
return loaded(_that.drafts,_that.categories,_that.usage,_that.lastCapturedAt,_that.selected);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<TransactionListItem> drafts,  List<Category> categories,  Map<int, int> usage,  DateTime? lastCapturedAt,  Map<int, int> selected)?  loaded,}) {final _that = this;
switch (_that) {
case NewPaymentsLoading() when loading != null:
return loading();case NewPaymentsLoaded() when loaded != null:
return loaded(_that.drafts,_that.categories,_that.usage,_that.lastCapturedAt,_that.selected);case _:
  return null;

}
}

}

/// @nodoc


class NewPaymentsLoading implements NewPaymentsState {
  const NewPaymentsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewPaymentsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewPaymentsState.loading()';
}


}




/// @nodoc


class NewPaymentsLoaded implements NewPaymentsState {
  const NewPaymentsLoaded({required final  List<TransactionListItem> drafts, required final  List<Category> categories, required final  Map<int, int> usage, this.lastCapturedAt, final  Map<int, int> selected = const <int, int>{}}): _drafts = drafts,_categories = categories,_usage = usage,_selected = selected;
  

/// Черновики автозаписи, свежие сверху.
 final  List<TransactionListItem> _drafts;
/// Черновики автозаписи, свежие сверху.
 List<TransactionListItem> get drafts {
  if (_drafts is EqualUnmodifiableListView) return _drafts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_drafts);
}

/// Активные категории обоих типов.
 final  List<Category> _categories;
/// Активные категории обоих типов.
 List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

/// Сколько подтверждённых операций по категориям — для частых чипов.
 final  Map<int, int> _usage;
/// Сколько подтверждённых операций по категориям — для частых чипов.
 Map<int, int> get usage {
  if (_usage is EqualUnmodifiableMapView) return _usage;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_usage);
}

/// Дата самой свежей автозаписи (Apple Pay / пуш), `null` — не было.
 final  DateTime? lastCapturedAt;
/// Явно выбранная пользователем категория: id черновика → id категории.
 final  Map<int, int> _selected;
/// Явно выбранная пользователем категория: id черновика → id категории.
@JsonKey() Map<int, int> get selected {
  if (_selected is EqualUnmodifiableMapView) return _selected;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_selected);
}


/// Create a copy of NewPaymentsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewPaymentsLoadedCopyWith<NewPaymentsLoaded> get copyWith => _$NewPaymentsLoadedCopyWithImpl<NewPaymentsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewPaymentsLoaded&&const DeepCollectionEquality().equals(other._drafts, _drafts)&&const DeepCollectionEquality().equals(other._categories, _categories)&&const DeepCollectionEquality().equals(other._usage, _usage)&&(identical(other.lastCapturedAt, lastCapturedAt) || other.lastCapturedAt == lastCapturedAt)&&const DeepCollectionEquality().equals(other._selected, _selected));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_drafts),const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_usage),lastCapturedAt,const DeepCollectionEquality().hash(_selected));

@override
String toString() {
  return 'NewPaymentsState.loaded(drafts: $drafts, categories: $categories, usage: $usage, lastCapturedAt: $lastCapturedAt, selected: $selected)';
}


}

/// @nodoc
abstract mixin class $NewPaymentsLoadedCopyWith<$Res> implements $NewPaymentsStateCopyWith<$Res> {
  factory $NewPaymentsLoadedCopyWith(NewPaymentsLoaded value, $Res Function(NewPaymentsLoaded) _then) = _$NewPaymentsLoadedCopyWithImpl;
@useResult
$Res call({
 List<TransactionListItem> drafts, List<Category> categories, Map<int, int> usage, DateTime? lastCapturedAt, Map<int, int> selected
});




}
/// @nodoc
class _$NewPaymentsLoadedCopyWithImpl<$Res>
    implements $NewPaymentsLoadedCopyWith<$Res> {
  _$NewPaymentsLoadedCopyWithImpl(this._self, this._then);

  final NewPaymentsLoaded _self;
  final $Res Function(NewPaymentsLoaded) _then;

/// Create a copy of NewPaymentsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? drafts = null,Object? categories = null,Object? usage = null,Object? lastCapturedAt = freezed,Object? selected = null,}) {
  return _then(NewPaymentsLoaded(
drafts: null == drafts ? _self._drafts : drafts // ignore: cast_nullable_to_non_nullable
as List<TransactionListItem>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,usage: null == usage ? _self._usage : usage // ignore: cast_nullable_to_non_nullable
as Map<int, int>,lastCapturedAt: freezed == lastCapturedAt ? _self.lastCapturedAt : lastCapturedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,selected: null == selected ? _self._selected : selected // ignore: cast_nullable_to_non_nullable
as Map<int, int>,
  ));
}


}

/// @nodoc
mixin _$ConfirmedPayment {

 int get draftId; int get categoryId; int? get previousCategoryId;
/// Create a copy of ConfirmedPayment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmedPaymentCopyWith<ConfirmedPayment> get copyWith => _$ConfirmedPaymentCopyWithImpl<ConfirmedPayment>(this as ConfirmedPayment, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmedPayment&&(identical(other.draftId, draftId) || other.draftId == draftId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.previousCategoryId, previousCategoryId) || other.previousCategoryId == previousCategoryId));
}


@override
int get hashCode => Object.hash(runtimeType,draftId,categoryId,previousCategoryId);

@override
String toString() {
  return 'ConfirmedPayment(draftId: $draftId, categoryId: $categoryId, previousCategoryId: $previousCategoryId)';
}


}

/// @nodoc
abstract mixin class $ConfirmedPaymentCopyWith<$Res>  {
  factory $ConfirmedPaymentCopyWith(ConfirmedPayment value, $Res Function(ConfirmedPayment) _then) = _$ConfirmedPaymentCopyWithImpl;
@useResult
$Res call({
 int draftId, int categoryId, int? previousCategoryId
});




}
/// @nodoc
class _$ConfirmedPaymentCopyWithImpl<$Res>
    implements $ConfirmedPaymentCopyWith<$Res> {
  _$ConfirmedPaymentCopyWithImpl(this._self, this._then);

  final ConfirmedPayment _self;
  final $Res Function(ConfirmedPayment) _then;

/// Create a copy of ConfirmedPayment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? draftId = null,Object? categoryId = null,Object? previousCategoryId = freezed,}) {
  return _then(_self.copyWith(
draftId: null == draftId ? _self.draftId : draftId // ignore: cast_nullable_to_non_nullable
as int,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,previousCategoryId: freezed == previousCategoryId ? _self.previousCategoryId : previousCategoryId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfirmedPayment].
extension ConfirmedPaymentPatterns on ConfirmedPayment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfirmedPayment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfirmedPayment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfirmedPayment value)  $default,){
final _that = this;
switch (_that) {
case _ConfirmedPayment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfirmedPayment value)?  $default,){
final _that = this;
switch (_that) {
case _ConfirmedPayment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int draftId,  int categoryId,  int? previousCategoryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfirmedPayment() when $default != null:
return $default(_that.draftId,_that.categoryId,_that.previousCategoryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int draftId,  int categoryId,  int? previousCategoryId)  $default,) {final _that = this;
switch (_that) {
case _ConfirmedPayment():
return $default(_that.draftId,_that.categoryId,_that.previousCategoryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int draftId,  int categoryId,  int? previousCategoryId)?  $default,) {final _that = this;
switch (_that) {
case _ConfirmedPayment() when $default != null:
return $default(_that.draftId,_that.categoryId,_that.previousCategoryId);case _:
  return null;

}
}

}

/// @nodoc


class _ConfirmedPayment implements ConfirmedPayment {
  const _ConfirmedPayment({required this.draftId, required this.categoryId, this.previousCategoryId});
  

@override final  int draftId;
@override final  int categoryId;
@override final  int? previousCategoryId;

/// Create a copy of ConfirmedPayment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmedPaymentCopyWith<_ConfirmedPayment> get copyWith => __$ConfirmedPaymentCopyWithImpl<_ConfirmedPayment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmedPayment&&(identical(other.draftId, draftId) || other.draftId == draftId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.previousCategoryId, previousCategoryId) || other.previousCategoryId == previousCategoryId));
}


@override
int get hashCode => Object.hash(runtimeType,draftId,categoryId,previousCategoryId);

@override
String toString() {
  return 'ConfirmedPayment(draftId: $draftId, categoryId: $categoryId, previousCategoryId: $previousCategoryId)';
}


}

/// @nodoc
abstract mixin class _$ConfirmedPaymentCopyWith<$Res> implements $ConfirmedPaymentCopyWith<$Res> {
  factory _$ConfirmedPaymentCopyWith(_ConfirmedPayment value, $Res Function(_ConfirmedPayment) _then) = __$ConfirmedPaymentCopyWithImpl;
@override @useResult
$Res call({
 int draftId, int categoryId, int? previousCategoryId
});




}
/// @nodoc
class __$ConfirmedPaymentCopyWithImpl<$Res>
    implements _$ConfirmedPaymentCopyWith<$Res> {
  __$ConfirmedPaymentCopyWithImpl(this._self, this._then);

  final _ConfirmedPayment _self;
  final $Res Function(_ConfirmedPayment) _then;

/// Create a copy of ConfirmedPayment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? draftId = null,Object? categoryId = null,Object? previousCategoryId = freezed,}) {
  return _then(_ConfirmedPayment(
draftId: null == draftId ? _self.draftId : draftId // ignore: cast_nullable_to_non_nullable
as int,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,previousCategoryId: freezed == previousCategoryId ? _self.previousCategoryId : previousCategoryId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
