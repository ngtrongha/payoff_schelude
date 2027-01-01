// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monthly_schedule_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthlyScheduleItem {

 int get monthIndex; String get monthKey; DateTime get date; bool get isActual; double get appliedAnnualRate; double get principalPayment; double get interestPayment; double get cardInstallmentPayment; double get cardConversionFeePayment; double get maintenanceCost; double get bodyInsuranceCost; double get extraRecurringCost; double get totalRequiredPayment; double get grossIncome; double get taxAmount; double get operatingExpenses; double get cashIn; double get monthlySurplus; double get directSavingsDelta; double get savingsInterestEarned; double get totalMonthlySavingsAdded; double get lumpSumFundBalance; double get remainingDebt; double get prepaymentFeeRate; double get payoffAmountNeeded; bool get isPayoffMonth;
/// Create a copy of MonthlyScheduleItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyScheduleItemCopyWith<MonthlyScheduleItem> get copyWith => _$MonthlyScheduleItemCopyWithImpl<MonthlyScheduleItem>(this as MonthlyScheduleItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonthlyScheduleItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyScheduleItem&&(identical(other.monthIndex, _this.monthIndex) || other.monthIndex == _this.monthIndex)&&(identical(other.monthKey, _this.monthKey) || other.monthKey == _this.monthKey)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.isActual, _this.isActual) || other.isActual == _this.isActual)&&(identical(other.appliedAnnualRate, _this.appliedAnnualRate) || other.appliedAnnualRate == _this.appliedAnnualRate)&&(identical(other.principalPayment, _this.principalPayment) || other.principalPayment == _this.principalPayment)&&(identical(other.interestPayment, _this.interestPayment) || other.interestPayment == _this.interestPayment)&&(identical(other.cardInstallmentPayment, _this.cardInstallmentPayment) || other.cardInstallmentPayment == _this.cardInstallmentPayment)&&(identical(other.cardConversionFeePayment, _this.cardConversionFeePayment) || other.cardConversionFeePayment == _this.cardConversionFeePayment)&&(identical(other.maintenanceCost, _this.maintenanceCost) || other.maintenanceCost == _this.maintenanceCost)&&(identical(other.bodyInsuranceCost, _this.bodyInsuranceCost) || other.bodyInsuranceCost == _this.bodyInsuranceCost)&&(identical(other.extraRecurringCost, _this.extraRecurringCost) || other.extraRecurringCost == _this.extraRecurringCost)&&(identical(other.totalRequiredPayment, _this.totalRequiredPayment) || other.totalRequiredPayment == _this.totalRequiredPayment)&&(identical(other.grossIncome, _this.grossIncome) || other.grossIncome == _this.grossIncome)&&(identical(other.taxAmount, _this.taxAmount) || other.taxAmount == _this.taxAmount)&&(identical(other.operatingExpenses, _this.operatingExpenses) || other.operatingExpenses == _this.operatingExpenses)&&(identical(other.cashIn, _this.cashIn) || other.cashIn == _this.cashIn)&&(identical(other.monthlySurplus, _this.monthlySurplus) || other.monthlySurplus == _this.monthlySurplus)&&(identical(other.directSavingsDelta, _this.directSavingsDelta) || other.directSavingsDelta == _this.directSavingsDelta)&&(identical(other.savingsInterestEarned, _this.savingsInterestEarned) || other.savingsInterestEarned == _this.savingsInterestEarned)&&(identical(other.totalMonthlySavingsAdded, _this.totalMonthlySavingsAdded) || other.totalMonthlySavingsAdded == _this.totalMonthlySavingsAdded)&&(identical(other.lumpSumFundBalance, _this.lumpSumFundBalance) || other.lumpSumFundBalance == _this.lumpSumFundBalance)&&(identical(other.remainingDebt, _this.remainingDebt) || other.remainingDebt == _this.remainingDebt)&&(identical(other.prepaymentFeeRate, _this.prepaymentFeeRate) || other.prepaymentFeeRate == _this.prepaymentFeeRate)&&(identical(other.payoffAmountNeeded, _this.payoffAmountNeeded) || other.payoffAmountNeeded == _this.payoffAmountNeeded)&&(identical(other.isPayoffMonth, _this.isPayoffMonth) || other.isPayoffMonth == _this.isPayoffMonth));
}


@override
int get hashCode {
  final _this = this as MonthlyScheduleItem;
  return Object.hashAll([runtimeType,_this.monthIndex,_this.monthKey,_this.date,_this.isActual,_this.appliedAnnualRate,_this.principalPayment,_this.interestPayment,_this.cardInstallmentPayment,_this.cardConversionFeePayment,_this.maintenanceCost,_this.bodyInsuranceCost,_this.extraRecurringCost,_this.totalRequiredPayment,_this.grossIncome,_this.taxAmount,_this.operatingExpenses,_this.cashIn,_this.monthlySurplus,_this.directSavingsDelta,_this.savingsInterestEarned,_this.totalMonthlySavingsAdded,_this.lumpSumFundBalance,_this.remainingDebt,_this.prepaymentFeeRate,_this.payoffAmountNeeded,_this.isPayoffMonth]);
}

@override
String toString() {
  final _this = this as MonthlyScheduleItem;
  return 'MonthlyScheduleItem(monthIndex: ${_this.monthIndex}, monthKey: ${_this.monthKey}, date: ${_this.date}, isActual: ${_this.isActual}, appliedAnnualRate: ${_this.appliedAnnualRate}, principalPayment: ${_this.principalPayment}, interestPayment: ${_this.interestPayment}, cardInstallmentPayment: ${_this.cardInstallmentPayment}, cardConversionFeePayment: ${_this.cardConversionFeePayment}, maintenanceCost: ${_this.maintenanceCost}, bodyInsuranceCost: ${_this.bodyInsuranceCost}, extraRecurringCost: ${_this.extraRecurringCost}, totalRequiredPayment: ${_this.totalRequiredPayment}, grossIncome: ${_this.grossIncome}, taxAmount: ${_this.taxAmount}, operatingExpenses: ${_this.operatingExpenses}, cashIn: ${_this.cashIn}, monthlySurplus: ${_this.monthlySurplus}, directSavingsDelta: ${_this.directSavingsDelta}, savingsInterestEarned: ${_this.savingsInterestEarned}, totalMonthlySavingsAdded: ${_this.totalMonthlySavingsAdded}, lumpSumFundBalance: ${_this.lumpSumFundBalance}, remainingDebt: ${_this.remainingDebt}, prepaymentFeeRate: ${_this.prepaymentFeeRate}, payoffAmountNeeded: ${_this.payoffAmountNeeded}, isPayoffMonth: ${_this.isPayoffMonth})';
}


}

/// @nodoc
abstract mixin class $MonthlyScheduleItemCopyWith<$Res>  {
  factory $MonthlyScheduleItemCopyWith(MonthlyScheduleItem value, $Res Function(MonthlyScheduleItem) _then) = _$MonthlyScheduleItemCopyWithImpl;
@useResult
$Res call({
 int monthIndex, String monthKey, DateTime date, bool isActual, double appliedAnnualRate, double principalPayment, double interestPayment, double cardInstallmentPayment, double cardConversionFeePayment, double maintenanceCost, double bodyInsuranceCost, double extraRecurringCost, double totalRequiredPayment, double grossIncome, double taxAmount, double operatingExpenses, double cashIn, double monthlySurplus, double directSavingsDelta, double savingsInterestEarned, double totalMonthlySavingsAdded, double lumpSumFundBalance, double remainingDebt, double prepaymentFeeRate, double payoffAmountNeeded, bool isPayoffMonth
});




}
/// @nodoc
class _$MonthlyScheduleItemCopyWithImpl<$Res>
    implements $MonthlyScheduleItemCopyWith<$Res> {
  _$MonthlyScheduleItemCopyWithImpl(this._self, this._then);

  final MonthlyScheduleItem _self;
  final $Res Function(MonthlyScheduleItem) _then;

/// Create a copy of MonthlyScheduleItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? monthIndex = null,Object? monthKey = null,Object? date = null,Object? isActual = null,Object? appliedAnnualRate = null,Object? principalPayment = null,Object? interestPayment = null,Object? cardInstallmentPayment = null,Object? cardConversionFeePayment = null,Object? maintenanceCost = null,Object? bodyInsuranceCost = null,Object? extraRecurringCost = null,Object? totalRequiredPayment = null,Object? grossIncome = null,Object? taxAmount = null,Object? operatingExpenses = null,Object? cashIn = null,Object? monthlySurplus = null,Object? directSavingsDelta = null,Object? savingsInterestEarned = null,Object? totalMonthlySavingsAdded = null,Object? lumpSumFundBalance = null,Object? remainingDebt = null,Object? prepaymentFeeRate = null,Object? payoffAmountNeeded = null,Object? isPayoffMonth = null,}) {
  return _then(MonthlyScheduleItem(
monthIndex: null == monthIndex ? _self.monthIndex : monthIndex // ignore: cast_nullable_to_non_nullable
as int,monthKey: null == monthKey ? _self.monthKey : monthKey // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,isActual: null == isActual ? _self.isActual : isActual // ignore: cast_nullable_to_non_nullable
as bool,appliedAnnualRate: null == appliedAnnualRate ? _self.appliedAnnualRate : appliedAnnualRate // ignore: cast_nullable_to_non_nullable
as double,principalPayment: null == principalPayment ? _self.principalPayment : principalPayment // ignore: cast_nullable_to_non_nullable
as double,interestPayment: null == interestPayment ? _self.interestPayment : interestPayment // ignore: cast_nullable_to_non_nullable
as double,cardInstallmentPayment: null == cardInstallmentPayment ? _self.cardInstallmentPayment : cardInstallmentPayment // ignore: cast_nullable_to_non_nullable
as double,cardConversionFeePayment: null == cardConversionFeePayment ? _self.cardConversionFeePayment : cardConversionFeePayment // ignore: cast_nullable_to_non_nullable
as double,maintenanceCost: null == maintenanceCost ? _self.maintenanceCost : maintenanceCost // ignore: cast_nullable_to_non_nullable
as double,bodyInsuranceCost: null == bodyInsuranceCost ? _self.bodyInsuranceCost : bodyInsuranceCost // ignore: cast_nullable_to_non_nullable
as double,extraRecurringCost: null == extraRecurringCost ? _self.extraRecurringCost : extraRecurringCost // ignore: cast_nullable_to_non_nullable
as double,totalRequiredPayment: null == totalRequiredPayment ? _self.totalRequiredPayment : totalRequiredPayment // ignore: cast_nullable_to_non_nullable
as double,grossIncome: null == grossIncome ? _self.grossIncome : grossIncome // ignore: cast_nullable_to_non_nullable
as double,taxAmount: null == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as double,operatingExpenses: null == operatingExpenses ? _self.operatingExpenses : operatingExpenses // ignore: cast_nullable_to_non_nullable
as double,cashIn: null == cashIn ? _self.cashIn : cashIn // ignore: cast_nullable_to_non_nullable
as double,monthlySurplus: null == monthlySurplus ? _self.monthlySurplus : monthlySurplus // ignore: cast_nullable_to_non_nullable
as double,directSavingsDelta: null == directSavingsDelta ? _self.directSavingsDelta : directSavingsDelta // ignore: cast_nullable_to_non_nullable
as double,savingsInterestEarned: null == savingsInterestEarned ? _self.savingsInterestEarned : savingsInterestEarned // ignore: cast_nullable_to_non_nullable
as double,totalMonthlySavingsAdded: null == totalMonthlySavingsAdded ? _self.totalMonthlySavingsAdded : totalMonthlySavingsAdded // ignore: cast_nullable_to_non_nullable
as double,lumpSumFundBalance: null == lumpSumFundBalance ? _self.lumpSumFundBalance : lumpSumFundBalance // ignore: cast_nullable_to_non_nullable
as double,remainingDebt: null == remainingDebt ? _self.remainingDebt : remainingDebt // ignore: cast_nullable_to_non_nullable
as double,prepaymentFeeRate: null == prepaymentFeeRate ? _self.prepaymentFeeRate : prepaymentFeeRate // ignore: cast_nullable_to_non_nullable
as double,payoffAmountNeeded: null == payoffAmountNeeded ? _self.payoffAmountNeeded : payoffAmountNeeded // ignore: cast_nullable_to_non_nullable
as double,isPayoffMonth: null == isPayoffMonth ? _self.isPayoffMonth : isPayoffMonth // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthlyScheduleItem].
extension MonthlyScheduleItemPatterns on MonthlyScheduleItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyScheduleItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyScheduleItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyScheduleItem value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyScheduleItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyScheduleItem value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyScheduleItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int monthIndex,  String monthKey,  DateTime date,  bool isActual,  double appliedAnnualRate,  double principalPayment,  double interestPayment,  double cardInstallmentPayment,  double cardConversionFeePayment,  double maintenanceCost,  double bodyInsuranceCost,  double extraRecurringCost,  double totalRequiredPayment,  double grossIncome,  double taxAmount,  double operatingExpenses,  double cashIn,  double monthlySurplus,  double directSavingsDelta,  double savingsInterestEarned,  double totalMonthlySavingsAdded,  double lumpSumFundBalance,  double remainingDebt,  double prepaymentFeeRate,  double payoffAmountNeeded,  bool isPayoffMonth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyScheduleItem() when $default != null:
return $default(_that.monthIndex,_that.monthKey,_that.date,_that.isActual,_that.appliedAnnualRate,_that.principalPayment,_that.interestPayment,_that.cardInstallmentPayment,_that.cardConversionFeePayment,_that.maintenanceCost,_that.bodyInsuranceCost,_that.extraRecurringCost,_that.totalRequiredPayment,_that.grossIncome,_that.taxAmount,_that.operatingExpenses,_that.cashIn,_that.monthlySurplus,_that.directSavingsDelta,_that.savingsInterestEarned,_that.totalMonthlySavingsAdded,_that.lumpSumFundBalance,_that.remainingDebt,_that.prepaymentFeeRate,_that.payoffAmountNeeded,_that.isPayoffMonth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int monthIndex,  String monthKey,  DateTime date,  bool isActual,  double appliedAnnualRate,  double principalPayment,  double interestPayment,  double cardInstallmentPayment,  double cardConversionFeePayment,  double maintenanceCost,  double bodyInsuranceCost,  double extraRecurringCost,  double totalRequiredPayment,  double grossIncome,  double taxAmount,  double operatingExpenses,  double cashIn,  double monthlySurplus,  double directSavingsDelta,  double savingsInterestEarned,  double totalMonthlySavingsAdded,  double lumpSumFundBalance,  double remainingDebt,  double prepaymentFeeRate,  double payoffAmountNeeded,  bool isPayoffMonth)  $default,) {final _that = this;
switch (_that) {
case _MonthlyScheduleItem():
return $default(_that.monthIndex,_that.monthKey,_that.date,_that.isActual,_that.appliedAnnualRate,_that.principalPayment,_that.interestPayment,_that.cardInstallmentPayment,_that.cardConversionFeePayment,_that.maintenanceCost,_that.bodyInsuranceCost,_that.extraRecurringCost,_that.totalRequiredPayment,_that.grossIncome,_that.taxAmount,_that.operatingExpenses,_that.cashIn,_that.monthlySurplus,_that.directSavingsDelta,_that.savingsInterestEarned,_that.totalMonthlySavingsAdded,_that.lumpSumFundBalance,_that.remainingDebt,_that.prepaymentFeeRate,_that.payoffAmountNeeded,_that.isPayoffMonth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int monthIndex,  String monthKey,  DateTime date,  bool isActual,  double appliedAnnualRate,  double principalPayment,  double interestPayment,  double cardInstallmentPayment,  double cardConversionFeePayment,  double maintenanceCost,  double bodyInsuranceCost,  double extraRecurringCost,  double totalRequiredPayment,  double grossIncome,  double taxAmount,  double operatingExpenses,  double cashIn,  double monthlySurplus,  double directSavingsDelta,  double savingsInterestEarned,  double totalMonthlySavingsAdded,  double lumpSumFundBalance,  double remainingDebt,  double prepaymentFeeRate,  double payoffAmountNeeded,  bool isPayoffMonth)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyScheduleItem() when $default != null:
return $default(_that.monthIndex,_that.monthKey,_that.date,_that.isActual,_that.appliedAnnualRate,_that.principalPayment,_that.interestPayment,_that.cardInstallmentPayment,_that.cardConversionFeePayment,_that.maintenanceCost,_that.bodyInsuranceCost,_that.extraRecurringCost,_that.totalRequiredPayment,_that.grossIncome,_that.taxAmount,_that.operatingExpenses,_that.cashIn,_that.monthlySurplus,_that.directSavingsDelta,_that.savingsInterestEarned,_that.totalMonthlySavingsAdded,_that.lumpSumFundBalance,_that.remainingDebt,_that.prepaymentFeeRate,_that.payoffAmountNeeded,_that.isPayoffMonth);case _:
  return null;

}
}

}

/// @nodoc


class _MonthlyScheduleItem implements MonthlyScheduleItem {
  const _MonthlyScheduleItem({required this.monthIndex, required this.monthKey, required this.date, required this.isActual, required this.appliedAnnualRate, required this.principalPayment, required this.interestPayment, required this.cardInstallmentPayment, required this.cardConversionFeePayment, required this.maintenanceCost, required this.bodyInsuranceCost, this.extraRecurringCost = 0.0, required this.totalRequiredPayment, required this.grossIncome, required this.taxAmount, required this.operatingExpenses, required this.cashIn, required this.monthlySurplus, required this.directSavingsDelta, required this.savingsInterestEarned, required this.totalMonthlySavingsAdded, required this.lumpSumFundBalance, required this.remainingDebt, required this.prepaymentFeeRate, required this.payoffAmountNeeded, required this.isPayoffMonth});
  

@override final  int monthIndex;
@override final  String monthKey;
@override final  DateTime date;
@override final  bool isActual;
@override final  double appliedAnnualRate;
@override final  double principalPayment;
@override final  double interestPayment;
@override final  double cardInstallmentPayment;
@override final  double cardConversionFeePayment;
@override final  double maintenanceCost;
@override final  double bodyInsuranceCost;
@override@JsonKey() final  double extraRecurringCost;
@override final  double totalRequiredPayment;
@override final  double grossIncome;
@override final  double taxAmount;
@override final  double operatingExpenses;
@override final  double cashIn;
@override final  double monthlySurplus;
@override final  double directSavingsDelta;
@override final  double savingsInterestEarned;
@override final  double totalMonthlySavingsAdded;
@override final  double lumpSumFundBalance;
@override final  double remainingDebt;
@override final  double prepaymentFeeRate;
@override final  double payoffAmountNeeded;
@override final  bool isPayoffMonth;

/// Create a copy of MonthlyScheduleItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyScheduleItemCopyWith<_MonthlyScheduleItem> get copyWith => __$MonthlyScheduleItemCopyWithImpl<_MonthlyScheduleItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyScheduleItem&&(identical(other.monthIndex, monthIndex) || other.monthIndex == monthIndex)&&(identical(other.monthKey, monthKey) || other.monthKey == monthKey)&&(identical(other.date, date) || other.date == date)&&(identical(other.isActual, isActual) || other.isActual == isActual)&&(identical(other.appliedAnnualRate, appliedAnnualRate) || other.appliedAnnualRate == appliedAnnualRate)&&(identical(other.principalPayment, principalPayment) || other.principalPayment == principalPayment)&&(identical(other.interestPayment, interestPayment) || other.interestPayment == interestPayment)&&(identical(other.cardInstallmentPayment, cardInstallmentPayment) || other.cardInstallmentPayment == cardInstallmentPayment)&&(identical(other.cardConversionFeePayment, cardConversionFeePayment) || other.cardConversionFeePayment == cardConversionFeePayment)&&(identical(other.maintenanceCost, maintenanceCost) || other.maintenanceCost == maintenanceCost)&&(identical(other.bodyInsuranceCost, bodyInsuranceCost) || other.bodyInsuranceCost == bodyInsuranceCost)&&(identical(other.extraRecurringCost, extraRecurringCost) || other.extraRecurringCost == extraRecurringCost)&&(identical(other.totalRequiredPayment, totalRequiredPayment) || other.totalRequiredPayment == totalRequiredPayment)&&(identical(other.grossIncome, grossIncome) || other.grossIncome == grossIncome)&&(identical(other.taxAmount, taxAmount) || other.taxAmount == taxAmount)&&(identical(other.operatingExpenses, operatingExpenses) || other.operatingExpenses == operatingExpenses)&&(identical(other.cashIn, cashIn) || other.cashIn == cashIn)&&(identical(other.monthlySurplus, monthlySurplus) || other.monthlySurplus == monthlySurplus)&&(identical(other.directSavingsDelta, directSavingsDelta) || other.directSavingsDelta == directSavingsDelta)&&(identical(other.savingsInterestEarned, savingsInterestEarned) || other.savingsInterestEarned == savingsInterestEarned)&&(identical(other.totalMonthlySavingsAdded, totalMonthlySavingsAdded) || other.totalMonthlySavingsAdded == totalMonthlySavingsAdded)&&(identical(other.lumpSumFundBalance, lumpSumFundBalance) || other.lumpSumFundBalance == lumpSumFundBalance)&&(identical(other.remainingDebt, remainingDebt) || other.remainingDebt == remainingDebt)&&(identical(other.prepaymentFeeRate, prepaymentFeeRate) || other.prepaymentFeeRate == prepaymentFeeRate)&&(identical(other.payoffAmountNeeded, payoffAmountNeeded) || other.payoffAmountNeeded == payoffAmountNeeded)&&(identical(other.isPayoffMonth, isPayoffMonth) || other.isPayoffMonth == isPayoffMonth));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,monthIndex,monthKey,date,isActual,appliedAnnualRate,principalPayment,interestPayment,cardInstallmentPayment,cardConversionFeePayment,maintenanceCost,bodyInsuranceCost,extraRecurringCost,totalRequiredPayment,grossIncome,taxAmount,operatingExpenses,cashIn,monthlySurplus,directSavingsDelta,savingsInterestEarned,totalMonthlySavingsAdded,lumpSumFundBalance,remainingDebt,prepaymentFeeRate,payoffAmountNeeded,isPayoffMonth]);
}

@override
String toString() {
    return 'MonthlyScheduleItem(monthIndex: $monthIndex, monthKey: $monthKey, date: $date, isActual: $isActual, appliedAnnualRate: $appliedAnnualRate, principalPayment: $principalPayment, interestPayment: $interestPayment, cardInstallmentPayment: $cardInstallmentPayment, cardConversionFeePayment: $cardConversionFeePayment, maintenanceCost: $maintenanceCost, bodyInsuranceCost: $bodyInsuranceCost, extraRecurringCost: $extraRecurringCost, totalRequiredPayment: $totalRequiredPayment, grossIncome: $grossIncome, taxAmount: $taxAmount, operatingExpenses: $operatingExpenses, cashIn: $cashIn, monthlySurplus: $monthlySurplus, directSavingsDelta: $directSavingsDelta, savingsInterestEarned: $savingsInterestEarned, totalMonthlySavingsAdded: $totalMonthlySavingsAdded, lumpSumFundBalance: $lumpSumFundBalance, remainingDebt: $remainingDebt, prepaymentFeeRate: $prepaymentFeeRate, payoffAmountNeeded: $payoffAmountNeeded, isPayoffMonth: $isPayoffMonth)';
}


}

/// @nodoc
abstract mixin class _$MonthlyScheduleItemCopyWith<$Res> implements $MonthlyScheduleItemCopyWith<$Res> {
  factory _$MonthlyScheduleItemCopyWith(_MonthlyScheduleItem value, $Res Function(_MonthlyScheduleItem) _then) = __$MonthlyScheduleItemCopyWithImpl;
@override @useResult
$Res call({
 int monthIndex, String monthKey, DateTime date, bool isActual, double appliedAnnualRate, double principalPayment, double interestPayment, double cardInstallmentPayment, double cardConversionFeePayment, double maintenanceCost, double bodyInsuranceCost, double extraRecurringCost, double totalRequiredPayment, double grossIncome, double taxAmount, double operatingExpenses, double cashIn, double monthlySurplus, double directSavingsDelta, double savingsInterestEarned, double totalMonthlySavingsAdded, double lumpSumFundBalance, double remainingDebt, double prepaymentFeeRate, double payoffAmountNeeded, bool isPayoffMonth
});




}
/// @nodoc
class __$MonthlyScheduleItemCopyWithImpl<$Res>
    implements _$MonthlyScheduleItemCopyWith<$Res> {
  __$MonthlyScheduleItemCopyWithImpl(this._self, this._then);

  final _MonthlyScheduleItem _self;
  final $Res Function(_MonthlyScheduleItem) _then;

/// Create a copy of MonthlyScheduleItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? monthIndex = null,Object? monthKey = null,Object? date = null,Object? isActual = null,Object? appliedAnnualRate = null,Object? principalPayment = null,Object? interestPayment = null,Object? cardInstallmentPayment = null,Object? cardConversionFeePayment = null,Object? maintenanceCost = null,Object? bodyInsuranceCost = null,Object? extraRecurringCost = null,Object? totalRequiredPayment = null,Object? grossIncome = null,Object? taxAmount = null,Object? operatingExpenses = null,Object? cashIn = null,Object? monthlySurplus = null,Object? directSavingsDelta = null,Object? savingsInterestEarned = null,Object? totalMonthlySavingsAdded = null,Object? lumpSumFundBalance = null,Object? remainingDebt = null,Object? prepaymentFeeRate = null,Object? payoffAmountNeeded = null,Object? isPayoffMonth = null,}) {
  return _then(_MonthlyScheduleItem(
monthIndex: null == monthIndex ? _self.monthIndex : monthIndex // ignore: cast_nullable_to_non_nullable
as int,monthKey: null == monthKey ? _self.monthKey : monthKey // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,isActual: null == isActual ? _self.isActual : isActual // ignore: cast_nullable_to_non_nullable
as bool,appliedAnnualRate: null == appliedAnnualRate ? _self.appliedAnnualRate : appliedAnnualRate // ignore: cast_nullable_to_non_nullable
as double,principalPayment: null == principalPayment ? _self.principalPayment : principalPayment // ignore: cast_nullable_to_non_nullable
as double,interestPayment: null == interestPayment ? _self.interestPayment : interestPayment // ignore: cast_nullable_to_non_nullable
as double,cardInstallmentPayment: null == cardInstallmentPayment ? _self.cardInstallmentPayment : cardInstallmentPayment // ignore: cast_nullable_to_non_nullable
as double,cardConversionFeePayment: null == cardConversionFeePayment ? _self.cardConversionFeePayment : cardConversionFeePayment // ignore: cast_nullable_to_non_nullable
as double,maintenanceCost: null == maintenanceCost ? _self.maintenanceCost : maintenanceCost // ignore: cast_nullable_to_non_nullable
as double,bodyInsuranceCost: null == bodyInsuranceCost ? _self.bodyInsuranceCost : bodyInsuranceCost // ignore: cast_nullable_to_non_nullable
as double,extraRecurringCost: null == extraRecurringCost ? _self.extraRecurringCost : extraRecurringCost // ignore: cast_nullable_to_non_nullable
as double,totalRequiredPayment: null == totalRequiredPayment ? _self.totalRequiredPayment : totalRequiredPayment // ignore: cast_nullable_to_non_nullable
as double,grossIncome: null == grossIncome ? _self.grossIncome : grossIncome // ignore: cast_nullable_to_non_nullable
as double,taxAmount: null == taxAmount ? _self.taxAmount : taxAmount // ignore: cast_nullable_to_non_nullable
as double,operatingExpenses: null == operatingExpenses ? _self.operatingExpenses : operatingExpenses // ignore: cast_nullable_to_non_nullable
as double,cashIn: null == cashIn ? _self.cashIn : cashIn // ignore: cast_nullable_to_non_nullable
as double,monthlySurplus: null == monthlySurplus ? _self.monthlySurplus : monthlySurplus // ignore: cast_nullable_to_non_nullable
as double,directSavingsDelta: null == directSavingsDelta ? _self.directSavingsDelta : directSavingsDelta // ignore: cast_nullable_to_non_nullable
as double,savingsInterestEarned: null == savingsInterestEarned ? _self.savingsInterestEarned : savingsInterestEarned // ignore: cast_nullable_to_non_nullable
as double,totalMonthlySavingsAdded: null == totalMonthlySavingsAdded ? _self.totalMonthlySavingsAdded : totalMonthlySavingsAdded // ignore: cast_nullable_to_non_nullable
as double,lumpSumFundBalance: null == lumpSumFundBalance ? _self.lumpSumFundBalance : lumpSumFundBalance // ignore: cast_nullable_to_non_nullable
as double,remainingDebt: null == remainingDebt ? _self.remainingDebt : remainingDebt // ignore: cast_nullable_to_non_nullable
as double,prepaymentFeeRate: null == prepaymentFeeRate ? _self.prepaymentFeeRate : prepaymentFeeRate // ignore: cast_nullable_to_non_nullable
as double,payoffAmountNeeded: null == payoffAmountNeeded ? _self.payoffAmountNeeded : payoffAmountNeeded // ignore: cast_nullable_to_non_nullable
as double,isPayoffMonth: null == isPayoffMonth ? _self.isPayoffMonth : isPayoffMonth // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
