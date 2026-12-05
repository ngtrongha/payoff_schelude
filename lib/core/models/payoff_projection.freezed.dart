// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payoff_projection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PayoffProjection {

 int get estimatedPayoffMonth; DateTime get estimatedPayoffDate; int get baselinePayoffMonth; int get monthsSavedOrDelayed; int get monthsSavedVsTerm; int get currentMonthIndex; double get currentSavingsBalance; double get currentPayoffTarget; double get remainingNeededForPayoff; double get progressPercent; double get currentMonthCashIn; double get currentMonthObligation; double get currentMonthExpectedSurplus; double get totalInterestPaid; double get finalLumpSumAmount; double get projectedMonthlyNetIncomeUsed; List<MonthlyScheduleItem> get monthlySchedule;
/// Create a copy of PayoffProjection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayoffProjectionCopyWith<PayoffProjection> get copyWith => _$PayoffProjectionCopyWithImpl<PayoffProjection>(this as PayoffProjection, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PayoffProjection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayoffProjection&&(identical(other.estimatedPayoffMonth, _this.estimatedPayoffMonth) || other.estimatedPayoffMonth == _this.estimatedPayoffMonth)&&(identical(other.estimatedPayoffDate, _this.estimatedPayoffDate) || other.estimatedPayoffDate == _this.estimatedPayoffDate)&&(identical(other.baselinePayoffMonth, _this.baselinePayoffMonth) || other.baselinePayoffMonth == _this.baselinePayoffMonth)&&(identical(other.monthsSavedOrDelayed, _this.monthsSavedOrDelayed) || other.monthsSavedOrDelayed == _this.monthsSavedOrDelayed)&&(identical(other.monthsSavedVsTerm, _this.monthsSavedVsTerm) || other.monthsSavedVsTerm == _this.monthsSavedVsTerm)&&(identical(other.currentMonthIndex, _this.currentMonthIndex) || other.currentMonthIndex == _this.currentMonthIndex)&&(identical(other.currentSavingsBalance, _this.currentSavingsBalance) || other.currentSavingsBalance == _this.currentSavingsBalance)&&(identical(other.currentPayoffTarget, _this.currentPayoffTarget) || other.currentPayoffTarget == _this.currentPayoffTarget)&&(identical(other.remainingNeededForPayoff, _this.remainingNeededForPayoff) || other.remainingNeededForPayoff == _this.remainingNeededForPayoff)&&(identical(other.progressPercent, _this.progressPercent) || other.progressPercent == _this.progressPercent)&&(identical(other.currentMonthCashIn, _this.currentMonthCashIn) || other.currentMonthCashIn == _this.currentMonthCashIn)&&(identical(other.currentMonthObligation, _this.currentMonthObligation) || other.currentMonthObligation == _this.currentMonthObligation)&&(identical(other.currentMonthExpectedSurplus, _this.currentMonthExpectedSurplus) || other.currentMonthExpectedSurplus == _this.currentMonthExpectedSurplus)&&(identical(other.totalInterestPaid, _this.totalInterestPaid) || other.totalInterestPaid == _this.totalInterestPaid)&&(identical(other.finalLumpSumAmount, _this.finalLumpSumAmount) || other.finalLumpSumAmount == _this.finalLumpSumAmount)&&(identical(other.projectedMonthlyNetIncomeUsed, _this.projectedMonthlyNetIncomeUsed) || other.projectedMonthlyNetIncomeUsed == _this.projectedMonthlyNetIncomeUsed)&&const DeepCollectionEquality().equals(other.monthlySchedule, _this.monthlySchedule));
}


@override
int get hashCode {
  final _this = this as PayoffProjection;
  return Object.hash(runtimeType,_this.estimatedPayoffMonth,_this.estimatedPayoffDate,_this.baselinePayoffMonth,_this.monthsSavedOrDelayed,_this.monthsSavedVsTerm,_this.currentMonthIndex,_this.currentSavingsBalance,_this.currentPayoffTarget,_this.remainingNeededForPayoff,_this.progressPercent,_this.currentMonthCashIn,_this.currentMonthObligation,_this.currentMonthExpectedSurplus,_this.totalInterestPaid,_this.finalLumpSumAmount,_this.projectedMonthlyNetIncomeUsed,const DeepCollectionEquality().hash(_this.monthlySchedule));
}

@override
String toString() {
  final _this = this as PayoffProjection;
  return 'PayoffProjection(estimatedPayoffMonth: ${_this.estimatedPayoffMonth}, estimatedPayoffDate: ${_this.estimatedPayoffDate}, baselinePayoffMonth: ${_this.baselinePayoffMonth}, monthsSavedOrDelayed: ${_this.monthsSavedOrDelayed}, monthsSavedVsTerm: ${_this.monthsSavedVsTerm}, currentMonthIndex: ${_this.currentMonthIndex}, currentSavingsBalance: ${_this.currentSavingsBalance}, currentPayoffTarget: ${_this.currentPayoffTarget}, remainingNeededForPayoff: ${_this.remainingNeededForPayoff}, progressPercent: ${_this.progressPercent}, currentMonthCashIn: ${_this.currentMonthCashIn}, currentMonthObligation: ${_this.currentMonthObligation}, currentMonthExpectedSurplus: ${_this.currentMonthExpectedSurplus}, totalInterestPaid: ${_this.totalInterestPaid}, finalLumpSumAmount: ${_this.finalLumpSumAmount}, projectedMonthlyNetIncomeUsed: ${_this.projectedMonthlyNetIncomeUsed}, monthlySchedule: ${_this.monthlySchedule})';
}


}

/// @nodoc
abstract mixin class $PayoffProjectionCopyWith<$Res>  {
  factory $PayoffProjectionCopyWith(PayoffProjection value, $Res Function(PayoffProjection) _then) = _$PayoffProjectionCopyWithImpl;
@useResult
$Res call({
 int estimatedPayoffMonth, DateTime estimatedPayoffDate, int baselinePayoffMonth, int monthsSavedOrDelayed, int monthsSavedVsTerm, int currentMonthIndex, double currentSavingsBalance, double currentPayoffTarget, double remainingNeededForPayoff, double progressPercent, double currentMonthCashIn, double currentMonthObligation, double currentMonthExpectedSurplus, double totalInterestPaid, double finalLumpSumAmount, double projectedMonthlyNetIncomeUsed, List<MonthlyScheduleItem> monthlySchedule
});




}
/// @nodoc
class _$PayoffProjectionCopyWithImpl<$Res>
    implements $PayoffProjectionCopyWith<$Res> {
  _$PayoffProjectionCopyWithImpl(this._self, this._then);

  final PayoffProjection _self;
  final $Res Function(PayoffProjection) _then;

/// Create a copy of PayoffProjection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? estimatedPayoffMonth = null,Object? estimatedPayoffDate = null,Object? baselinePayoffMonth = null,Object? monthsSavedOrDelayed = null,Object? monthsSavedVsTerm = null,Object? currentMonthIndex = null,Object? currentSavingsBalance = null,Object? currentPayoffTarget = null,Object? remainingNeededForPayoff = null,Object? progressPercent = null,Object? currentMonthCashIn = null,Object? currentMonthObligation = null,Object? currentMonthExpectedSurplus = null,Object? totalInterestPaid = null,Object? finalLumpSumAmount = null,Object? projectedMonthlyNetIncomeUsed = null,Object? monthlySchedule = null,}) {
  return _then(PayoffProjection(
estimatedPayoffMonth: null == estimatedPayoffMonth ? _self.estimatedPayoffMonth : estimatedPayoffMonth // ignore: cast_nullable_to_non_nullable
as int,estimatedPayoffDate: null == estimatedPayoffDate ? _self.estimatedPayoffDate : estimatedPayoffDate // ignore: cast_nullable_to_non_nullable
as DateTime,baselinePayoffMonth: null == baselinePayoffMonth ? _self.baselinePayoffMonth : baselinePayoffMonth // ignore: cast_nullable_to_non_nullable
as int,monthsSavedOrDelayed: null == monthsSavedOrDelayed ? _self.monthsSavedOrDelayed : monthsSavedOrDelayed // ignore: cast_nullable_to_non_nullable
as int,monthsSavedVsTerm: null == monthsSavedVsTerm ? _self.monthsSavedVsTerm : monthsSavedVsTerm // ignore: cast_nullable_to_non_nullable
as int,currentMonthIndex: null == currentMonthIndex ? _self.currentMonthIndex : currentMonthIndex // ignore: cast_nullable_to_non_nullable
as int,currentSavingsBalance: null == currentSavingsBalance ? _self.currentSavingsBalance : currentSavingsBalance // ignore: cast_nullable_to_non_nullable
as double,currentPayoffTarget: null == currentPayoffTarget ? _self.currentPayoffTarget : currentPayoffTarget // ignore: cast_nullable_to_non_nullable
as double,remainingNeededForPayoff: null == remainingNeededForPayoff ? _self.remainingNeededForPayoff : remainingNeededForPayoff // ignore: cast_nullable_to_non_nullable
as double,progressPercent: null == progressPercent ? _self.progressPercent : progressPercent // ignore: cast_nullable_to_non_nullable
as double,currentMonthCashIn: null == currentMonthCashIn ? _self.currentMonthCashIn : currentMonthCashIn // ignore: cast_nullable_to_non_nullable
as double,currentMonthObligation: null == currentMonthObligation ? _self.currentMonthObligation : currentMonthObligation // ignore: cast_nullable_to_non_nullable
as double,currentMonthExpectedSurplus: null == currentMonthExpectedSurplus ? _self.currentMonthExpectedSurplus : currentMonthExpectedSurplus // ignore: cast_nullable_to_non_nullable
as double,totalInterestPaid: null == totalInterestPaid ? _self.totalInterestPaid : totalInterestPaid // ignore: cast_nullable_to_non_nullable
as double,finalLumpSumAmount: null == finalLumpSumAmount ? _self.finalLumpSumAmount : finalLumpSumAmount // ignore: cast_nullable_to_non_nullable
as double,projectedMonthlyNetIncomeUsed: null == projectedMonthlyNetIncomeUsed ? _self.projectedMonthlyNetIncomeUsed : projectedMonthlyNetIncomeUsed // ignore: cast_nullable_to_non_nullable
as double,monthlySchedule: null == monthlySchedule ? _self.monthlySchedule : monthlySchedule // ignore: cast_nullable_to_non_nullable
as List<MonthlyScheduleItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [PayoffProjection].
extension PayoffProjectionPatterns on PayoffProjection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayoffProjection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayoffProjection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayoffProjection value)  $default,){
final _that = this;
switch (_that) {
case _PayoffProjection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayoffProjection value)?  $default,){
final _that = this;
switch (_that) {
case _PayoffProjection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int estimatedPayoffMonth,  DateTime estimatedPayoffDate,  int baselinePayoffMonth,  int monthsSavedOrDelayed,  int monthsSavedVsTerm,  int currentMonthIndex,  double currentSavingsBalance,  double currentPayoffTarget,  double remainingNeededForPayoff,  double progressPercent,  double currentMonthCashIn,  double currentMonthObligation,  double currentMonthExpectedSurplus,  double totalInterestPaid,  double finalLumpSumAmount,  double projectedMonthlyNetIncomeUsed,  List<MonthlyScheduleItem> monthlySchedule)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayoffProjection() when $default != null:
return $default(_that.estimatedPayoffMonth,_that.estimatedPayoffDate,_that.baselinePayoffMonth,_that.monthsSavedOrDelayed,_that.monthsSavedVsTerm,_that.currentMonthIndex,_that.currentSavingsBalance,_that.currentPayoffTarget,_that.remainingNeededForPayoff,_that.progressPercent,_that.currentMonthCashIn,_that.currentMonthObligation,_that.currentMonthExpectedSurplus,_that.totalInterestPaid,_that.finalLumpSumAmount,_that.projectedMonthlyNetIncomeUsed,_that.monthlySchedule);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int estimatedPayoffMonth,  DateTime estimatedPayoffDate,  int baselinePayoffMonth,  int monthsSavedOrDelayed,  int monthsSavedVsTerm,  int currentMonthIndex,  double currentSavingsBalance,  double currentPayoffTarget,  double remainingNeededForPayoff,  double progressPercent,  double currentMonthCashIn,  double currentMonthObligation,  double currentMonthExpectedSurplus,  double totalInterestPaid,  double finalLumpSumAmount,  double projectedMonthlyNetIncomeUsed,  List<MonthlyScheduleItem> monthlySchedule)  $default,) {final _that = this;
switch (_that) {
case _PayoffProjection():
return $default(_that.estimatedPayoffMonth,_that.estimatedPayoffDate,_that.baselinePayoffMonth,_that.monthsSavedOrDelayed,_that.monthsSavedVsTerm,_that.currentMonthIndex,_that.currentSavingsBalance,_that.currentPayoffTarget,_that.remainingNeededForPayoff,_that.progressPercent,_that.currentMonthCashIn,_that.currentMonthObligation,_that.currentMonthExpectedSurplus,_that.totalInterestPaid,_that.finalLumpSumAmount,_that.projectedMonthlyNetIncomeUsed,_that.monthlySchedule);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int estimatedPayoffMonth,  DateTime estimatedPayoffDate,  int baselinePayoffMonth,  int monthsSavedOrDelayed,  int monthsSavedVsTerm,  int currentMonthIndex,  double currentSavingsBalance,  double currentPayoffTarget,  double remainingNeededForPayoff,  double progressPercent,  double currentMonthCashIn,  double currentMonthObligation,  double currentMonthExpectedSurplus,  double totalInterestPaid,  double finalLumpSumAmount,  double projectedMonthlyNetIncomeUsed,  List<MonthlyScheduleItem> monthlySchedule)?  $default,) {final _that = this;
switch (_that) {
case _PayoffProjection() when $default != null:
return $default(_that.estimatedPayoffMonth,_that.estimatedPayoffDate,_that.baselinePayoffMonth,_that.monthsSavedOrDelayed,_that.monthsSavedVsTerm,_that.currentMonthIndex,_that.currentSavingsBalance,_that.currentPayoffTarget,_that.remainingNeededForPayoff,_that.progressPercent,_that.currentMonthCashIn,_that.currentMonthObligation,_that.currentMonthExpectedSurplus,_that.totalInterestPaid,_that.finalLumpSumAmount,_that.projectedMonthlyNetIncomeUsed,_that.monthlySchedule);case _:
  return null;

}
}

}

/// @nodoc


class _PayoffProjection implements PayoffProjection {
  const _PayoffProjection({required this.estimatedPayoffMonth, required this.estimatedPayoffDate, required this.baselinePayoffMonth, required this.monthsSavedOrDelayed, required this.monthsSavedVsTerm, required this.currentMonthIndex, required this.currentSavingsBalance, required this.currentPayoffTarget, required this.remainingNeededForPayoff, required this.progressPercent, required this.currentMonthCashIn, required this.currentMonthObligation, required this.currentMonthExpectedSurplus, required this.totalInterestPaid, required this.finalLumpSumAmount, required this.projectedMonthlyNetIncomeUsed, required  List<MonthlyScheduleItem> monthlySchedule}): _monthlySchedule = monthlySchedule;
  

@override final  int estimatedPayoffMonth;
@override final  DateTime estimatedPayoffDate;
@override final  int baselinePayoffMonth;
@override final  int monthsSavedOrDelayed;
@override final  int monthsSavedVsTerm;
@override final  int currentMonthIndex;
@override final  double currentSavingsBalance;
@override final  double currentPayoffTarget;
@override final  double remainingNeededForPayoff;
@override final  double progressPercent;
@override final  double currentMonthCashIn;
@override final  double currentMonthObligation;
@override final  double currentMonthExpectedSurplus;
@override final  double totalInterestPaid;
@override final  double finalLumpSumAmount;
@override final  double projectedMonthlyNetIncomeUsed;
 final  List<MonthlyScheduleItem> _monthlySchedule;
@override List<MonthlyScheduleItem> get monthlySchedule {
  if (_monthlySchedule is EqualUnmodifiableListView) return _monthlySchedule;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_monthlySchedule);
}


/// Create a copy of PayoffProjection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayoffProjectionCopyWith<_PayoffProjection> get copyWith => __$PayoffProjectionCopyWithImpl<_PayoffProjection>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayoffProjection&&(identical(other.estimatedPayoffMonth, estimatedPayoffMonth) || other.estimatedPayoffMonth == estimatedPayoffMonth)&&(identical(other.estimatedPayoffDate, estimatedPayoffDate) || other.estimatedPayoffDate == estimatedPayoffDate)&&(identical(other.baselinePayoffMonth, baselinePayoffMonth) || other.baselinePayoffMonth == baselinePayoffMonth)&&(identical(other.monthsSavedOrDelayed, monthsSavedOrDelayed) || other.monthsSavedOrDelayed == monthsSavedOrDelayed)&&(identical(other.monthsSavedVsTerm, monthsSavedVsTerm) || other.monthsSavedVsTerm == monthsSavedVsTerm)&&(identical(other.currentMonthIndex, currentMonthIndex) || other.currentMonthIndex == currentMonthIndex)&&(identical(other.currentSavingsBalance, currentSavingsBalance) || other.currentSavingsBalance == currentSavingsBalance)&&(identical(other.currentPayoffTarget, currentPayoffTarget) || other.currentPayoffTarget == currentPayoffTarget)&&(identical(other.remainingNeededForPayoff, remainingNeededForPayoff) || other.remainingNeededForPayoff == remainingNeededForPayoff)&&(identical(other.progressPercent, progressPercent) || other.progressPercent == progressPercent)&&(identical(other.currentMonthCashIn, currentMonthCashIn) || other.currentMonthCashIn == currentMonthCashIn)&&(identical(other.currentMonthObligation, currentMonthObligation) || other.currentMonthObligation == currentMonthObligation)&&(identical(other.currentMonthExpectedSurplus, currentMonthExpectedSurplus) || other.currentMonthExpectedSurplus == currentMonthExpectedSurplus)&&(identical(other.totalInterestPaid, totalInterestPaid) || other.totalInterestPaid == totalInterestPaid)&&(identical(other.finalLumpSumAmount, finalLumpSumAmount) || other.finalLumpSumAmount == finalLumpSumAmount)&&(identical(other.projectedMonthlyNetIncomeUsed, projectedMonthlyNetIncomeUsed) || other.projectedMonthlyNetIncomeUsed == projectedMonthlyNetIncomeUsed)&&const DeepCollectionEquality().equals(other.monthlySchedule, _monthlySchedule));
}


@override
int get hashCode {
    return Object.hash(runtimeType,estimatedPayoffMonth,estimatedPayoffDate,baselinePayoffMonth,monthsSavedOrDelayed,monthsSavedVsTerm,currentMonthIndex,currentSavingsBalance,currentPayoffTarget,remainingNeededForPayoff,progressPercent,currentMonthCashIn,currentMonthObligation,currentMonthExpectedSurplus,totalInterestPaid,finalLumpSumAmount,projectedMonthlyNetIncomeUsed,const DeepCollectionEquality().hash(_monthlySchedule));
}

@override
String toString() {
    return 'PayoffProjection(estimatedPayoffMonth: $estimatedPayoffMonth, estimatedPayoffDate: $estimatedPayoffDate, baselinePayoffMonth: $baselinePayoffMonth, monthsSavedOrDelayed: $monthsSavedOrDelayed, monthsSavedVsTerm: $monthsSavedVsTerm, currentMonthIndex: $currentMonthIndex, currentSavingsBalance: $currentSavingsBalance, currentPayoffTarget: $currentPayoffTarget, remainingNeededForPayoff: $remainingNeededForPayoff, progressPercent: $progressPercent, currentMonthCashIn: $currentMonthCashIn, currentMonthObligation: $currentMonthObligation, currentMonthExpectedSurplus: $currentMonthExpectedSurplus, totalInterestPaid: $totalInterestPaid, finalLumpSumAmount: $finalLumpSumAmount, projectedMonthlyNetIncomeUsed: $projectedMonthlyNetIncomeUsed, monthlySchedule: $monthlySchedule)';
}


}

/// @nodoc
abstract mixin class _$PayoffProjectionCopyWith<$Res> implements $PayoffProjectionCopyWith<$Res> {
  factory _$PayoffProjectionCopyWith(_PayoffProjection value, $Res Function(_PayoffProjection) _then) = __$PayoffProjectionCopyWithImpl;
@override @useResult
$Res call({
 int estimatedPayoffMonth, DateTime estimatedPayoffDate, int baselinePayoffMonth, int monthsSavedOrDelayed, int monthsSavedVsTerm, int currentMonthIndex, double currentSavingsBalance, double currentPayoffTarget, double remainingNeededForPayoff, double progressPercent, double currentMonthCashIn, double currentMonthObligation, double currentMonthExpectedSurplus, double totalInterestPaid, double finalLumpSumAmount, double projectedMonthlyNetIncomeUsed, List<MonthlyScheduleItem> monthlySchedule
});




}
/// @nodoc
class __$PayoffProjectionCopyWithImpl<$Res>
    implements _$PayoffProjectionCopyWith<$Res> {
  __$PayoffProjectionCopyWithImpl(this._self, this._then);

  final _PayoffProjection _self;
  final $Res Function(_PayoffProjection) _then;

/// Create a copy of PayoffProjection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? estimatedPayoffMonth = null,Object? estimatedPayoffDate = null,Object? baselinePayoffMonth = null,Object? monthsSavedOrDelayed = null,Object? monthsSavedVsTerm = null,Object? currentMonthIndex = null,Object? currentSavingsBalance = null,Object? currentPayoffTarget = null,Object? remainingNeededForPayoff = null,Object? progressPercent = null,Object? currentMonthCashIn = null,Object? currentMonthObligation = null,Object? currentMonthExpectedSurplus = null,Object? totalInterestPaid = null,Object? finalLumpSumAmount = null,Object? projectedMonthlyNetIncomeUsed = null,Object? monthlySchedule = null,}) {
  return _then(_PayoffProjection(
estimatedPayoffMonth: null == estimatedPayoffMonth ? _self.estimatedPayoffMonth : estimatedPayoffMonth // ignore: cast_nullable_to_non_nullable
as int,estimatedPayoffDate: null == estimatedPayoffDate ? _self.estimatedPayoffDate : estimatedPayoffDate // ignore: cast_nullable_to_non_nullable
as DateTime,baselinePayoffMonth: null == baselinePayoffMonth ? _self.baselinePayoffMonth : baselinePayoffMonth // ignore: cast_nullable_to_non_nullable
as int,monthsSavedOrDelayed: null == monthsSavedOrDelayed ? _self.monthsSavedOrDelayed : monthsSavedOrDelayed // ignore: cast_nullable_to_non_nullable
as int,monthsSavedVsTerm: null == monthsSavedVsTerm ? _self.monthsSavedVsTerm : monthsSavedVsTerm // ignore: cast_nullable_to_non_nullable
as int,currentMonthIndex: null == currentMonthIndex ? _self.currentMonthIndex : currentMonthIndex // ignore: cast_nullable_to_non_nullable
as int,currentSavingsBalance: null == currentSavingsBalance ? _self.currentSavingsBalance : currentSavingsBalance // ignore: cast_nullable_to_non_nullable
as double,currentPayoffTarget: null == currentPayoffTarget ? _self.currentPayoffTarget : currentPayoffTarget // ignore: cast_nullable_to_non_nullable
as double,remainingNeededForPayoff: null == remainingNeededForPayoff ? _self.remainingNeededForPayoff : remainingNeededForPayoff // ignore: cast_nullable_to_non_nullable
as double,progressPercent: null == progressPercent ? _self.progressPercent : progressPercent // ignore: cast_nullable_to_non_nullable
as double,currentMonthCashIn: null == currentMonthCashIn ? _self.currentMonthCashIn : currentMonthCashIn // ignore: cast_nullable_to_non_nullable
as double,currentMonthObligation: null == currentMonthObligation ? _self.currentMonthObligation : currentMonthObligation // ignore: cast_nullable_to_non_nullable
as double,currentMonthExpectedSurplus: null == currentMonthExpectedSurplus ? _self.currentMonthExpectedSurplus : currentMonthExpectedSurplus // ignore: cast_nullable_to_non_nullable
as double,totalInterestPaid: null == totalInterestPaid ? _self.totalInterestPaid : totalInterestPaid // ignore: cast_nullable_to_non_nullable
as double,finalLumpSumAmount: null == finalLumpSumAmount ? _self.finalLumpSumAmount : finalLumpSumAmount // ignore: cast_nullable_to_non_nullable
as double,projectedMonthlyNetIncomeUsed: null == projectedMonthlyNetIncomeUsed ? _self.projectedMonthlyNetIncomeUsed : projectedMonthlyNetIncomeUsed // ignore: cast_nullable_to_non_nullable
as double,monthlySchedule: null == monthlySchedule ? _self._monthlySchedule : monthlySchedule // ignore: cast_nullable_to_non_nullable
as List<MonthlyScheduleItem>,
  ));
}


}

// dart format on
