// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'csv_entry_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CsvEntryDraft {

 DateTime get date; int get amountMinor; EntryType get type; String? get category; String? get account; String? get transferAccount; String? get note; String? get merchant;
/// Create a copy of CsvEntryDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvEntryDraftCopyWith<CsvEntryDraft> get copyWith => _$CsvEntryDraftCopyWithImpl<CsvEntryDraft>(this as CsvEntryDraft, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvEntryDraft&&(identical(other.date, date) || other.date == date)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.type, type) || other.type == type)&&(identical(other.category, category) || other.category == category)&&(identical(other.account, account) || other.account == account)&&(identical(other.transferAccount, transferAccount) || other.transferAccount == transferAccount)&&(identical(other.note, note) || other.note == note)&&(identical(other.merchant, merchant) || other.merchant == merchant));
}


@override
int get hashCode => Object.hash(runtimeType,date,amountMinor,type,category,account,transferAccount,note,merchant);

@override
String toString() {
  return 'CsvEntryDraft(date: $date, amountMinor: $amountMinor, type: $type, category: $category, account: $account, transferAccount: $transferAccount, note: $note, merchant: $merchant)';
}


}

/// @nodoc
abstract mixin class $CsvEntryDraftCopyWith<$Res>  {
  factory $CsvEntryDraftCopyWith(CsvEntryDraft value, $Res Function(CsvEntryDraft) _then) = _$CsvEntryDraftCopyWithImpl;
@useResult
$Res call({
 DateTime date, int amountMinor, EntryType type, String? category, String? account, String? transferAccount, String? note, String? merchant
});




}
/// @nodoc
class _$CsvEntryDraftCopyWithImpl<$Res>
    implements $CsvEntryDraftCopyWith<$Res> {
  _$CsvEntryDraftCopyWithImpl(this._self, this._then);

  final CsvEntryDraft _self;
  final $Res Function(CsvEntryDraft) _then;

/// Create a copy of CsvEntryDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? amountMinor = null,Object? type = null,Object? category = freezed,Object? account = freezed,Object? transferAccount = freezed,Object? note = freezed,Object? merchant = freezed,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EntryType,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String?,transferAccount: freezed == transferAccount ? _self.transferAccount : transferAccount // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,merchant: freezed == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvEntryDraft].
extension CsvEntryDraftPatterns on CsvEntryDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvEntryDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvEntryDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvEntryDraft value)  $default,){
final _that = this;
switch (_that) {
case _CsvEntryDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvEntryDraft value)?  $default,){
final _that = this;
switch (_that) {
case _CsvEntryDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int amountMinor,  EntryType type,  String? category,  String? account,  String? transferAccount,  String? note,  String? merchant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvEntryDraft() when $default != null:
return $default(_that.date,_that.amountMinor,_that.type,_that.category,_that.account,_that.transferAccount,_that.note,_that.merchant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int amountMinor,  EntryType type,  String? category,  String? account,  String? transferAccount,  String? note,  String? merchant)  $default,) {final _that = this;
switch (_that) {
case _CsvEntryDraft():
return $default(_that.date,_that.amountMinor,_that.type,_that.category,_that.account,_that.transferAccount,_that.note,_that.merchant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int amountMinor,  EntryType type,  String? category,  String? account,  String? transferAccount,  String? note,  String? merchant)?  $default,) {final _that = this;
switch (_that) {
case _CsvEntryDraft() when $default != null:
return $default(_that.date,_that.amountMinor,_that.type,_that.category,_that.account,_that.transferAccount,_that.note,_that.merchant);case _:
  return null;

}
}

}

/// @nodoc


class _CsvEntryDraft extends CsvEntryDraft {
  const _CsvEntryDraft({required this.date, required this.amountMinor, required this.type, this.category, this.account, this.transferAccount, this.note, this.merchant}): super._();
  

@override final  DateTime date;
@override final  int amountMinor;
@override final  EntryType type;
@override final  String? category;
@override final  String? account;
@override final  String? transferAccount;
@override final  String? note;
@override final  String? merchant;

/// Create a copy of CsvEntryDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvEntryDraftCopyWith<_CsvEntryDraft> get copyWith => __$CsvEntryDraftCopyWithImpl<_CsvEntryDraft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvEntryDraft&&(identical(other.date, date) || other.date == date)&&(identical(other.amountMinor, amountMinor) || other.amountMinor == amountMinor)&&(identical(other.type, type) || other.type == type)&&(identical(other.category, category) || other.category == category)&&(identical(other.account, account) || other.account == account)&&(identical(other.transferAccount, transferAccount) || other.transferAccount == transferAccount)&&(identical(other.note, note) || other.note == note)&&(identical(other.merchant, merchant) || other.merchant == merchant));
}


@override
int get hashCode => Object.hash(runtimeType,date,amountMinor,type,category,account,transferAccount,note,merchant);

@override
String toString() {
  return 'CsvEntryDraft(date: $date, amountMinor: $amountMinor, type: $type, category: $category, account: $account, transferAccount: $transferAccount, note: $note, merchant: $merchant)';
}


}

/// @nodoc
abstract mixin class _$CsvEntryDraftCopyWith<$Res> implements $CsvEntryDraftCopyWith<$Res> {
  factory _$CsvEntryDraftCopyWith(_CsvEntryDraft value, $Res Function(_CsvEntryDraft) _then) = __$CsvEntryDraftCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int amountMinor, EntryType type, String? category, String? account, String? transferAccount, String? note, String? merchant
});




}
/// @nodoc
class __$CsvEntryDraftCopyWithImpl<$Res>
    implements _$CsvEntryDraftCopyWith<$Res> {
  __$CsvEntryDraftCopyWithImpl(this._self, this._then);

  final _CsvEntryDraft _self;
  final $Res Function(_CsvEntryDraft) _then;

/// Create a copy of CsvEntryDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? amountMinor = null,Object? type = null,Object? category = freezed,Object? account = freezed,Object? transferAccount = freezed,Object? note = freezed,Object? merchant = freezed,}) {
  return _then(_CsvEntryDraft(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amountMinor: null == amountMinor ? _self.amountMinor : amountMinor // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EntryType,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String?,transferAccount: freezed == transferAccount ? _self.transferAccount : transferAccount // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,merchant: freezed == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
