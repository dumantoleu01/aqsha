// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionFormState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TransactionFormState()';
}


}

/// @nodoc
class $TransactionFormStateCopyWith<$Res>  {
$TransactionFormStateCopyWith(TransactionFormState _, $Res Function(TransactionFormState) __);
}


/// Adds pattern-matching-related methods to [TransactionFormState].
extension TransactionFormStatePatterns on TransactionFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransactionFormLoading value)?  loading,TResult Function( TransactionFormNotFound value)?  notFound,TResult Function( TransactionFormReady value)?  ready,TResult Function( TransactionFormDone value)?  done,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionFormLoading() when loading != null:
return loading(_that);case TransactionFormNotFound() when notFound != null:
return notFound(_that);case TransactionFormReady() when ready != null:
return ready(_that);case TransactionFormDone() when done != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransactionFormLoading value)  loading,required TResult Function( TransactionFormNotFound value)  notFound,required TResult Function( TransactionFormReady value)  ready,required TResult Function( TransactionFormDone value)  done,}){
final _that = this;
switch (_that) {
case TransactionFormLoading():
return loading(_that);case TransactionFormNotFound():
return notFound(_that);case TransactionFormReady():
return ready(_that);case TransactionFormDone():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransactionFormLoading value)?  loading,TResult? Function( TransactionFormNotFound value)?  notFound,TResult? Function( TransactionFormReady value)?  ready,TResult? Function( TransactionFormDone value)?  done,}){
final _that = this;
switch (_that) {
case TransactionFormLoading() when loading != null:
return loading(_that);case TransactionFormNotFound() when notFound != null:
return notFound(_that);case TransactionFormReady() when ready != null:
return ready(_that);case TransactionFormDone() when done != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  notFound,TResult Function( TransactionInput input,  List<Account> accounts,  List<Category> categories,  Transaction? original,  TransactionInputError? error,  bool saving)?  ready,TResult Function( SavedEntry? saved)?  done,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionFormLoading() when loading != null:
return loading();case TransactionFormNotFound() when notFound != null:
return notFound();case TransactionFormReady() when ready != null:
return ready(_that.input,_that.accounts,_that.categories,_that.original,_that.error,_that.saving);case TransactionFormDone() when done != null:
return done(_that.saved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  notFound,required TResult Function( TransactionInput input,  List<Account> accounts,  List<Category> categories,  Transaction? original,  TransactionInputError? error,  bool saving)  ready,required TResult Function( SavedEntry? saved)  done,}) {final _that = this;
switch (_that) {
case TransactionFormLoading():
return loading();case TransactionFormNotFound():
return notFound();case TransactionFormReady():
return ready(_that.input,_that.accounts,_that.categories,_that.original,_that.error,_that.saving);case TransactionFormDone():
return done(_that.saved);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  notFound,TResult? Function( TransactionInput input,  List<Account> accounts,  List<Category> categories,  Transaction? original,  TransactionInputError? error,  bool saving)?  ready,TResult? Function( SavedEntry? saved)?  done,}) {final _that = this;
switch (_that) {
case TransactionFormLoading() when loading != null:
return loading();case TransactionFormNotFound() when notFound != null:
return notFound();case TransactionFormReady() when ready != null:
return ready(_that.input,_that.accounts,_that.categories,_that.original,_that.error,_that.saving);case TransactionFormDone() when done != null:
return done(_that.saved);case _:
  return null;

}
}

}

/// @nodoc


class TransactionFormLoading implements TransactionFormState {
  const TransactionFormLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TransactionFormState.loading()';
}


}




/// @nodoc


class TransactionFormNotFound implements TransactionFormState {
  const TransactionFormNotFound();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TransactionFormState.notFound()';
}


}




/// @nodoc


class TransactionFormReady implements TransactionFormState {
  const TransactionFormReady({required this.input, required final  List<Account> accounts, required final  List<Category> categories, this.original, this.error, this.saving = false}): _accounts = accounts,_categories = categories;
  

 final  TransactionInput input;
/// Счета для выбора: активные + архивные, если на них эта операция.
 final  List<Account> _accounts;
/// Счета для выбора: активные + архивные, если на них эта операция.
 List<Account> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

/// Категории обоих типов: активные + архивная категория операции.
 final  List<Category> _categories;
/// Категории обоих типов: активные + архивная категория операции.
 List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

/// Операция на правке; `null` — новая.
 final  Transaction? original;
 final  TransactionInputError? error;
@JsonKey() final  bool saving;

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormReadyCopyWith<TransactionFormReady> get copyWith => _$TransactionFormReadyCopyWithImpl<TransactionFormReady>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormReady&&(identical(other.input, input) || other.input == input)&&const DeepCollectionEquality().equals(other._accounts, _accounts)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.original, original) || other.original == original)&&(identical(other.error, error) || other.error == error)&&(identical(other.saving, saving) || other.saving == saving));
}


@override
int get hashCode => Object.hash(runtimeType,input,const DeepCollectionEquality().hash(_accounts),const DeepCollectionEquality().hash(_categories),original,error,saving);

@override
String toString() {
  return 'TransactionFormState.ready(input: $input, accounts: $accounts, categories: $categories, original: $original, error: $error, saving: $saving)';
}


}

/// @nodoc
abstract mixin class $TransactionFormReadyCopyWith<$Res> implements $TransactionFormStateCopyWith<$Res> {
  factory $TransactionFormReadyCopyWith(TransactionFormReady value, $Res Function(TransactionFormReady) _then) = _$TransactionFormReadyCopyWithImpl;
@useResult
$Res call({
 TransactionInput input, List<Account> accounts, List<Category> categories, Transaction? original, TransactionInputError? error, bool saving
});


$TransactionInputCopyWith<$Res> get input;$TransactionCopyWith<$Res>? get original;

}
/// @nodoc
class _$TransactionFormReadyCopyWithImpl<$Res>
    implements $TransactionFormReadyCopyWith<$Res> {
  _$TransactionFormReadyCopyWithImpl(this._self, this._then);

  final TransactionFormReady _self;
  final $Res Function(TransactionFormReady) _then;

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? input = null,Object? accounts = null,Object? categories = null,Object? original = freezed,Object? error = freezed,Object? saving = null,}) {
  return _then(TransactionFormReady(
input: null == input ? _self.input : input // ignore: cast_nullable_to_non_nullable
as TransactionInput,accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,original: freezed == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as Transaction?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as TransactionInputError?,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionInputCopyWith<$Res> get input {
  
  return $TransactionInputCopyWith<$Res>(_self.input, (value) {
    return _then(_self.copyWith(input: value));
  });
}/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionCopyWith<$Res>? get original {
    if (_self.original == null) {
    return null;
  }

  return $TransactionCopyWith<$Res>(_self.original!, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}

/// @nodoc


class TransactionFormDone implements TransactionFormState {
  const TransactionFormDone({this.saved});
  

 final  SavedEntry? saved;

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormDoneCopyWith<TransactionFormDone> get copyWith => _$TransactionFormDoneCopyWithImpl<TransactionFormDone>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormDone&&(identical(other.saved, saved) || other.saved == saved));
}


@override
int get hashCode => Object.hash(runtimeType,saved);

@override
String toString() {
  return 'TransactionFormState.done(saved: $saved)';
}


}

/// @nodoc
abstract mixin class $TransactionFormDoneCopyWith<$Res> implements $TransactionFormStateCopyWith<$Res> {
  factory $TransactionFormDoneCopyWith(TransactionFormDone value, $Res Function(TransactionFormDone) _then) = _$TransactionFormDoneCopyWithImpl;
@useResult
$Res call({
 SavedEntry? saved
});




}
/// @nodoc
class _$TransactionFormDoneCopyWithImpl<$Res>
    implements $TransactionFormDoneCopyWith<$Res> {
  _$TransactionFormDoneCopyWithImpl(this._self, this._then);

  final TransactionFormDone _self;
  final $Res Function(TransactionFormDone) _then;

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? saved = freezed,}) {
  return _then(TransactionFormDone(
saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as SavedEntry?,
  ));
}


}

// dart format on
