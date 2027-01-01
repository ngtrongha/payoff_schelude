// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loan_setup_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RateMilestoneDraft {

 int get effectiveMonth; double get annualRate; String get note;
/// Create a copy of RateMilestoneDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RateMilestoneDraftCopyWith<RateMilestoneDraft> get copyWith => _$RateMilestoneDraftCopyWithImpl<RateMilestoneDraft>(this as RateMilestoneDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RateMilestoneDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RateMilestoneDraft&&(identical(other.effectiveMonth, _this.effectiveMonth) || other.effectiveMonth == _this.effectiveMonth)&&(identical(other.annualRate, _this.annualRate) || other.annualRate == _this.annualRate)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as RateMilestoneDraft;
  return Object.hash(runtimeType,_this.effectiveMonth,_this.annualRate,_this.note);
}

@override
String toString() {
  final _this = this as RateMilestoneDraft;
  return 'RateMilestoneDraft(effectiveMonth: ${_this.effectiveMonth}, annualRate: ${_this.annualRate}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $RateMilestoneDraftCopyWith<$Res>  {
  factory $RateMilestoneDraftCopyWith(RateMilestoneDraft value, $Res Function(RateMilestoneDraft) _then) = _$RateMilestoneDraftCopyWithImpl;
@useResult
$Res call({
 int effectiveMonth, double annualRate, String note
});




}
/// @nodoc
class _$RateMilestoneDraftCopyWithImpl<$Res>
    implements $RateMilestoneDraftCopyWith<$Res> {
  _$RateMilestoneDraftCopyWithImpl(this._self, this._then);

  final RateMilestoneDraft _self;
  final $Res Function(RateMilestoneDraft) _then;

/// Create a copy of RateMilestoneDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? effectiveMonth = null,Object? annualRate = null,Object? note = null,}) {
  return _then(RateMilestoneDraft(
effectiveMonth: null == effectiveMonth ? _self.effectiveMonth : effectiveMonth // ignore: cast_nullable_to_non_nullable
as int,annualRate: null == annualRate ? _self.annualRate : annualRate // ignore: cast_nullable_to_non_nullable
as double,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RateMilestoneDraft].
extension RateMilestoneDraftPatterns on RateMilestoneDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RateMilestoneDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RateMilestoneDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RateMilestoneDraft value)  $default,){
final _that = this;
switch (_that) {
case _RateMilestoneDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RateMilestoneDraft value)?  $default,){
final _that = this;
switch (_that) {
case _RateMilestoneDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int effectiveMonth,  double annualRate,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RateMilestoneDraft() when $default != null:
return $default(_that.effectiveMonth,_that.annualRate,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int effectiveMonth,  double annualRate,  String note)  $default,) {final _that = this;
switch (_that) {
case _RateMilestoneDraft():
return $default(_that.effectiveMonth,_that.annualRate,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int effectiveMonth,  double annualRate,  String note)?  $default,) {final _that = this;
switch (_that) {
case _RateMilestoneDraft() when $default != null:
return $default(_that.effectiveMonth,_that.annualRate,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _RateMilestoneDraft implements RateMilestoneDraft {
  const _RateMilestoneDraft({required this.effectiveMonth, required this.annualRate, this.note = ''});
  

@override final  int effectiveMonth;
@override final  double annualRate;
@override@JsonKey() final  String note;

/// Create a copy of RateMilestoneDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RateMilestoneDraftCopyWith<_RateMilestoneDraft> get copyWith => __$RateMilestoneDraftCopyWithImpl<_RateMilestoneDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RateMilestoneDraft&&(identical(other.effectiveMonth, effectiveMonth) || other.effectiveMonth == effectiveMonth)&&(identical(other.annualRate, annualRate) || other.annualRate == annualRate)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,effectiveMonth,annualRate,note);
}

@override
String toString() {
    return 'RateMilestoneDraft(effectiveMonth: $effectiveMonth, annualRate: $annualRate, note: $note)';
}


}

/// @nodoc
abstract mixin class _$RateMilestoneDraftCopyWith<$Res> implements $RateMilestoneDraftCopyWith<$Res> {
  factory _$RateMilestoneDraftCopyWith(_RateMilestoneDraft value, $Res Function(_RateMilestoneDraft) _then) = __$RateMilestoneDraftCopyWithImpl;
@override @useResult
$Res call({
 int effectiveMonth, double annualRate, String note
});




}
/// @nodoc
class __$RateMilestoneDraftCopyWithImpl<$Res>
    implements _$RateMilestoneDraftCopyWith<$Res> {
  __$RateMilestoneDraftCopyWithImpl(this._self, this._then);

  final _RateMilestoneDraft _self;
  final $Res Function(_RateMilestoneDraft) _then;

/// Create a copy of RateMilestoneDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? effectiveMonth = null,Object? annualRate = null,Object? note = null,}) {
  return _then(_RateMilestoneDraft(
effectiveMonth: null == effectiveMonth ? _self.effectiveMonth : effectiveMonth // ignore: cast_nullable_to_non_nullable
as int,annualRate: null == annualRate ? _self.annualRate : annualRate // ignore: cast_nullable_to_non_nullable
as double,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$LoanSetupState {

 int get currentStep; String get vehicleName; double get principal; int get termMonths; DateTime get startDate; double get initialSavings; double get expectedMonthlyNetIncome; List<RateMilestoneDraft> get interestRates; double get savingsInterestRate; double get feeYear1; double get feeYear2; double get feeYear3; double get feeYear4Plus; double get taxRate; double get monthlyMaintenance; CostFrequency get maintenanceFrequency; double get bodyInsuranceMonthly; CostFrequency get bodyInsuranceFrequency; int get bodyInsuranceStartMonth; List<RecurringCostItem> get recurringCosts; bool get hasCardInstallment; String get cardName; double get cardTotalAmount; int get cardTermMonths; double get cardConversionFee; DateTime get cardStartDate; bool get isSubmitting; bool get completed; String? get errorMessage;
/// Create a copy of LoanSetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoanSetupStateCopyWith<LoanSetupState> get copyWith => _$LoanSetupStateCopyWithImpl<LoanSetupState>(this as LoanSetupState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LoanSetupState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoanSetupState&&(identical(other.currentStep, _this.currentStep) || other.currentStep == _this.currentStep)&&(identical(other.vehicleName, _this.vehicleName) || other.vehicleName == _this.vehicleName)&&(identical(other.principal, _this.principal) || other.principal == _this.principal)&&(identical(other.termMonths, _this.termMonths) || other.termMonths == _this.termMonths)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.initialSavings, _this.initialSavings) || other.initialSavings == _this.initialSavings)&&(identical(other.expectedMonthlyNetIncome, _this.expectedMonthlyNetIncome) || other.expectedMonthlyNetIncome == _this.expectedMonthlyNetIncome)&&const DeepCollectionEquality().equals(other.interestRates, _this.interestRates)&&(identical(other.savingsInterestRate, _this.savingsInterestRate) || other.savingsInterestRate == _this.savingsInterestRate)&&(identical(other.feeYear1, _this.feeYear1) || other.feeYear1 == _this.feeYear1)&&(identical(other.feeYear2, _this.feeYear2) || other.feeYear2 == _this.feeYear2)&&(identical(other.feeYear3, _this.feeYear3) || other.feeYear3 == _this.feeYear3)&&(identical(other.feeYear4Plus, _this.feeYear4Plus) || other.feeYear4Plus == _this.feeYear4Plus)&&(identical(other.taxRate, _this.taxRate) || other.taxRate == _this.taxRate)&&(identical(other.monthlyMaintenance, _this.monthlyMaintenance) || other.monthlyMaintenance == _this.monthlyMaintenance)&&(identical(other.maintenanceFrequency, _this.maintenanceFrequency) || other.maintenanceFrequency == _this.maintenanceFrequency)&&(identical(other.bodyInsuranceMonthly, _this.bodyInsuranceMonthly) || other.bodyInsuranceMonthly == _this.bodyInsuranceMonthly)&&(identical(other.bodyInsuranceFrequency, _this.bodyInsuranceFrequency) || other.bodyInsuranceFrequency == _this.bodyInsuranceFrequency)&&(identical(other.bodyInsuranceStartMonth, _this.bodyInsuranceStartMonth) || other.bodyInsuranceStartMonth == _this.bodyInsuranceStartMonth)&&const DeepCollectionEquality().equals(other.recurringCosts, _this.recurringCosts)&&(identical(other.hasCardInstallment, _this.hasCardInstallment) || other.hasCardInstallment == _this.hasCardInstallment)&&(identical(other.cardName, _this.cardName) || other.cardName == _this.cardName)&&(identical(other.cardTotalAmount, _this.cardTotalAmount) || other.cardTotalAmount == _this.cardTotalAmount)&&(identical(other.cardTermMonths, _this.cardTermMonths) || other.cardTermMonths == _this.cardTermMonths)&&(identical(other.cardConversionFee, _this.cardConversionFee) || other.cardConversionFee == _this.cardConversionFee)&&(identical(other.cardStartDate, _this.cardStartDate) || other.cardStartDate == _this.cardStartDate)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as LoanSetupState;
  return Object.hashAll([runtimeType,_this.currentStep,_this.vehicleName,_this.principal,_this.termMonths,_this.startDate,_this.initialSavings,_this.expectedMonthlyNetIncome,const DeepCollectionEquality().hash(_this.interestRates),_this.savingsInterestRate,_this.feeYear1,_this.feeYear2,_this.feeYear3,_this.feeYear4Plus,_this.taxRate,_this.monthlyMaintenance,_this.maintenanceFrequency,_this.bodyInsuranceMonthly,_this.bodyInsuranceFrequency,_this.bodyInsuranceStartMonth,const DeepCollectionEquality().hash(_this.recurringCosts),_this.hasCardInstallment,_this.cardName,_this.cardTotalAmount,_this.cardTermMonths,_this.cardConversionFee,_this.cardStartDate,_this.isSubmitting,_this.completed,_this.errorMessage]);
}

@override
String toString() {
  final _this = this as LoanSetupState;
  return 'LoanSetupState(currentStep: ${_this.currentStep}, vehicleName: ${_this.vehicleName}, principal: ${_this.principal}, termMonths: ${_this.termMonths}, startDate: ${_this.startDate}, initialSavings: ${_this.initialSavings}, expectedMonthlyNetIncome: ${_this.expectedMonthlyNetIncome}, interestRates: ${_this.interestRates}, savingsInterestRate: ${_this.savingsInterestRate}, feeYear1: ${_this.feeYear1}, feeYear2: ${_this.feeYear2}, feeYear3: ${_this.feeYear3}, feeYear4Plus: ${_this.feeYear4Plus}, taxRate: ${_this.taxRate}, monthlyMaintenance: ${_this.monthlyMaintenance}, maintenanceFrequency: ${_this.maintenanceFrequency}, bodyInsuranceMonthly: ${_this.bodyInsuranceMonthly}, bodyInsuranceFrequency: ${_this.bodyInsuranceFrequency}, bodyInsuranceStartMonth: ${_this.bodyInsuranceStartMonth}, recurringCosts: ${_this.recurringCosts}, hasCardInstallment: ${_this.hasCardInstallment}, cardName: ${_this.cardName}, cardTotalAmount: ${_this.cardTotalAmount}, cardTermMonths: ${_this.cardTermMonths}, cardConversionFee: ${_this.cardConversionFee}, cardStartDate: ${_this.cardStartDate}, isSubmitting: ${_this.isSubmitting}, completed: ${_this.completed}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $LoanSetupStateCopyWith<$Res>  {
  factory $LoanSetupStateCopyWith(LoanSetupState value, $Res Function(LoanSetupState) _then) = _$LoanSetupStateCopyWithImpl;
@useResult
$Res call({
 int currentStep, String vehicleName, double principal, int termMonths, DateTime startDate, double initialSavings, double expectedMonthlyNetIncome, List<RateMilestoneDraft> interestRates, double savingsInterestRate, double feeYear1, double feeYear2, double feeYear3, double feeYear4Plus, double taxRate, double monthlyMaintenance, CostFrequency maintenanceFrequency, double bodyInsuranceMonthly, CostFrequency bodyInsuranceFrequency, int bodyInsuranceStartMonth, List<RecurringCostItem> recurringCosts, bool hasCardInstallment, String cardName, double cardTotalAmount, int cardTermMonths, double cardConversionFee, DateTime cardStartDate, bool isSubmitting, bool completed, String? errorMessage
});




}
/// @nodoc
class _$LoanSetupStateCopyWithImpl<$Res>
    implements $LoanSetupStateCopyWith<$Res> {
  _$LoanSetupStateCopyWithImpl(this._self, this._then);

  final LoanSetupState _self;
  final $Res Function(LoanSetupState) _then;

/// Create a copy of LoanSetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentStep = null,Object? vehicleName = null,Object? principal = null,Object? termMonths = null,Object? startDate = null,Object? initialSavings = null,Object? expectedMonthlyNetIncome = null,Object? interestRates = null,Object? savingsInterestRate = null,Object? feeYear1 = null,Object? feeYear2 = null,Object? feeYear3 = null,Object? feeYear4Plus = null,Object? taxRate = null,Object? monthlyMaintenance = null,Object? maintenanceFrequency = null,Object? bodyInsuranceMonthly = null,Object? bodyInsuranceFrequency = null,Object? bodyInsuranceStartMonth = null,Object? recurringCosts = null,Object? hasCardInstallment = null,Object? cardName = null,Object? cardTotalAmount = null,Object? cardTermMonths = null,Object? cardConversionFee = null,Object? cardStartDate = null,Object? isSubmitting = null,Object? completed = null,Object? errorMessage = freezed,}) {
  return _then(LoanSetupState(
currentStep: null == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as int,vehicleName: null == vehicleName ? _self.vehicleName : vehicleName // ignore: cast_nullable_to_non_nullable
as String,principal: null == principal ? _self.principal : principal // ignore: cast_nullable_to_non_nullable
as double,termMonths: null == termMonths ? _self.termMonths : termMonths // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,initialSavings: null == initialSavings ? _self.initialSavings : initialSavings // ignore: cast_nullable_to_non_nullable
as double,expectedMonthlyNetIncome: null == expectedMonthlyNetIncome ? _self.expectedMonthlyNetIncome : expectedMonthlyNetIncome // ignore: cast_nullable_to_non_nullable
as double,interestRates: null == interestRates ? _self.interestRates : interestRates // ignore: cast_nullable_to_non_nullable
as List<RateMilestoneDraft>,savingsInterestRate: null == savingsInterestRate ? _self.savingsInterestRate : savingsInterestRate // ignore: cast_nullable_to_non_nullable
as double,feeYear1: null == feeYear1 ? _self.feeYear1 : feeYear1 // ignore: cast_nullable_to_non_nullable
as double,feeYear2: null == feeYear2 ? _self.feeYear2 : feeYear2 // ignore: cast_nullable_to_non_nullable
as double,feeYear3: null == feeYear3 ? _self.feeYear3 : feeYear3 // ignore: cast_nullable_to_non_nullable
as double,feeYear4Plus: null == feeYear4Plus ? _self.feeYear4Plus : feeYear4Plus // ignore: cast_nullable_to_non_nullable
as double,taxRate: null == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as double,monthlyMaintenance: null == monthlyMaintenance ? _self.monthlyMaintenance : monthlyMaintenance // ignore: cast_nullable_to_non_nullable
as double,maintenanceFrequency: null == maintenanceFrequency ? _self.maintenanceFrequency : maintenanceFrequency // ignore: cast_nullable_to_non_nullable
as CostFrequency,bodyInsuranceMonthly: null == bodyInsuranceMonthly ? _self.bodyInsuranceMonthly : bodyInsuranceMonthly // ignore: cast_nullable_to_non_nullable
as double,bodyInsuranceFrequency: null == bodyInsuranceFrequency ? _self.bodyInsuranceFrequency : bodyInsuranceFrequency // ignore: cast_nullable_to_non_nullable
as CostFrequency,bodyInsuranceStartMonth: null == bodyInsuranceStartMonth ? _self.bodyInsuranceStartMonth : bodyInsuranceStartMonth // ignore: cast_nullable_to_non_nullable
as int,recurringCosts: null == recurringCosts ? _self.recurringCosts : recurringCosts // ignore: cast_nullable_to_non_nullable
as List<RecurringCostItem>,hasCardInstallment: null == hasCardInstallment ? _self.hasCardInstallment : hasCardInstallment // ignore: cast_nullable_to_non_nullable
as bool,cardName: null == cardName ? _self.cardName : cardName // ignore: cast_nullable_to_non_nullable
as String,cardTotalAmount: null == cardTotalAmount ? _self.cardTotalAmount : cardTotalAmount // ignore: cast_nullable_to_non_nullable
as double,cardTermMonths: null == cardTermMonths ? _self.cardTermMonths : cardTermMonths // ignore: cast_nullable_to_non_nullable
as int,cardConversionFee: null == cardConversionFee ? _self.cardConversionFee : cardConversionFee // ignore: cast_nullable_to_non_nullable
as double,cardStartDate: null == cardStartDate ? _self.cardStartDate : cardStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LoanSetupState].
extension LoanSetupStatePatterns on LoanSetupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoanSetupState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoanSetupState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoanSetupState value)  $default,){
final _that = this;
switch (_that) {
case _LoanSetupState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoanSetupState value)?  $default,){
final _that = this;
switch (_that) {
case _LoanSetupState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int currentStep,  String vehicleName,  double principal,  int termMonths,  DateTime startDate,  double initialSavings,  double expectedMonthlyNetIncome,  List<RateMilestoneDraft> interestRates,  double savingsInterestRate,  double feeYear1,  double feeYear2,  double feeYear3,  double feeYear4Plus,  double taxRate,  double monthlyMaintenance,  CostFrequency maintenanceFrequency,  double bodyInsuranceMonthly,  CostFrequency bodyInsuranceFrequency,  int bodyInsuranceStartMonth,  List<RecurringCostItem> recurringCosts,  bool hasCardInstallment,  String cardName,  double cardTotalAmount,  int cardTermMonths,  double cardConversionFee,  DateTime cardStartDate,  bool isSubmitting,  bool completed,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoanSetupState() when $default != null:
return $default(_that.currentStep,_that.vehicleName,_that.principal,_that.termMonths,_that.startDate,_that.initialSavings,_that.expectedMonthlyNetIncome,_that.interestRates,_that.savingsInterestRate,_that.feeYear1,_that.feeYear2,_that.feeYear3,_that.feeYear4Plus,_that.taxRate,_that.monthlyMaintenance,_that.maintenanceFrequency,_that.bodyInsuranceMonthly,_that.bodyInsuranceFrequency,_that.bodyInsuranceStartMonth,_that.recurringCosts,_that.hasCardInstallment,_that.cardName,_that.cardTotalAmount,_that.cardTermMonths,_that.cardConversionFee,_that.cardStartDate,_that.isSubmitting,_that.completed,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int currentStep,  String vehicleName,  double principal,  int termMonths,  DateTime startDate,  double initialSavings,  double expectedMonthlyNetIncome,  List<RateMilestoneDraft> interestRates,  double savingsInterestRate,  double feeYear1,  double feeYear2,  double feeYear3,  double feeYear4Plus,  double taxRate,  double monthlyMaintenance,  CostFrequency maintenanceFrequency,  double bodyInsuranceMonthly,  CostFrequency bodyInsuranceFrequency,  int bodyInsuranceStartMonth,  List<RecurringCostItem> recurringCosts,  bool hasCardInstallment,  String cardName,  double cardTotalAmount,  int cardTermMonths,  double cardConversionFee,  DateTime cardStartDate,  bool isSubmitting,  bool completed,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _LoanSetupState():
return $default(_that.currentStep,_that.vehicleName,_that.principal,_that.termMonths,_that.startDate,_that.initialSavings,_that.expectedMonthlyNetIncome,_that.interestRates,_that.savingsInterestRate,_that.feeYear1,_that.feeYear2,_that.feeYear3,_that.feeYear4Plus,_that.taxRate,_that.monthlyMaintenance,_that.maintenanceFrequency,_that.bodyInsuranceMonthly,_that.bodyInsuranceFrequency,_that.bodyInsuranceStartMonth,_that.recurringCosts,_that.hasCardInstallment,_that.cardName,_that.cardTotalAmount,_that.cardTermMonths,_that.cardConversionFee,_that.cardStartDate,_that.isSubmitting,_that.completed,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int currentStep,  String vehicleName,  double principal,  int termMonths,  DateTime startDate,  double initialSavings,  double expectedMonthlyNetIncome,  List<RateMilestoneDraft> interestRates,  double savingsInterestRate,  double feeYear1,  double feeYear2,  double feeYear3,  double feeYear4Plus,  double taxRate,  double monthlyMaintenance,  CostFrequency maintenanceFrequency,  double bodyInsuranceMonthly,  CostFrequency bodyInsuranceFrequency,  int bodyInsuranceStartMonth,  List<RecurringCostItem> recurringCosts,  bool hasCardInstallment,  String cardName,  double cardTotalAmount,  int cardTermMonths,  double cardConversionFee,  DateTime cardStartDate,  bool isSubmitting,  bool completed,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _LoanSetupState() when $default != null:
return $default(_that.currentStep,_that.vehicleName,_that.principal,_that.termMonths,_that.startDate,_that.initialSavings,_that.expectedMonthlyNetIncome,_that.interestRates,_that.savingsInterestRate,_that.feeYear1,_that.feeYear2,_that.feeYear3,_that.feeYear4Plus,_that.taxRate,_that.monthlyMaintenance,_that.maintenanceFrequency,_that.bodyInsuranceMonthly,_that.bodyInsuranceFrequency,_that.bodyInsuranceStartMonth,_that.recurringCosts,_that.hasCardInstallment,_that.cardName,_that.cardTotalAmount,_that.cardTermMonths,_that.cardConversionFee,_that.cardStartDate,_that.isSubmitting,_that.completed,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _LoanSetupState implements LoanSetupState {
  const _LoanSetupState({this.currentStep = 0, this.vehicleName = '', this.principal = 0.0, this.termMonths = 0, required this.startDate, this.initialSavings = 0.0, this.expectedMonthlyNetIncome = 0.0,  List<RateMilestoneDraft> interestRates = const [], this.savingsInterestRate = 0.0, this.feeYear1 = 0.0, this.feeYear2 = 0.0, this.feeYear3 = 0.0, this.feeYear4Plus = 0.0, this.taxRate = 0.0, this.monthlyMaintenance = 0.0, this.maintenanceFrequency = CostFrequency.monthly, this.bodyInsuranceMonthly = 0.0, this.bodyInsuranceFrequency = CostFrequency.yearly, this.bodyInsuranceStartMonth = 25,  List<RecurringCostItem> recurringCosts = const [], this.hasCardInstallment = false, this.cardName = '', this.cardTotalAmount = 0.0, this.cardTermMonths = 12, this.cardConversionFee = 0.0, required this.cardStartDate, this.isSubmitting = false, this.completed = false, this.errorMessage}): _interestRates = interestRates,_recurringCosts = recurringCosts;
  

@override@JsonKey() final  int currentStep;
@override@JsonKey() final  String vehicleName;
@override@JsonKey() final  double principal;
@override@JsonKey() final  int termMonths;
@override final  DateTime startDate;
@override@JsonKey() final  double initialSavings;
@override@JsonKey() final  double expectedMonthlyNetIncome;
 final  List<RateMilestoneDraft> _interestRates;
@override@JsonKey() List<RateMilestoneDraft> get interestRates {
  if (_interestRates is EqualUnmodifiableListView) return _interestRates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interestRates);
}

@override@JsonKey() final  double savingsInterestRate;
@override@JsonKey() final  double feeYear1;
@override@JsonKey() final  double feeYear2;
@override@JsonKey() final  double feeYear3;
@override@JsonKey() final  double feeYear4Plus;
@override@JsonKey() final  double taxRate;
@override@JsonKey() final  double monthlyMaintenance;
@override@JsonKey() final  CostFrequency maintenanceFrequency;
@override@JsonKey() final  double bodyInsuranceMonthly;
@override@JsonKey() final  CostFrequency bodyInsuranceFrequency;
@override@JsonKey() final  int bodyInsuranceStartMonth;
 final  List<RecurringCostItem> _recurringCosts;
@override@JsonKey() List<RecurringCostItem> get recurringCosts {
  if (_recurringCosts is EqualUnmodifiableListView) return _recurringCosts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recurringCosts);
}

@override@JsonKey() final  bool hasCardInstallment;
@override@JsonKey() final  String cardName;
@override@JsonKey() final  double cardTotalAmount;
@override@JsonKey() final  int cardTermMonths;
@override@JsonKey() final  double cardConversionFee;
@override final  DateTime cardStartDate;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool completed;
@override final  String? errorMessage;

/// Create a copy of LoanSetupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoanSetupStateCopyWith<_LoanSetupState> get copyWith => __$LoanSetupStateCopyWithImpl<_LoanSetupState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoanSetupState&&(identical(other.currentStep, currentStep) || other.currentStep == currentStep)&&(identical(other.vehicleName, vehicleName) || other.vehicleName == vehicleName)&&(identical(other.principal, principal) || other.principal == principal)&&(identical(other.termMonths, termMonths) || other.termMonths == termMonths)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.initialSavings, initialSavings) || other.initialSavings == initialSavings)&&(identical(other.expectedMonthlyNetIncome, expectedMonthlyNetIncome) || other.expectedMonthlyNetIncome == expectedMonthlyNetIncome)&&const DeepCollectionEquality().equals(other.interestRates, _interestRates)&&(identical(other.savingsInterestRate, savingsInterestRate) || other.savingsInterestRate == savingsInterestRate)&&(identical(other.feeYear1, feeYear1) || other.feeYear1 == feeYear1)&&(identical(other.feeYear2, feeYear2) || other.feeYear2 == feeYear2)&&(identical(other.feeYear3, feeYear3) || other.feeYear3 == feeYear3)&&(identical(other.feeYear4Plus, feeYear4Plus) || other.feeYear4Plus == feeYear4Plus)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.monthlyMaintenance, monthlyMaintenance) || other.monthlyMaintenance == monthlyMaintenance)&&(identical(other.maintenanceFrequency, maintenanceFrequency) || other.maintenanceFrequency == maintenanceFrequency)&&(identical(other.bodyInsuranceMonthly, bodyInsuranceMonthly) || other.bodyInsuranceMonthly == bodyInsuranceMonthly)&&(identical(other.bodyInsuranceFrequency, bodyInsuranceFrequency) || other.bodyInsuranceFrequency == bodyInsuranceFrequency)&&(identical(other.bodyInsuranceStartMonth, bodyInsuranceStartMonth) || other.bodyInsuranceStartMonth == bodyInsuranceStartMonth)&&const DeepCollectionEquality().equals(other.recurringCosts, _recurringCosts)&&(identical(other.hasCardInstallment, hasCardInstallment) || other.hasCardInstallment == hasCardInstallment)&&(identical(other.cardName, cardName) || other.cardName == cardName)&&(identical(other.cardTotalAmount, cardTotalAmount) || other.cardTotalAmount == cardTotalAmount)&&(identical(other.cardTermMonths, cardTermMonths) || other.cardTermMonths == cardTermMonths)&&(identical(other.cardConversionFee, cardConversionFee) || other.cardConversionFee == cardConversionFee)&&(identical(other.cardStartDate, cardStartDate) || other.cardStartDate == cardStartDate)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,currentStep,vehicleName,principal,termMonths,startDate,initialSavings,expectedMonthlyNetIncome,const DeepCollectionEquality().hash(_interestRates),savingsInterestRate,feeYear1,feeYear2,feeYear3,feeYear4Plus,taxRate,monthlyMaintenance,maintenanceFrequency,bodyInsuranceMonthly,bodyInsuranceFrequency,bodyInsuranceStartMonth,const DeepCollectionEquality().hash(_recurringCosts),hasCardInstallment,cardName,cardTotalAmount,cardTermMonths,cardConversionFee,cardStartDate,isSubmitting,completed,errorMessage]);
}

@override
String toString() {
    return 'LoanSetupState(currentStep: $currentStep, vehicleName: $vehicleName, principal: $principal, termMonths: $termMonths, startDate: $startDate, initialSavings: $initialSavings, expectedMonthlyNetIncome: $expectedMonthlyNetIncome, interestRates: $interestRates, savingsInterestRate: $savingsInterestRate, feeYear1: $feeYear1, feeYear2: $feeYear2, feeYear3: $feeYear3, feeYear4Plus: $feeYear4Plus, taxRate: $taxRate, monthlyMaintenance: $monthlyMaintenance, maintenanceFrequency: $maintenanceFrequency, bodyInsuranceMonthly: $bodyInsuranceMonthly, bodyInsuranceFrequency: $bodyInsuranceFrequency, bodyInsuranceStartMonth: $bodyInsuranceStartMonth, recurringCosts: $recurringCosts, hasCardInstallment: $hasCardInstallment, cardName: $cardName, cardTotalAmount: $cardTotalAmount, cardTermMonths: $cardTermMonths, cardConversionFee: $cardConversionFee, cardStartDate: $cardStartDate, isSubmitting: $isSubmitting, completed: $completed, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$LoanSetupStateCopyWith<$Res> implements $LoanSetupStateCopyWith<$Res> {
  factory _$LoanSetupStateCopyWith(_LoanSetupState value, $Res Function(_LoanSetupState) _then) = __$LoanSetupStateCopyWithImpl;
@override @useResult
$Res call({
 int currentStep, String vehicleName, double principal, int termMonths, DateTime startDate, double initialSavings, double expectedMonthlyNetIncome, List<RateMilestoneDraft> interestRates, double savingsInterestRate, double feeYear1, double feeYear2, double feeYear3, double feeYear4Plus, double taxRate, double monthlyMaintenance, CostFrequency maintenanceFrequency, double bodyInsuranceMonthly, CostFrequency bodyInsuranceFrequency, int bodyInsuranceStartMonth, List<RecurringCostItem> recurringCosts, bool hasCardInstallment, String cardName, double cardTotalAmount, int cardTermMonths, double cardConversionFee, DateTime cardStartDate, bool isSubmitting, bool completed, String? errorMessage
});




}
/// @nodoc
class __$LoanSetupStateCopyWithImpl<$Res>
    implements _$LoanSetupStateCopyWith<$Res> {
  __$LoanSetupStateCopyWithImpl(this._self, this._then);

  final _LoanSetupState _self;
  final $Res Function(_LoanSetupState) _then;

/// Create a copy of LoanSetupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentStep = null,Object? vehicleName = null,Object? principal = null,Object? termMonths = null,Object? startDate = null,Object? initialSavings = null,Object? expectedMonthlyNetIncome = null,Object? interestRates = null,Object? savingsInterestRate = null,Object? feeYear1 = null,Object? feeYear2 = null,Object? feeYear3 = null,Object? feeYear4Plus = null,Object? taxRate = null,Object? monthlyMaintenance = null,Object? maintenanceFrequency = null,Object? bodyInsuranceMonthly = null,Object? bodyInsuranceFrequency = null,Object? bodyInsuranceStartMonth = null,Object? recurringCosts = null,Object? hasCardInstallment = null,Object? cardName = null,Object? cardTotalAmount = null,Object? cardTermMonths = null,Object? cardConversionFee = null,Object? cardStartDate = null,Object? isSubmitting = null,Object? completed = null,Object? errorMessage = freezed,}) {
  return _then(_LoanSetupState(
currentStep: null == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as int,vehicleName: null == vehicleName ? _self.vehicleName : vehicleName // ignore: cast_nullable_to_non_nullable
as String,principal: null == principal ? _self.principal : principal // ignore: cast_nullable_to_non_nullable
as double,termMonths: null == termMonths ? _self.termMonths : termMonths // ignore: cast_nullable_to_non_nullable
as int,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,initialSavings: null == initialSavings ? _self.initialSavings : initialSavings // ignore: cast_nullable_to_non_nullable
as double,expectedMonthlyNetIncome: null == expectedMonthlyNetIncome ? _self.expectedMonthlyNetIncome : expectedMonthlyNetIncome // ignore: cast_nullable_to_non_nullable
as double,interestRates: null == interestRates ? _self._interestRates : interestRates // ignore: cast_nullable_to_non_nullable
as List<RateMilestoneDraft>,savingsInterestRate: null == savingsInterestRate ? _self.savingsInterestRate : savingsInterestRate // ignore: cast_nullable_to_non_nullable
as double,feeYear1: null == feeYear1 ? _self.feeYear1 : feeYear1 // ignore: cast_nullable_to_non_nullable
as double,feeYear2: null == feeYear2 ? _self.feeYear2 : feeYear2 // ignore: cast_nullable_to_non_nullable
as double,feeYear3: null == feeYear3 ? _self.feeYear3 : feeYear3 // ignore: cast_nullable_to_non_nullable
as double,feeYear4Plus: null == feeYear4Plus ? _self.feeYear4Plus : feeYear4Plus // ignore: cast_nullable_to_non_nullable
as double,taxRate: null == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as double,monthlyMaintenance: null == monthlyMaintenance ? _self.monthlyMaintenance : monthlyMaintenance // ignore: cast_nullable_to_non_nullable
as double,maintenanceFrequency: null == maintenanceFrequency ? _self.maintenanceFrequency : maintenanceFrequency // ignore: cast_nullable_to_non_nullable
as CostFrequency,bodyInsuranceMonthly: null == bodyInsuranceMonthly ? _self.bodyInsuranceMonthly : bodyInsuranceMonthly // ignore: cast_nullable_to_non_nullable
as double,bodyInsuranceFrequency: null == bodyInsuranceFrequency ? _self.bodyInsuranceFrequency : bodyInsuranceFrequency // ignore: cast_nullable_to_non_nullable
as CostFrequency,bodyInsuranceStartMonth: null == bodyInsuranceStartMonth ? _self.bodyInsuranceStartMonth : bodyInsuranceStartMonth // ignore: cast_nullable_to_non_nullable
as int,recurringCosts: null == recurringCosts ? _self._recurringCosts : recurringCosts // ignore: cast_nullable_to_non_nullable
as List<RecurringCostItem>,hasCardInstallment: null == hasCardInstallment ? _self.hasCardInstallment : hasCardInstallment // ignore: cast_nullable_to_non_nullable
as bool,cardName: null == cardName ? _self.cardName : cardName // ignore: cast_nullable_to_non_nullable
as String,cardTotalAmount: null == cardTotalAmount ? _self.cardTotalAmount : cardTotalAmount // ignore: cast_nullable_to_non_nullable
as double,cardTermMonths: null == cardTermMonths ? _self.cardTermMonths : cardTermMonths // ignore: cast_nullable_to_non_nullable
as int,cardConversionFee: null == cardConversionFee ? _self.cardConversionFee : cardConversionFee // ignore: cast_nullable_to_non_nullable
as double,cardStartDate: null == cardStartDate ? _self.cardStartDate : cardStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
