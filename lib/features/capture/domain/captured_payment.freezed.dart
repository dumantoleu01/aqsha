// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'captured_payment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CapturedPayment {

 String get id; CaptureKind get kind; DateTime get createdAt; double? get amount; String? get currency; String? get merchant; String? get card; String? get app; String? get title; String? get subtitle; String? get body; int? get categoryId; bool get remember;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) CaptureDecider? get decidedBy;/// Заметка, которую пользователь написал в окошке («бензин»).
 String? get note;
/// Create a copy of CapturedPayment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CapturedPaymentCopyWith<CapturedPayment> get copyWith => _$CapturedPaymentCopyWithImpl<CapturedPayment>(this as CapturedPayment, _$identity);

  /// Serializes this CapturedPayment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CapturedPayment&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.merchant, merchant) || other.merchant == merchant)&&(identical(other.card, card) || other.card == card)&&(identical(other.app, app) || other.app == app)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.body, body) || other.body == body)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.remember, remember) || other.remember == remember)&&(identical(other.decidedBy, decidedBy) || other.decidedBy == decidedBy)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,kind,createdAt,amount,currency,merchant,card,app,title,subtitle,body,categoryId,remember,decidedBy,note);

@override
String toString() {
  return 'CapturedPayment(id: $id, kind: $kind, createdAt: $createdAt, amount: $amount, currency: $currency, merchant: $merchant, card: $card, app: $app, title: $title, subtitle: $subtitle, body: $body, categoryId: $categoryId, remember: $remember, decidedBy: $decidedBy, note: $note)';
}


}

/// @nodoc
abstract mixin class $CapturedPaymentCopyWith<$Res>  {
  factory $CapturedPaymentCopyWith(CapturedPayment value, $Res Function(CapturedPayment) _then) = _$CapturedPaymentCopyWithImpl;
@useResult
$Res call({
 String id, CaptureKind kind, DateTime createdAt, double? amount, String? currency, String? merchant, String? card, String? app, String? title, String? subtitle, String? body, int? categoryId, bool remember,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) CaptureDecider? decidedBy, String? note
});




}
/// @nodoc
class _$CapturedPaymentCopyWithImpl<$Res>
    implements $CapturedPaymentCopyWith<$Res> {
  _$CapturedPaymentCopyWithImpl(this._self, this._then);

  final CapturedPayment _self;
  final $Res Function(CapturedPayment) _then;

/// Create a copy of CapturedPayment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? createdAt = null,Object? amount = freezed,Object? currency = freezed,Object? merchant = freezed,Object? card = freezed,Object? app = freezed,Object? title = freezed,Object? subtitle = freezed,Object? body = freezed,Object? categoryId = freezed,Object? remember = null,Object? decidedBy = freezed,Object? note = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CaptureKind,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,merchant: freezed == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String?,card: freezed == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as String?,app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,remember: null == remember ? _self.remember : remember // ignore: cast_nullable_to_non_nullable
as bool,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as CaptureDecider?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CapturedPayment].
extension CapturedPaymentPatterns on CapturedPayment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CapturedPayment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CapturedPayment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CapturedPayment value)  $default,){
final _that = this;
switch (_that) {
case _CapturedPayment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CapturedPayment value)?  $default,){
final _that = this;
switch (_that) {
case _CapturedPayment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  CaptureKind kind,  DateTime createdAt,  double? amount,  String? currency,  String? merchant,  String? card,  String? app,  String? title,  String? subtitle,  String? body,  int? categoryId,  bool remember, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  CaptureDecider? decidedBy,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CapturedPayment() when $default != null:
return $default(_that.id,_that.kind,_that.createdAt,_that.amount,_that.currency,_that.merchant,_that.card,_that.app,_that.title,_that.subtitle,_that.body,_that.categoryId,_that.remember,_that.decidedBy,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  CaptureKind kind,  DateTime createdAt,  double? amount,  String? currency,  String? merchant,  String? card,  String? app,  String? title,  String? subtitle,  String? body,  int? categoryId,  bool remember, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  CaptureDecider? decidedBy,  String? note)  $default,) {final _that = this;
switch (_that) {
case _CapturedPayment():
return $default(_that.id,_that.kind,_that.createdAt,_that.amount,_that.currency,_that.merchant,_that.card,_that.app,_that.title,_that.subtitle,_that.body,_that.categoryId,_that.remember,_that.decidedBy,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  CaptureKind kind,  DateTime createdAt,  double? amount,  String? currency,  String? merchant,  String? card,  String? app,  String? title,  String? subtitle,  String? body,  int? categoryId,  bool remember, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  CaptureDecider? decidedBy,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _CapturedPayment() when $default != null:
return $default(_that.id,_that.kind,_that.createdAt,_that.amount,_that.currency,_that.merchant,_that.card,_that.app,_that.title,_that.subtitle,_that.body,_that.categoryId,_that.remember,_that.decidedBy,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CapturedPayment implements CapturedPayment {
  const _CapturedPayment({required this.id, required this.kind, required this.createdAt, this.amount, this.currency, this.merchant, this.card, this.app, this.title, this.subtitle, this.body, this.categoryId, this.remember = false, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.decidedBy, this.note});
  factory _CapturedPayment.fromJson(Map<String, dynamic> json) => _$CapturedPaymentFromJson(json);

@override final  String id;
@override final  CaptureKind kind;
@override final  DateTime createdAt;
@override final  double? amount;
@override final  String? currency;
@override final  String? merchant;
@override final  String? card;
@override final  String? app;
@override final  String? title;
@override final  String? subtitle;
@override final  String? body;
@override final  int? categoryId;
@override@JsonKey() final  bool remember;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  CaptureDecider? decidedBy;
/// Заметка, которую пользователь написал в окошке («бензин»).
@override final  String? note;

/// Create a copy of CapturedPayment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CapturedPaymentCopyWith<_CapturedPayment> get copyWith => __$CapturedPaymentCopyWithImpl<_CapturedPayment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CapturedPaymentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CapturedPayment&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.merchant, merchant) || other.merchant == merchant)&&(identical(other.card, card) || other.card == card)&&(identical(other.app, app) || other.app == app)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.body, body) || other.body == body)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.remember, remember) || other.remember == remember)&&(identical(other.decidedBy, decidedBy) || other.decidedBy == decidedBy)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,kind,createdAt,amount,currency,merchant,card,app,title,subtitle,body,categoryId,remember,decidedBy,note);

@override
String toString() {
  return 'CapturedPayment(id: $id, kind: $kind, createdAt: $createdAt, amount: $amount, currency: $currency, merchant: $merchant, card: $card, app: $app, title: $title, subtitle: $subtitle, body: $body, categoryId: $categoryId, remember: $remember, decidedBy: $decidedBy, note: $note)';
}


}

/// @nodoc
abstract mixin class _$CapturedPaymentCopyWith<$Res> implements $CapturedPaymentCopyWith<$Res> {
  factory _$CapturedPaymentCopyWith(_CapturedPayment value, $Res Function(_CapturedPayment) _then) = __$CapturedPaymentCopyWithImpl;
@override @useResult
$Res call({
 String id, CaptureKind kind, DateTime createdAt, double? amount, String? currency, String? merchant, String? card, String? app, String? title, String? subtitle, String? body, int? categoryId, bool remember,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) CaptureDecider? decidedBy, String? note
});




}
/// @nodoc
class __$CapturedPaymentCopyWithImpl<$Res>
    implements _$CapturedPaymentCopyWith<$Res> {
  __$CapturedPaymentCopyWithImpl(this._self, this._then);

  final _CapturedPayment _self;
  final $Res Function(_CapturedPayment) _then;

/// Create a copy of CapturedPayment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? createdAt = null,Object? amount = freezed,Object? currency = freezed,Object? merchant = freezed,Object? card = freezed,Object? app = freezed,Object? title = freezed,Object? subtitle = freezed,Object? body = freezed,Object? categoryId = freezed,Object? remember = null,Object? decidedBy = freezed,Object? note = freezed,}) {
  return _then(_CapturedPayment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as CaptureKind,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,merchant: freezed == merchant ? _self.merchant : merchant // ignore: cast_nullable_to_non_nullable
as String?,card: freezed == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as String?,app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,remember: null == remember ? _self.remember : remember // ignore: cast_nullable_to_non_nullable
as bool,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as CaptureDecider?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
