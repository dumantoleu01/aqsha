// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_target.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CardTarget {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardTarget);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CardTarget()';
}


}

/// @nodoc
class $CardTargetCopyWith<$Res>  {
$CardTargetCopyWith(CardTarget _, $Res Function(CardTarget) __);
}


/// Adds pattern-matching-related methods to [CardTarget].
extension CardTargetPatterns on CardTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ExistingCardAccount value)?  existing,TResult Function( CreateCardAccount value)?  create,TResult Function( SkipCard value)?  skip,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ExistingCardAccount() when existing != null:
return existing(_that);case CreateCardAccount() when create != null:
return create(_that);case SkipCard() when skip != null:
return skip(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ExistingCardAccount value)  existing,required TResult Function( CreateCardAccount value)  create,required TResult Function( SkipCard value)  skip,}){
final _that = this;
switch (_that) {
case ExistingCardAccount():
return existing(_that);case CreateCardAccount():
return create(_that);case SkipCard():
return skip(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ExistingCardAccount value)?  existing,TResult? Function( CreateCardAccount value)?  create,TResult? Function( SkipCard value)?  skip,}){
final _that = this;
switch (_that) {
case ExistingCardAccount() when existing != null:
return existing(_that);case CreateCardAccount() when create != null:
return create(_that);case SkipCard() when skip != null:
return skip(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int accountId)?  existing,TResult Function( PlannedStatementAccount account)?  create,TResult Function()?  skip,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ExistingCardAccount() when existing != null:
return existing(_that.accountId);case CreateCardAccount() when create != null:
return create(_that.account);case SkipCard() when skip != null:
return skip();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int accountId)  existing,required TResult Function( PlannedStatementAccount account)  create,required TResult Function()  skip,}) {final _that = this;
switch (_that) {
case ExistingCardAccount():
return existing(_that.accountId);case CreateCardAccount():
return create(_that.account);case SkipCard():
return skip();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int accountId)?  existing,TResult? Function( PlannedStatementAccount account)?  create,TResult? Function()?  skip,}) {final _that = this;
switch (_that) {
case ExistingCardAccount() when existing != null:
return existing(_that.accountId);case CreateCardAccount() when create != null:
return create(_that.account);case SkipCard() when skip != null:
return skip();case _:
  return null;

}
}

}

/// @nodoc


class ExistingCardAccount implements CardTarget {
  const ExistingCardAccount(this.accountId);
  

 final  int accountId;

/// Create a copy of CardTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExistingCardAccountCopyWith<ExistingCardAccount> get copyWith => _$ExistingCardAccountCopyWithImpl<ExistingCardAccount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExistingCardAccount&&(identical(other.accountId, accountId) || other.accountId == accountId));
}


@override
int get hashCode => Object.hash(runtimeType,accountId);

@override
String toString() {
  return 'CardTarget.existing(accountId: $accountId)';
}


}

/// @nodoc
abstract mixin class $ExistingCardAccountCopyWith<$Res> implements $CardTargetCopyWith<$Res> {
  factory $ExistingCardAccountCopyWith(ExistingCardAccount value, $Res Function(ExistingCardAccount) _then) = _$ExistingCardAccountCopyWithImpl;
@useResult
$Res call({
 int accountId
});




}
/// @nodoc
class _$ExistingCardAccountCopyWithImpl<$Res>
    implements $ExistingCardAccountCopyWith<$Res> {
  _$ExistingCardAccountCopyWithImpl(this._self, this._then);

  final ExistingCardAccount _self;
  final $Res Function(ExistingCardAccount) _then;

/// Create a copy of CardTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accountId = null,}) {
  return _then(ExistingCardAccount(
null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CreateCardAccount implements CardTarget {
  const CreateCardAccount(this.account);
  

 final  PlannedStatementAccount account;

/// Create a copy of CardTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateCardAccountCopyWith<CreateCardAccount> get copyWith => _$CreateCardAccountCopyWithImpl<CreateCardAccount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCardAccount&&(identical(other.account, account) || other.account == account));
}


@override
int get hashCode => Object.hash(runtimeType,account);

@override
String toString() {
  return 'CardTarget.create(account: $account)';
}


}

/// @nodoc
abstract mixin class $CreateCardAccountCopyWith<$Res> implements $CardTargetCopyWith<$Res> {
  factory $CreateCardAccountCopyWith(CreateCardAccount value, $Res Function(CreateCardAccount) _then) = _$CreateCardAccountCopyWithImpl;
@useResult
$Res call({
 PlannedStatementAccount account
});


$PlannedStatementAccountCopyWith<$Res> get account;

}
/// @nodoc
class _$CreateCardAccountCopyWithImpl<$Res>
    implements $CreateCardAccountCopyWith<$Res> {
  _$CreateCardAccountCopyWithImpl(this._self, this._then);

  final CreateCardAccount _self;
  final $Res Function(CreateCardAccount) _then;

/// Create a copy of CardTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? account = null,}) {
  return _then(CreateCardAccount(
null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as PlannedStatementAccount,
  ));
}

/// Create a copy of CardTarget
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlannedStatementAccountCopyWith<$Res> get account {
  
  return $PlannedStatementAccountCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}
}

/// @nodoc


class SkipCard implements CardTarget {
  const SkipCard();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkipCard);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CardTarget.skip()';
}


}




/// @nodoc
mixin _$PlannedStatementAccount {

 String get name; String? get lastDigits; AccountType get type;/// Остаток в банке на конец выписки; `null` — банк не написал.
 int? get balanceMinor;
/// Create a copy of PlannedStatementAccount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlannedStatementAccountCopyWith<PlannedStatementAccount> get copyWith => _$PlannedStatementAccountCopyWithImpl<PlannedStatementAccount>(this as PlannedStatementAccount, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlannedStatementAccount&&(identical(other.name, name) || other.name == name)&&(identical(other.lastDigits, lastDigits) || other.lastDigits == lastDigits)&&(identical(other.type, type) || other.type == type)&&(identical(other.balanceMinor, balanceMinor) || other.balanceMinor == balanceMinor));
}


@override
int get hashCode => Object.hash(runtimeType,name,lastDigits,type,balanceMinor);

@override
String toString() {
  return 'PlannedStatementAccount(name: $name, lastDigits: $lastDigits, type: $type, balanceMinor: $balanceMinor)';
}


}

/// @nodoc
abstract mixin class $PlannedStatementAccountCopyWith<$Res>  {
  factory $PlannedStatementAccountCopyWith(PlannedStatementAccount value, $Res Function(PlannedStatementAccount) _then) = _$PlannedStatementAccountCopyWithImpl;
@useResult
$Res call({
 String name, String? lastDigits, AccountType type, int? balanceMinor
});




}
/// @nodoc
class _$PlannedStatementAccountCopyWithImpl<$Res>
    implements $PlannedStatementAccountCopyWith<$Res> {
  _$PlannedStatementAccountCopyWithImpl(this._self, this._then);

  final PlannedStatementAccount _self;
  final $Res Function(PlannedStatementAccount) _then;

/// Create a copy of PlannedStatementAccount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? lastDigits = freezed,Object? type = null,Object? balanceMinor = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastDigits: freezed == lastDigits ? _self.lastDigits : lastDigits // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AccountType,balanceMinor: freezed == balanceMinor ? _self.balanceMinor : balanceMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlannedStatementAccount].
extension PlannedStatementAccountPatterns on PlannedStatementAccount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlannedStatementAccount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlannedStatementAccount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlannedStatementAccount value)  $default,){
final _that = this;
switch (_that) {
case _PlannedStatementAccount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlannedStatementAccount value)?  $default,){
final _that = this;
switch (_that) {
case _PlannedStatementAccount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? lastDigits,  AccountType type,  int? balanceMinor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlannedStatementAccount() when $default != null:
return $default(_that.name,_that.lastDigits,_that.type,_that.balanceMinor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? lastDigits,  AccountType type,  int? balanceMinor)  $default,) {final _that = this;
switch (_that) {
case _PlannedStatementAccount():
return $default(_that.name,_that.lastDigits,_that.type,_that.balanceMinor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? lastDigits,  AccountType type,  int? balanceMinor)?  $default,) {final _that = this;
switch (_that) {
case _PlannedStatementAccount() when $default != null:
return $default(_that.name,_that.lastDigits,_that.type,_that.balanceMinor);case _:
  return null;

}
}

}

/// @nodoc


class _PlannedStatementAccount implements PlannedStatementAccount {
  const _PlannedStatementAccount({required this.name, this.lastDigits, this.type = AccountType.card, this.balanceMinor});
  

@override final  String name;
@override final  String? lastDigits;
@override@JsonKey() final  AccountType type;
/// Остаток в банке на конец выписки; `null` — банк не написал.
@override final  int? balanceMinor;

/// Create a copy of PlannedStatementAccount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlannedStatementAccountCopyWith<_PlannedStatementAccount> get copyWith => __$PlannedStatementAccountCopyWithImpl<_PlannedStatementAccount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlannedStatementAccount&&(identical(other.name, name) || other.name == name)&&(identical(other.lastDigits, lastDigits) || other.lastDigits == lastDigits)&&(identical(other.type, type) || other.type == type)&&(identical(other.balanceMinor, balanceMinor) || other.balanceMinor == balanceMinor));
}


@override
int get hashCode => Object.hash(runtimeType,name,lastDigits,type,balanceMinor);

@override
String toString() {
  return 'PlannedStatementAccount(name: $name, lastDigits: $lastDigits, type: $type, balanceMinor: $balanceMinor)';
}


}

/// @nodoc
abstract mixin class _$PlannedStatementAccountCopyWith<$Res> implements $PlannedStatementAccountCopyWith<$Res> {
  factory _$PlannedStatementAccountCopyWith(_PlannedStatementAccount value, $Res Function(_PlannedStatementAccount) _then) = __$PlannedStatementAccountCopyWithImpl;
@override @useResult
$Res call({
 String name, String? lastDigits, AccountType type, int? balanceMinor
});




}
/// @nodoc
class __$PlannedStatementAccountCopyWithImpl<$Res>
    implements _$PlannedStatementAccountCopyWith<$Res> {
  __$PlannedStatementAccountCopyWithImpl(this._self, this._then);

  final _PlannedStatementAccount _self;
  final $Res Function(_PlannedStatementAccount) _then;

/// Create a copy of PlannedStatementAccount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? lastDigits = freezed,Object? type = null,Object? balanceMinor = freezed,}) {
  return _then(_PlannedStatementAccount(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastDigits: freezed == lastDigits ? _self.lastDigits : lastDigits // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AccountType,balanceMinor: freezed == balanceMinor ? _self.balanceMinor : balanceMinor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
