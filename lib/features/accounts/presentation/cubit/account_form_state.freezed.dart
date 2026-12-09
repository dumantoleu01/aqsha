// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountFormState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountFormState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountFormState()';
}


}

/// @nodoc
class $AccountFormStateCopyWith<$Res>  {
$AccountFormStateCopyWith(AccountFormState _, $Res Function(AccountFormState) __);
}


/// Adds pattern-matching-related methods to [AccountFormState].
extension AccountFormStatePatterns on AccountFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AccountFormLoading value)?  loading,TResult Function( AccountFormNotFound value)?  notFound,TResult Function( AccountFormReady value)?  ready,TResult Function( AccountFormDone value)?  done,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AccountFormLoading() when loading != null:
return loading(_that);case AccountFormNotFound() when notFound != null:
return notFound(_that);case AccountFormReady() when ready != null:
return ready(_that);case AccountFormDone() when done != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AccountFormLoading value)  loading,required TResult Function( AccountFormNotFound value)  notFound,required TResult Function( AccountFormReady value)  ready,required TResult Function( AccountFormDone value)  done,}){
final _that = this;
switch (_that) {
case AccountFormLoading():
return loading(_that);case AccountFormNotFound():
return notFound(_that);case AccountFormReady():
return ready(_that);case AccountFormDone():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AccountFormLoading value)?  loading,TResult? Function( AccountFormNotFound value)?  notFound,TResult? Function( AccountFormReady value)?  ready,TResult? Function( AccountFormDone value)?  done,}){
final _that = this;
switch (_that) {
case AccountFormLoading() when loading != null:
return loading(_that);case AccountFormNotFound() when notFound != null:
return notFound(_that);case AccountFormReady() when ready != null:
return ready(_that);case AccountFormDone() when done != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  notFound,TResult Function( Account? original,  AccountType type,  bool nameMissing,  AccountDigitsProblem? digitsProblem,  String? digitsOwner,  bool saving)?  ready,TResult Function()?  done,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AccountFormLoading() when loading != null:
return loading();case AccountFormNotFound() when notFound != null:
return notFound();case AccountFormReady() when ready != null:
return ready(_that.original,_that.type,_that.nameMissing,_that.digitsProblem,_that.digitsOwner,_that.saving);case AccountFormDone() when done != null:
return done();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  notFound,required TResult Function( Account? original,  AccountType type,  bool nameMissing,  AccountDigitsProblem? digitsProblem,  String? digitsOwner,  bool saving)  ready,required TResult Function()  done,}) {final _that = this;
switch (_that) {
case AccountFormLoading():
return loading();case AccountFormNotFound():
return notFound();case AccountFormReady():
return ready(_that.original,_that.type,_that.nameMissing,_that.digitsProblem,_that.digitsOwner,_that.saving);case AccountFormDone():
return done();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  notFound,TResult? Function( Account? original,  AccountType type,  bool nameMissing,  AccountDigitsProblem? digitsProblem,  String? digitsOwner,  bool saving)?  ready,TResult? Function()?  done,}) {final _that = this;
switch (_that) {
case AccountFormLoading() when loading != null:
return loading();case AccountFormNotFound() when notFound != null:
return notFound();case AccountFormReady() when ready != null:
return ready(_that.original,_that.type,_that.nameMissing,_that.digitsProblem,_that.digitsOwner,_that.saving);case AccountFormDone() when done != null:
return done();case _:
  return null;

}
}

}

/// @nodoc


class AccountFormLoading implements AccountFormState {
  const AccountFormLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountFormLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountFormState.loading()';
}


}




/// @nodoc


class AccountFormNotFound implements AccountFormState {
  const AccountFormNotFound();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountFormNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountFormState.notFound()';
}


}




/// @nodoc


class AccountFormReady implements AccountFormState {
  const AccountFormReady({this.original, required this.type, this.nameMissing = false, this.digitsProblem, this.digitsOwner, this.saving = false});
  

/// Счёт на правке; `null` — новый.
 final  Account? original;
 final  AccountType type;
@JsonKey() final  bool nameMissing;
 final  AccountDigitsProblem? digitsProblem;
/// Счёт, у которого уже есть эти цифры.
 final  String? digitsOwner;
@JsonKey() final  bool saving;

/// Create a copy of AccountFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountFormReadyCopyWith<AccountFormReady> get copyWith => _$AccountFormReadyCopyWithImpl<AccountFormReady>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountFormReady&&(identical(other.original, original) || other.original == original)&&(identical(other.type, type) || other.type == type)&&(identical(other.nameMissing, nameMissing) || other.nameMissing == nameMissing)&&(identical(other.digitsProblem, digitsProblem) || other.digitsProblem == digitsProblem)&&(identical(other.digitsOwner, digitsOwner) || other.digitsOwner == digitsOwner)&&(identical(other.saving, saving) || other.saving == saving));
}


@override
int get hashCode => Object.hash(runtimeType,original,type,nameMissing,digitsProblem,digitsOwner,saving);

@override
String toString() {
  return 'AccountFormState.ready(original: $original, type: $type, nameMissing: $nameMissing, digitsProblem: $digitsProblem, digitsOwner: $digitsOwner, saving: $saving)';
}


}

/// @nodoc
abstract mixin class $AccountFormReadyCopyWith<$Res> implements $AccountFormStateCopyWith<$Res> {
  factory $AccountFormReadyCopyWith(AccountFormReady value, $Res Function(AccountFormReady) _then) = _$AccountFormReadyCopyWithImpl;
@useResult
$Res call({
 Account? original, AccountType type, bool nameMissing, AccountDigitsProblem? digitsProblem, String? digitsOwner, bool saving
});


$AccountCopyWith<$Res>? get original;

}
/// @nodoc
class _$AccountFormReadyCopyWithImpl<$Res>
    implements $AccountFormReadyCopyWith<$Res> {
  _$AccountFormReadyCopyWithImpl(this._self, this._then);

  final AccountFormReady _self;
  final $Res Function(AccountFormReady) _then;

/// Create a copy of AccountFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? original = freezed,Object? type = null,Object? nameMissing = null,Object? digitsProblem = freezed,Object? digitsOwner = freezed,Object? saving = null,}) {
  return _then(AccountFormReady(
original: freezed == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as Account?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AccountType,nameMissing: null == nameMissing ? _self.nameMissing : nameMissing // ignore: cast_nullable_to_non_nullable
as bool,digitsProblem: freezed == digitsProblem ? _self.digitsProblem : digitsProblem // ignore: cast_nullable_to_non_nullable
as AccountDigitsProblem?,digitsOwner: freezed == digitsOwner ? _self.digitsOwner : digitsOwner // ignore: cast_nullable_to_non_nullable
as String?,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AccountFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCopyWith<$Res>? get original {
    if (_self.original == null) {
    return null;
  }

  return $AccountCopyWith<$Res>(_self.original!, (value) {
    return _then(_self.copyWith(original: value));
  });
}
}

/// @nodoc


class AccountFormDone implements AccountFormState {
  const AccountFormDone();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountFormDone);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountFormState.done()';
}


}




// dart format on
