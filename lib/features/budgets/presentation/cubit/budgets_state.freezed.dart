// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'budgets_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BudgetsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BudgetsState()';
}


}

/// @nodoc
class $BudgetsStateCopyWith<$Res>  {
$BudgetsStateCopyWith(BudgetsState _, $Res Function(BudgetsState) __);
}


/// Adds pattern-matching-related methods to [BudgetsState].
extension BudgetsStatePatterns on BudgetsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BudgetsLoading value)?  loading,TResult Function( BudgetsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BudgetsLoading() when loading != null:
return loading(_that);case BudgetsLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BudgetsLoading value)  loading,required TResult Function( BudgetsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case BudgetsLoading():
return loading(_that);case BudgetsLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BudgetsLoading value)?  loading,TResult? Function( BudgetsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case BudgetsLoading() when loading != null:
return loading(_that);case BudgetsLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<BudgetProgress> categoryBudgets,  BudgetProgress? overall,  MonthBudgetStatus? overallStatus,  DateTime today)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BudgetsLoading() when loading != null:
return loading();case BudgetsLoaded() when loaded != null:
return loaded(_that.categoryBudgets,_that.overall,_that.overallStatus,_that.today);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<BudgetProgress> categoryBudgets,  BudgetProgress? overall,  MonthBudgetStatus? overallStatus,  DateTime today)  loaded,}) {final _that = this;
switch (_that) {
case BudgetsLoading():
return loading();case BudgetsLoaded():
return loaded(_that.categoryBudgets,_that.overall,_that.overallStatus,_that.today);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<BudgetProgress> categoryBudgets,  BudgetProgress? overall,  MonthBudgetStatus? overallStatus,  DateTime today)?  loaded,}) {final _that = this;
switch (_that) {
case BudgetsLoading() when loading != null:
return loading();case BudgetsLoaded() when loaded != null:
return loaded(_that.categoryBudgets,_that.overall,_that.overallStatus,_that.today);case _:
  return null;

}
}

}

/// @nodoc


class BudgetsLoading implements BudgetsState {
  const BudgetsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BudgetsState.loading()';
}


}




/// @nodoc


class BudgetsLoaded implements BudgetsState {
  const BudgetsLoaded({required final  List<BudgetProgress> categoryBudgets, this.overall, this.overallStatus, required this.today}): _categoryBudgets = categoryBudgets;
  

/// Бюджеты категорий (общий — отдельно).
 final  List<BudgetProgress> _categoryBudgets;
/// Бюджеты категорий (общий — отдельно).
 List<BudgetProgress> get categoryBudgets {
  if (_categoryBudgets is EqualUnmodifiableListView) return _categoryBudgets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categoryBudgets);
}

/// Общий бюджет месяца; не задан — `null`.
 final  BudgetProgress? overall;
/// Общий бюджет на сегодня: осталось, «≈ в день», темп.
 final  MonthBudgetStatus? overallStatus;
/// Сегодня — для риски темпа на полосах категорий.
 final  DateTime today;

/// Create a copy of BudgetsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetsLoadedCopyWith<BudgetsLoaded> get copyWith => _$BudgetsLoadedCopyWithImpl<BudgetsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetsLoaded&&const DeepCollectionEquality().equals(other._categoryBudgets, _categoryBudgets)&&(identical(other.overall, overall) || other.overall == overall)&&(identical(other.overallStatus, overallStatus) || other.overallStatus == overallStatus)&&(identical(other.today, today) || other.today == today));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_categoryBudgets),overall,overallStatus,today);

@override
String toString() {
  return 'BudgetsState.loaded(categoryBudgets: $categoryBudgets, overall: $overall, overallStatus: $overallStatus, today: $today)';
}


}

/// @nodoc
abstract mixin class $BudgetsLoadedCopyWith<$Res> implements $BudgetsStateCopyWith<$Res> {
  factory $BudgetsLoadedCopyWith(BudgetsLoaded value, $Res Function(BudgetsLoaded) _then) = _$BudgetsLoadedCopyWithImpl;
@useResult
$Res call({
 List<BudgetProgress> categoryBudgets, BudgetProgress? overall, MonthBudgetStatus? overallStatus, DateTime today
});


$BudgetProgressCopyWith<$Res>? get overall;$MonthBudgetStatusCopyWith<$Res>? get overallStatus;

}
/// @nodoc
class _$BudgetsLoadedCopyWithImpl<$Res>
    implements $BudgetsLoadedCopyWith<$Res> {
  _$BudgetsLoadedCopyWithImpl(this._self, this._then);

  final BudgetsLoaded _self;
  final $Res Function(BudgetsLoaded) _then;

/// Create a copy of BudgetsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categoryBudgets = null,Object? overall = freezed,Object? overallStatus = freezed,Object? today = null,}) {
  return _then(BudgetsLoaded(
categoryBudgets: null == categoryBudgets ? _self._categoryBudgets : categoryBudgets // ignore: cast_nullable_to_non_nullable
as List<BudgetProgress>,overall: freezed == overall ? _self.overall : overall // ignore: cast_nullable_to_non_nullable
as BudgetProgress?,overallStatus: freezed == overallStatus ? _self.overallStatus : overallStatus // ignore: cast_nullable_to_non_nullable
as MonthBudgetStatus?,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of BudgetsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BudgetProgressCopyWith<$Res>? get overall {
    if (_self.overall == null) {
    return null;
  }

  return $BudgetProgressCopyWith<$Res>(_self.overall!, (value) {
    return _then(_self.copyWith(overall: value));
  });
}/// Create a copy of BudgetsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthBudgetStatusCopyWith<$Res>? get overallStatus {
    if (_self.overallStatus == null) {
    return null;
  }

  return $MonthBudgetStatusCopyWith<$Res>(_self.overallStatus!, (value) {
    return _then(_self.copyWith(overallStatus: value));
  });
}
}

// dart format on
