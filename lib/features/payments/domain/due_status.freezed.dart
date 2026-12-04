// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'due_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DueStatus {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DueStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DueStatus()';
}


}

/// @nodoc
class $DueStatusCopyWith<$Res>  {
$DueStatusCopyWith(DueStatus _, $Res Function(DueStatus) __);
}


/// Adds pattern-matching-related methods to [DueStatus].
extension DueStatusPatterns on DueStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DuePaid value)?  paid,TResult Function( DueOverdue value)?  overdue,TResult Function( DueToday value)?  today,TResult Function( DueInDays value)?  inDays,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DuePaid() when paid != null:
return paid(_that);case DueOverdue() when overdue != null:
return overdue(_that);case DueToday() when today != null:
return today(_that);case DueInDays() when inDays != null:
return inDays(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DuePaid value)  paid,required TResult Function( DueOverdue value)  overdue,required TResult Function( DueToday value)  today,required TResult Function( DueInDays value)  inDays,}){
final _that = this;
switch (_that) {
case DuePaid():
return paid(_that);case DueOverdue():
return overdue(_that);case DueToday():
return today(_that);case DueInDays():
return inDays(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DuePaid value)?  paid,TResult? Function( DueOverdue value)?  overdue,TResult? Function( DueToday value)?  today,TResult? Function( DueInDays value)?  inDays,}){
final _that = this;
switch (_that) {
case DuePaid() when paid != null:
return paid(_that);case DueOverdue() when overdue != null:
return overdue(_that);case DueToday() when today != null:
return today(_that);case DueInDays() when inDays != null:
return inDays(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  paid,TResult Function( int days)?  overdue,TResult Function()?  today,TResult Function( int days)?  inDays,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DuePaid() when paid != null:
return paid();case DueOverdue() when overdue != null:
return overdue(_that.days);case DueToday() when today != null:
return today();case DueInDays() when inDays != null:
return inDays(_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  paid,required TResult Function( int days)  overdue,required TResult Function()  today,required TResult Function( int days)  inDays,}) {final _that = this;
switch (_that) {
case DuePaid():
return paid();case DueOverdue():
return overdue(_that.days);case DueToday():
return today();case DueInDays():
return inDays(_that.days);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  paid,TResult? Function( int days)?  overdue,TResult? Function()?  today,TResult? Function( int days)?  inDays,}) {final _that = this;
switch (_that) {
case DuePaid() when paid != null:
return paid();case DueOverdue() when overdue != null:
return overdue(_that.days);case DueToday() when today != null:
return today();case DueInDays() when inDays != null:
return inDays(_that.days);case _:
  return null;

}
}

}

/// @nodoc


class DuePaid implements DueStatus {
  const DuePaid();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DuePaid);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DueStatus.paid()';
}


}




/// @nodoc


class DueOverdue implements DueStatus {
  const DueOverdue(this.days);
  

 final  int days;

/// Create a copy of DueStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DueOverdueCopyWith<DueOverdue> get copyWith => _$DueOverdueCopyWithImpl<DueOverdue>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DueOverdue&&(identical(other.days, days) || other.days == days));
}


@override
int get hashCode => Object.hash(runtimeType,days);

@override
String toString() {
  return 'DueStatus.overdue(days: $days)';
}


}

/// @nodoc
abstract mixin class $DueOverdueCopyWith<$Res> implements $DueStatusCopyWith<$Res> {
  factory $DueOverdueCopyWith(DueOverdue value, $Res Function(DueOverdue) _then) = _$DueOverdueCopyWithImpl;
@useResult
$Res call({
 int days
});




}
/// @nodoc
class _$DueOverdueCopyWithImpl<$Res>
    implements $DueOverdueCopyWith<$Res> {
  _$DueOverdueCopyWithImpl(this._self, this._then);

  final DueOverdue _self;
  final $Res Function(DueOverdue) _then;

/// Create a copy of DueStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? days = null,}) {
  return _then(DueOverdue(
null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class DueToday implements DueStatus {
  const DueToday();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DueToday);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DueStatus.today()';
}


}




/// @nodoc


class DueInDays implements DueStatus {
  const DueInDays(this.days);
  

 final  int days;

/// Create a copy of DueStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DueInDaysCopyWith<DueInDays> get copyWith => _$DueInDaysCopyWithImpl<DueInDays>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DueInDays&&(identical(other.days, days) || other.days == days));
}


@override
int get hashCode => Object.hash(runtimeType,days);

@override
String toString() {
  return 'DueStatus.inDays(days: $days)';
}


}

/// @nodoc
abstract mixin class $DueInDaysCopyWith<$Res> implements $DueStatusCopyWith<$Res> {
  factory $DueInDaysCopyWith(DueInDays value, $Res Function(DueInDays) _then) = _$DueInDaysCopyWithImpl;
@useResult
$Res call({
 int days
});




}
/// @nodoc
class _$DueInDaysCopyWithImpl<$Res>
    implements $DueInDaysCopyWith<$Res> {
  _$DueInDaysCopyWithImpl(this._self, this._then);

  final DueInDays _self;
  final $Res Function(DueInDays) _then;

/// Create a copy of DueStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? days = null,}) {
  return _then(DueInDays(
null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
