// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feedback_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FeedbackMessage {

 FeedbackKind get kind; String get text;/// Как ответить (Telegram, почта); `null` — человек не оставил.
 String? get contact;/// Язык интерфейса (`kk` / `ru`): на нём и отвечать.
 String get language;
/// Create a copy of FeedbackMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedbackMessageCopyWith<FeedbackMessage> get copyWith => _$FeedbackMessageCopyWithImpl<FeedbackMessage>(this as FeedbackMessage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedbackMessage&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.text, text) || other.text == text)&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.language, language) || other.language == language));
}


@override
int get hashCode => Object.hash(runtimeType,kind,text,contact,language);

@override
String toString() {
  return 'FeedbackMessage(kind: $kind, text: $text, contact: $contact, language: $language)';
}


}

/// @nodoc
abstract mixin class $FeedbackMessageCopyWith<$Res>  {
  factory $FeedbackMessageCopyWith(FeedbackMessage value, $Res Function(FeedbackMessage) _then) = _$FeedbackMessageCopyWithImpl;
@useResult
$Res call({
 FeedbackKind kind, String text, String? contact, String language
});




}
/// @nodoc
class _$FeedbackMessageCopyWithImpl<$Res>
    implements $FeedbackMessageCopyWith<$Res> {
  _$FeedbackMessageCopyWithImpl(this._self, this._then);

  final FeedbackMessage _self;
  final $Res Function(FeedbackMessage) _then;

/// Create a copy of FeedbackMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? text = null,Object? contact = freezed,Object? language = null,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as FeedbackKind,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String?,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedbackMessage].
extension FeedbackMessagePatterns on FeedbackMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedbackMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedbackMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedbackMessage value)  $default,){
final _that = this;
switch (_that) {
case _FeedbackMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedbackMessage value)?  $default,){
final _that = this;
switch (_that) {
case _FeedbackMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FeedbackKind kind,  String text,  String? contact,  String language)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedbackMessage() when $default != null:
return $default(_that.kind,_that.text,_that.contact,_that.language);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FeedbackKind kind,  String text,  String? contact,  String language)  $default,) {final _that = this;
switch (_that) {
case _FeedbackMessage():
return $default(_that.kind,_that.text,_that.contact,_that.language);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FeedbackKind kind,  String text,  String? contact,  String language)?  $default,) {final _that = this;
switch (_that) {
case _FeedbackMessage() when $default != null:
return $default(_that.kind,_that.text,_that.contact,_that.language);case _:
  return null;

}
}

}

/// @nodoc


class _FeedbackMessage implements FeedbackMessage {
  const _FeedbackMessage({required this.kind, required this.text, this.contact, required this.language});
  

@override final  FeedbackKind kind;
@override final  String text;
/// Как ответить (Telegram, почта); `null` — человек не оставил.
@override final  String? contact;
/// Язык интерфейса (`kk` / `ru`): на нём и отвечать.
@override final  String language;

/// Create a copy of FeedbackMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedbackMessageCopyWith<_FeedbackMessage> get copyWith => __$FeedbackMessageCopyWithImpl<_FeedbackMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedbackMessage&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.text, text) || other.text == text)&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.language, language) || other.language == language));
}


@override
int get hashCode => Object.hash(runtimeType,kind,text,contact,language);

@override
String toString() {
  return 'FeedbackMessage(kind: $kind, text: $text, contact: $contact, language: $language)';
}


}

/// @nodoc
abstract mixin class _$FeedbackMessageCopyWith<$Res> implements $FeedbackMessageCopyWith<$Res> {
  factory _$FeedbackMessageCopyWith(_FeedbackMessage value, $Res Function(_FeedbackMessage) _then) = __$FeedbackMessageCopyWithImpl;
@override @useResult
$Res call({
 FeedbackKind kind, String text, String? contact, String language
});




}
/// @nodoc
class __$FeedbackMessageCopyWithImpl<$Res>
    implements _$FeedbackMessageCopyWith<$Res> {
  __$FeedbackMessageCopyWithImpl(this._self, this._then);

  final _FeedbackMessage _self;
  final $Res Function(_FeedbackMessage) _then;

/// Create a copy of FeedbackMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? text = null,Object? contact = freezed,Object? language = null,}) {
  return _then(_FeedbackMessage(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as FeedbackKind,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String?,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
