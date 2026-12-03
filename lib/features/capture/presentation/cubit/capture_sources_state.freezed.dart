// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'capture_sources_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CaptureSourcesState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptureSourcesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CaptureSourcesState()';
}


}

/// @nodoc
class $CaptureSourcesStateCopyWith<$Res>  {
$CaptureSourcesStateCopyWith(CaptureSourcesState _, $Res Function(CaptureSourcesState) __);
}


/// Adds pattern-matching-related methods to [CaptureSourcesState].
extension CaptureSourcesStatePatterns on CaptureSourcesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CaptureSourcesLoading value)?  loading,TResult Function( CaptureSourcesLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CaptureSourcesLoading() when loading != null:
return loading(_that);case CaptureSourcesLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CaptureSourcesLoading value)  loading,required TResult Function( CaptureSourcesLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case CaptureSourcesLoading():
return loading(_that);case CaptureSourcesLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CaptureSourcesLoading value)?  loading,TResult? Function( CaptureSourcesLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case CaptureSourcesLoading() when loading != null:
return loading(_that);case CaptureSourcesLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Account> accounts,  Map<CaptureBankSource, int?> assigned)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CaptureSourcesLoading() when loading != null:
return loading();case CaptureSourcesLoaded() when loaded != null:
return loaded(_that.accounts,_that.assigned);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Account> accounts,  Map<CaptureBankSource, int?> assigned)  loaded,}) {final _that = this;
switch (_that) {
case CaptureSourcesLoading():
return loading();case CaptureSourcesLoaded():
return loaded(_that.accounts,_that.assigned);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Account> accounts,  Map<CaptureBankSource, int?> assigned)?  loaded,}) {final _that = this;
switch (_that) {
case CaptureSourcesLoading() when loading != null:
return loading();case CaptureSourcesLoaded() when loaded != null:
return loaded(_that.accounts,_that.assigned);case _:
  return null;

}
}

}

/// @nodoc


class CaptureSourcesLoading implements CaptureSourcesState {
  const CaptureSourcesLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptureSourcesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CaptureSourcesState.loading()';
}


}




/// @nodoc


class CaptureSourcesLoaded implements CaptureSourcesState {
  const CaptureSourcesLoaded({required final  List<Account> accounts, required final  Map<CaptureBankSource, int?> assigned}): _accounts = accounts,_assigned = assigned;
  

 final  List<Account> _accounts;
 List<Account> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

/// Банк → счёт; `null` — счёт подберётся автоматически.
 final  Map<CaptureBankSource, int?> _assigned;
/// Банк → счёт; `null` — счёт подберётся автоматически.
 Map<CaptureBankSource, int?> get assigned {
  if (_assigned is EqualUnmodifiableMapView) return _assigned;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_assigned);
}


/// Create a copy of CaptureSourcesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptureSourcesLoadedCopyWith<CaptureSourcesLoaded> get copyWith => _$CaptureSourcesLoadedCopyWithImpl<CaptureSourcesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptureSourcesLoaded&&const DeepCollectionEquality().equals(other._accounts, _accounts)&&const DeepCollectionEquality().equals(other._assigned, _assigned));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_accounts),const DeepCollectionEquality().hash(_assigned));

@override
String toString() {
  return 'CaptureSourcesState.loaded(accounts: $accounts, assigned: $assigned)';
}


}

/// @nodoc
abstract mixin class $CaptureSourcesLoadedCopyWith<$Res> implements $CaptureSourcesStateCopyWith<$Res> {
  factory $CaptureSourcesLoadedCopyWith(CaptureSourcesLoaded value, $Res Function(CaptureSourcesLoaded) _then) = _$CaptureSourcesLoadedCopyWithImpl;
@useResult
$Res call({
 List<Account> accounts, Map<CaptureBankSource, int?> assigned
});




}
/// @nodoc
class _$CaptureSourcesLoadedCopyWithImpl<$Res>
    implements $CaptureSourcesLoadedCopyWith<$Res> {
  _$CaptureSourcesLoadedCopyWithImpl(this._self, this._then);

  final CaptureSourcesLoaded _self;
  final $Res Function(CaptureSourcesLoaded) _then;

/// Create a copy of CaptureSourcesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accounts = null,Object? assigned = null,}) {
  return _then(CaptureSourcesLoaded(
accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,assigned: null == assigned ? _self._assigned : assigned // ignore: cast_nullable_to_non_nullable
as Map<CaptureBankSource, int?>,
  ));
}


}

// dart format on
