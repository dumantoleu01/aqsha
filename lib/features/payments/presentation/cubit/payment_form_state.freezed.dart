// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentFormState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentFormState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaymentFormState()';
}


}

/// @nodoc
class $PaymentFormStateCopyWith<$Res>  {
$PaymentFormStateCopyWith(PaymentFormState _, $Res Function(PaymentFormState) __);
}


/// Adds pattern-matching-related methods to [PaymentFormState].
extension PaymentFormStatePatterns on PaymentFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PaymentFormLoading value)?  loading,TResult Function( PaymentFormNotFound value)?  notFound,TResult Function( PaymentFormReady value)?  ready,TResult Function( PaymentFormDone value)?  done,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PaymentFormLoading() when loading != null:
return loading(_that);case PaymentFormNotFound() when notFound != null:
return notFound(_that);case PaymentFormReady() when ready != null:
return ready(_that);case PaymentFormDone() when done != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PaymentFormLoading value)  loading,required TResult Function( PaymentFormNotFound value)  notFound,required TResult Function( PaymentFormReady value)  ready,required TResult Function( PaymentFormDone value)  done,}){
final _that = this;
switch (_that) {
case PaymentFormLoading():
return loading(_that);case PaymentFormNotFound():
return notFound(_that);case PaymentFormReady():
return ready(_that);case PaymentFormDone():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PaymentFormLoading value)?  loading,TResult? Function( PaymentFormNotFound value)?  notFound,TResult? Function( PaymentFormReady value)?  ready,TResult? Function( PaymentFormDone value)?  done,}){
final _that = this;
switch (_that) {
case PaymentFormLoading() when loading != null:
return loading(_that);case PaymentFormNotFound() when notFound != null:
return notFound(_that);case PaymentFormReady() when ready != null:
return ready(_that);case PaymentFormDone() when done != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  notFound,TResult Function( RecurringPayment? original,  PaymentInput input,  List<Account> accounts,  List<Category> categories,  int markCount,  PaymentInputError? error,  bool saving,  bool askPermission,  bool notificationsOff)?  ready,TResult Function()?  done,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PaymentFormLoading() when loading != null:
return loading();case PaymentFormNotFound() when notFound != null:
return notFound();case PaymentFormReady() when ready != null:
return ready(_that.original,_that.input,_that.accounts,_that.categories,_that.markCount,_that.error,_that.saving,_that.askPermission,_that.notificationsOff);case PaymentFormDone() when done != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  notFound,required TResult Function( RecurringPayment? original,  PaymentInput input,  List<Account> accounts,  List<Category> categories,  int markCount,  PaymentInputError? error,  bool saving,  bool askPermission,  bool notificationsOff)  ready,required TResult Function()  done,}) {final _that = this;
switch (_that) {
case PaymentFormLoading():
return loading();case PaymentFormNotFound():
return notFound();case PaymentFormReady():
return ready(_that.original,_that.input,_that.accounts,_that.categories,_that.markCount,_that.error,_that.saving,_that.askPermission,_that.notificationsOff);case PaymentFormDone():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  notFound,TResult? Function( RecurringPayment? original,  PaymentInput input,  List<Account> accounts,  List<Category> categories,  int markCount,  PaymentInputError? error,  bool saving,  bool askPermission,  bool notificationsOff)?  ready,TResult? Function()?  done,}) {final _that = this;
switch (_that) {
case PaymentFormLoading() when loading != null:
return loading();case PaymentFormNotFound() when notFound != null:
return notFound();case PaymentFormReady() when ready != null:
return ready(_that.original,_that.input,_that.accounts,_that.categories,_that.markCount,_that.error,_that.saving,_that.askPermission,_that.notificationsOff);case PaymentFormDone() when done != null:
return done();case _:
  return null;

}
}

}

/// @nodoc


class PaymentFormLoading implements PaymentFormState {
  const PaymentFormLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentFormLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaymentFormState.loading()';
}


}




/// @nodoc


class PaymentFormNotFound implements PaymentFormState {
  const PaymentFormNotFound();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentFormNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaymentFormState.notFound()';
}


}




/// @nodoc


class PaymentFormReady implements PaymentFormState {
  const PaymentFormReady({this.original, required this.input, required final  List<Account> accounts, required final  List<Category> categories, this.markCount = 0, this.error, this.saving = false, this.askPermission = false, this.notificationsOff = false}): _accounts = accounts,_categories = categories;
  

/// Платёж на правке; `null` — новый.
 final  RecurringPayment? original;
 final  PaymentInput input;
 final  List<Account> _accounts;
 List<Account> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

 final  List<Category> _categories;
 List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

/// Сколько платежей уже отмечено в Aqsha (меньше «уже оплачено» нельзя).
@JsonKey() final  int markCount;
 final  PaymentInputError? error;
@JsonKey() final  bool saving;
/// Показать пояснение перед системным запросом уведомлений.
@JsonKey() final  bool askPermission;
/// Напоминание включено, а уведомления запрещены.
@JsonKey() final  bool notificationsOff;

/// Create a copy of PaymentFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentFormReadyCopyWith<PaymentFormReady> get copyWith => _$PaymentFormReadyCopyWithImpl<PaymentFormReady>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentFormReady&&(identical(other.original, original) || other.original == original)&&(identical(other.input, input) || other.input == input)&&const DeepCollectionEquality().equals(other._accounts, _accounts)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.markCount, markCount) || other.markCount == markCount)&&(identical(other.error, error) || other.error == error)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.askPermission, askPermission) || other.askPermission == askPermission)&&(identical(other.notificationsOff, notificationsOff) || other.notificationsOff == notificationsOff));
}


@override
int get hashCode => Object.hash(runtimeType,original,input,const DeepCollectionEquality().hash(_accounts),const DeepCollectionEquality().hash(_categories),markCount,error,saving,askPermission,notificationsOff);

@override
String toString() {
  return 'PaymentFormState.ready(original: $original, input: $input, accounts: $accounts, categories: $categories, markCount: $markCount, error: $error, saving: $saving, askPermission: $askPermission, notificationsOff: $notificationsOff)';
}


}

/// @nodoc
abstract mixin class $PaymentFormReadyCopyWith<$Res> implements $PaymentFormStateCopyWith<$Res> {
  factory $PaymentFormReadyCopyWith(PaymentFormReady value, $Res Function(PaymentFormReady) _then) = _$PaymentFormReadyCopyWithImpl;
@useResult
$Res call({
 RecurringPayment? original, PaymentInput input, List<Account> accounts, List<Category> categories, int markCount, PaymentInputError? error, bool saving, bool askPermission, bool notificationsOff
});


$RecurringPaymentCopyWith<$Res>? get original;$PaymentInputCopyWith<$Res> get input;

}
/// @nodoc
class _$PaymentFormReadyCopyWithImpl<$Res>
    implements $PaymentFormReadyCopyWith<$Res> {
  _$PaymentFormReadyCopyWithImpl(this._self, this._then);

  final PaymentFormReady _self;
  final $Res Function(PaymentFormReady) _then;

/// Create a copy of PaymentFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? original = freezed,Object? input = null,Object? accounts = null,Object? categories = null,Object? markCount = null,Object? error = freezed,Object? saving = null,Object? askPermission = null,Object? notificationsOff = null,}) {
  return _then(PaymentFormReady(
original: freezed == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as RecurringPayment?,input: null == input ? _self.input : input // ignore: cast_nullable_to_non_nullable
as PaymentInput,accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<Account>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,markCount: null == markCount ? _self.markCount : markCount // ignore: cast_nullable_to_non_nullable
as int,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as PaymentInputError?,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,askPermission: null == askPermission ? _self.askPermission : askPermission // ignore: cast_nullable_to_non_nullable
as bool,notificationsOff: null == notificationsOff ? _self.notificationsOff : notificationsOff // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PaymentFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecurringPaymentCopyWith<$Res>? get original {
    if (_self.original == null) {
    return null;
  }

  return $RecurringPaymentCopyWith<$Res>(_self.original!, (value) {
    return _then(_self.copyWith(original: value));
  });
}/// Create a copy of PaymentFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaymentInputCopyWith<$Res> get input {
  
  return $PaymentInputCopyWith<$Res>(_self.input, (value) {
    return _then(_self.copyWith(input: value));
  });
}
}

/// @nodoc


class PaymentFormDone implements PaymentFormState {
  const PaymentFormDone();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentFormDone);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaymentFormState.done()';
}


}




// dart format on
