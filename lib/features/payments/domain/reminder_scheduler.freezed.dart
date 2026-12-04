// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_scheduler.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReminderNotification {

 int get id; DateTime get fireAt; String get title; String get body;
/// Create a copy of ReminderNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReminderNotificationCopyWith<ReminderNotification> get copyWith => _$ReminderNotificationCopyWithImpl<ReminderNotification>(this as ReminderNotification, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReminderNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.fireAt, fireAt) || other.fireAt == fireAt)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode => Object.hash(runtimeType,id,fireAt,title,body);

@override
String toString() {
  return 'ReminderNotification(id: $id, fireAt: $fireAt, title: $title, body: $body)';
}


}

/// @nodoc
abstract mixin class $ReminderNotificationCopyWith<$Res>  {
  factory $ReminderNotificationCopyWith(ReminderNotification value, $Res Function(ReminderNotification) _then) = _$ReminderNotificationCopyWithImpl;
@useResult
$Res call({
 int id, DateTime fireAt, String title, String body
});




}
/// @nodoc
class _$ReminderNotificationCopyWithImpl<$Res>
    implements $ReminderNotificationCopyWith<$Res> {
  _$ReminderNotificationCopyWithImpl(this._self, this._then);

  final ReminderNotification _self;
  final $Res Function(ReminderNotification) _then;

/// Create a copy of ReminderNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fireAt = null,Object? title = null,Object? body = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fireAt: null == fireAt ? _self.fireAt : fireAt // ignore: cast_nullable_to_non_nullable
as DateTime,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReminderNotification].
extension ReminderNotificationPatterns on ReminderNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReminderNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReminderNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReminderNotification value)  $default,){
final _that = this;
switch (_that) {
case _ReminderNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReminderNotification value)?  $default,){
final _that = this;
switch (_that) {
case _ReminderNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  DateTime fireAt,  String title,  String body)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReminderNotification() when $default != null:
return $default(_that.id,_that.fireAt,_that.title,_that.body);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  DateTime fireAt,  String title,  String body)  $default,) {final _that = this;
switch (_that) {
case _ReminderNotification():
return $default(_that.id,_that.fireAt,_that.title,_that.body);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  DateTime fireAt,  String title,  String body)?  $default,) {final _that = this;
switch (_that) {
case _ReminderNotification() when $default != null:
return $default(_that.id,_that.fireAt,_that.title,_that.body);case _:
  return null;

}
}

}

/// @nodoc


class _ReminderNotification implements ReminderNotification {
  const _ReminderNotification({required this.id, required this.fireAt, required this.title, required this.body});
  

@override final  int id;
@override final  DateTime fireAt;
@override final  String title;
@override final  String body;

/// Create a copy of ReminderNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReminderNotificationCopyWith<_ReminderNotification> get copyWith => __$ReminderNotificationCopyWithImpl<_ReminderNotification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReminderNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.fireAt, fireAt) || other.fireAt == fireAt)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode => Object.hash(runtimeType,id,fireAt,title,body);

@override
String toString() {
  return 'ReminderNotification(id: $id, fireAt: $fireAt, title: $title, body: $body)';
}


}

/// @nodoc
abstract mixin class _$ReminderNotificationCopyWith<$Res> implements $ReminderNotificationCopyWith<$Res> {
  factory _$ReminderNotificationCopyWith(_ReminderNotification value, $Res Function(_ReminderNotification) _then) = __$ReminderNotificationCopyWithImpl;
@override @useResult
$Res call({
 int id, DateTime fireAt, String title, String body
});




}
/// @nodoc
class __$ReminderNotificationCopyWithImpl<$Res>
    implements _$ReminderNotificationCopyWith<$Res> {
  __$ReminderNotificationCopyWithImpl(this._self, this._then);

  final _ReminderNotification _self;
  final $Res Function(_ReminderNotification) _then;

/// Create a copy of ReminderNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fireAt = null,Object? title = null,Object? body = null,}) {
  return _then(_ReminderNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fireAt: null == fireAt ? _self.fireAt : fireAt // ignore: cast_nullable_to_non_nullable
as DateTime,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
