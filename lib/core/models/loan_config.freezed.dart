// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loan_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoanConfig {

 String get id; String get userId; String get vehicleName;@SafeDoubleConverter() double get principal; int get termMonths; List<PrepaymentFeeRule> get prepaymentFeeRules;@DateOnlyConverter() DateTime get startDate;@SafeDoubleConverter() double get monthlyMaintenance;@SafeDoubleConverter() double get bodyInsuranceMonthly; int get bodyInsuranceStartMonth;@SafeDoubleConverter() double get taxRate;@SafeDoubleConverter() double get savingsInterestRate;@SafeDoubleConverter() double get initialSavings;@SafeDoubleConverter() double get expectedMonthlyNetIncome; List<RecurringCostItem> get recurringCosts; List<FreeChargingProgram> get freeChargingPrograms;
/// Create a copy of LoanConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoanConfigCopyWith<LoanConfig> get copyWith => _$LoanConfigCopyWithImpl<LoanConfig>(this as LoanConfig, _$identity);

  /// Serializes this LoanConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoanConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoanConfig&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.vehicleName, _this.vehicleName) || other.vehicleName == _this.vehicleName)&&(identical(other.principal, _this.principal) || other.principal == _this.principal)&&(identical(other.termMonths, _this.termMonths) || other.termMonths == _this.termMonths)&&const DeepCollectionEquality().equals(other.prepaymentFeeRules, _this.prepaymentFeeRules)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.monthlyMaintenance, _this.monthlyMaintenance) || other.monthlyMaintenance == _this.monthlyMaintenance)&&(identical(other.bodyInsuranceMonthly, _this.bodyInsuranceMonthly) || other.bodyInsuranceMonthly == _this.bodyInsuranceMonthly)&&(identical(other.bodyInsuranceStartMonth, _this.bodyInsuranceStartMonth) || other.bodyInsuranceStartMonth == _this.bodyInsuranceStartMonth)&&(identical(other.taxRate, _this.taxRate) || other.taxRate == _this.taxRate)&&(identical(other.savingsInterestRate, _this.savingsInterestRate) || other.savingsInterestRate == _this.savingsInterestRate)&&(identical(other.initialSavings, _this.initialSavings) || other.initialSavings == _this.initialSavings)&&(identical(other.expectedMonthlyNetIncome, _this.expectedMonthlyNetIncome) || other.expectedMonthlyNetIncome == _this.expectedMonthlyNetIncome)&&const DeepCollectionEquality().equals(other.recurringCosts, _this.recurringCosts)&&const DeepCollectionEquality().equals(other.freeChargingPrograms, _this.freeChargingPrograms));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoanConfig;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.vehicleName,_this.principal,_this.termMonths,const DeepCollectionEquality().hash(_this.prepaymentFeeRules),_this.startDate,_this.monthlyMaintenance,_this.bodyInsuranceMonthly,_this.bodyInsuranceStartMonth,_this.taxRate,_this.savingsInterestRate,_this.initialSavings,_this.expectedMonthlyNetIncome,const DeepCollectionEquality().hash(_this.recurringCosts),const DeepCollectionEquality().hash(_this.freeChargingPrograms));
}

@override
String toString() {
  final _this = this as LoanConfig;
  return 'LoanConfig(id: ${_this.id}, userId: ${_this.userId}, vehicleName: ${_this.vehicleName}, principal: ${_this.principal}, termMonths: ${_this.termMonths}, prepaymentFeeRules: ${_this.prepaymentFeeRules}, startDate: ${_this.startDate}, monthlyMaintenance: ${_this.monthlyMaintenance}, bodyInsuranceMonthly: ${_this.bodyInsuranceMonthly}, bodyInsuranceStartMonth: ${_this.bodyInsuranceStartMonth}, taxRate: ${_this.taxRate}, savingsInterestRate: ${_this.savingsInterestRate}, initialSavings: ${_this.initialSavings}, expectedMonthlyNetIncome: ${_this.expectedMonthlyNetIncome}, recurringCosts: ${_this.recurringCosts}, freeChargingPrograms: ${_this.freeChargingPrograms})';
}


}

/// @nodoc
abstract mixin class $LoanConfigCopyWith<$Res>  {
  factory $LoanConfigCopyWith(LoanConfig value, $Res Function(LoanConfig) _then) = _$LoanConfigCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String vehicleName,@SafeDoubleConverter() double principal, int termMonths, List<PrepaymentFeeRule> prepaymentFeeRules,@DateOnlyConverter() DateTime startDate,@SafeDoubleConverter() double monthlyMaintenance,@SafeDoubleConverter() double bodyInsuranceMonthly, int bodyInsuranceStartMonth,@SafeDoubleConverter() double taxRate,@SafeDoubleConverter() double savingsInterestRate,@SafeDoubleConverter() double initialSavings,@SafeDoubleConverter() double expectedMonthlyNetIncome, List<RecurringCostItem> recurringCosts, List<FreeChargingProgram> freeChargingPrograms
});




}
/// @nodoc
class _$LoanConfigCopyWithImpl<$Res>
    implements $LoanConfigCopyWith<$Res> {
  _$LoanConfigCopyWithImpl(this._self, this._then);

  final LoanConfig _self;
  final $Res Function(LoanConfig) _then;

/// Create a copy of LoanConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? vehicleName = null,Object? principal = null,Object? termMonths = null,Object? prepaymentFeeRules = null,Object? startDate = null,Object? monthlyMaintenance = null,Object? bodyInsuranceMonthly = null,Object? bodyInsuranceStartMonth = null,Object? taxRate = null,Object? savingsInterestRate = null,Object? initialSavings = null,Object? expectedMonthlyNetIncome = null,Object? recurringCosts = null,Object? freeChargingPrograms = null,}) {
  return _then(LoanConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,vehicleName: null == vehicleName ? _self.vehicleName : vehicleName // ignore: cast_nullable_to_non_nullable
as String,principal: null == principal ? _self.principal : principal // ignore: cast_nullable_to_non_nullable
as double,termMonths: null == termMonths ? _self.termMonths : termMonths // ignore: cast_nullable_to_non_nullable
as int,prepaymentFeeRules: null == prepaymentFeeRules ? _self.prepaymentFeeRules : prepaymentFeeRules // ignore: cast_nullable_to_non_nullable
as List<PrepaymentFeeRule>,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,monthlyMaintenance: null == monthlyMaintenance ? _self.monthlyMaintenance : monthlyMaintenance // ignore: cast_nullable_to_non_nullable
as double,bodyInsuranceMonthly: null == bodyInsuranceMonthly ? _self.bodyInsuranceMonthly : bodyInsuranceMonthly // ignore: cast_nullable_to_non_nullable
as double,bodyInsuranceStartMonth: null == bodyInsuranceStartMonth ? _self.bodyInsuranceStartMonth : bodyInsuranceStartMonth // ignore: cast_nullable_to_non_nullable
as int,taxRate: null == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as double,savingsInterestRate: null == savingsInterestRate ? _self.savingsInterestRate : savingsInterestRate // ignore: cast_nullable_to_non_nullable
as double,initialSavings: null == initialSavings ? _self.initialSavings : initialSavings // ignore: cast_nullable_to_non_nullable
as double,expectedMonthlyNetIncome: null == expectedMonthlyNetIncome ? _self.expectedMonthlyNetIncome : expectedMonthlyNetIncome // ignore: cast_nullable_to_non_nullable
as double,recurringCosts: null == recurringCosts ? _self.recurringCosts : recurringCosts // ignore: cast_nullable_to_non_nullable
as List<RecurringCostItem>,freeChargingPrograms: null == freeChargingPrograms ? _self.freeChargingPrograms : freeChargingPrograms // ignore: cast_nullable_to_non_nullable
as List<FreeChargingProgram>,
  ));
}

}


/// Adds pattern-matching-related methods to [LoanConfig].
extension LoanConfigPatterns on LoanConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoanConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoanConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoanConfig value)  $default,){
final _that = this;
switch (_that) {
case _LoanConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoanConfig value)?  $default,){
final _that = this;
switch (_that) {
case _LoanConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String vehicleName, @SafeDoubleConverter()  double principal,  int termMonths,  List<PrepaymentFeeRule> prepaymentFeeRules, @DateOnlyConverter()  DateTime startDate, @SafeDoubleConverter()  double monthlyMaintenance, @SafeDoubleConverter()  double bodyInsuranceMonthly,  int bodyInsuranceStartMonth, @SafeDoubleConverter()  double taxRate, @SafeDoubleConverter()  double savingsInterestRate, @SafeDoubleConverter()  double initialSavings, @SafeDoubleConverter()  double expectedMonthlyNetIncome,  List<RecurringCostItem> recurringCosts,  List<FreeChargingProgram> freeChargingPrograms)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoanConfig() when $default != null:
return $default(_that.id,_that.userId,_that.vehicleName,_that.principal,_that.termMonths,_that.prepaymentFeeRules,_that.startDate,_that.monthlyMaintenance,_that.bodyInsuranceMonthly,_that.bodyInsuranceStartMonth,_that.taxRate,_that.savingsInterestRate,_that.initialSavings,_that.expectedMonthlyNetIncome,_that.recurringCosts,_that.freeChargingPrograms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String vehicleName, @SafeDoubleConverter()  double principal,  int termMonths,  List<PrepaymentFeeRule> prepaymentFeeRules, @DateOnlyConverter()  DateTime startDate, @SafeDoubleConverter()  double monthlyMaintenance, @SafeDoubleConverter()  double bodyInsuranceMonthly,  int bodyInsuranceStartMonth, @SafeDoubleConverter()  double taxRate, @SafeDoubleConverter()  double savingsInterestRate, @SafeDoubleConverter()  double initialSavings, @SafeDoubleConverter()  double expectedMonthlyNetIncome,  List<RecurringCostItem> recurringCosts,  List<FreeChargingProgram> freeChargingPrograms)  $default,) {final _that = this;
switch (_that) {
case _LoanConfig():
return $default(_that.id,_that.userId,_that.vehicleName,_that.principal,_that.termMonths,_that.prepaymentFeeRules,_that.startDate,_that.monthlyMaintenance,_that.bodyInsuranceMonthly,_that.bodyInsuranceStartMonth,_that.taxRate,_that.savingsInterestRate,_that.initialSavings,_that.expectedMonthlyNetIncome,_that.recurringCosts,_that.freeChargingPrograms);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String vehicleName, @SafeDoubleConverter()  double principal,  int termMonths,  List<PrepaymentFeeRule> prepaymentFeeRules, @DateOnlyConverter()  DateTime startDate, @SafeDoubleConverter()  double monthlyMaintenance, @SafeDoubleConverter()  double bodyInsuranceMonthly,  int bodyInsuranceStartMonth, @SafeDoubleConverter()  double taxRate, @SafeDoubleConverter()  double savingsInterestRate, @SafeDoubleConverter()  double initialSavings, @SafeDoubleConverter()  double expectedMonthlyNetIncome,  List<RecurringCostItem> recurringCosts,  List<FreeChargingProgram> freeChargingPrograms)?  $default,) {final _that = this;
switch (_that) {
case _LoanConfig() when $default != null:
return $default(_that.id,_that.userId,_that.vehicleName,_that.principal,_that.termMonths,_that.prepaymentFeeRules,_that.startDate,_that.monthlyMaintenance,_that.bodyInsuranceMonthly,_that.bodyInsuranceStartMonth,_that.taxRate,_that.savingsInterestRate,_that.initialSavings,_that.expectedMonthlyNetIncome,_that.recurringCosts,_that.freeChargingPrograms);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoanConfig extends LoanConfig {
  const _LoanConfig({required this.id, required this.userId, required this.vehicleName, @SafeDoubleConverter() required this.principal, required this.termMonths, required  List<PrepaymentFeeRule> prepaymentFeeRules, @DateOnlyConverter() required this.startDate, @SafeDoubleConverter() required this.monthlyMaintenance, @SafeDoubleConverter() required this.bodyInsuranceMonthly, required this.bodyInsuranceStartMonth, @SafeDoubleConverter() required this.taxRate, @SafeDoubleConverter() this.savingsInterestRate = 5.0, @SafeDoubleConverter() this.initialSavings = 0.0, @SafeDoubleConverter() this.expectedMonthlyNetIncome = 22000000.0,  List<RecurringCostItem> recurringCosts = const [],  List<FreeChargingProgram> freeChargingPrograms = const []}): _prepaymentFeeRules = prepaymentFeeRules,_recurringCosts = recurringCosts,_freeChargingPrograms = freeChargingPrograms,super._();
  factory _LoanConfig.fromJson(Map<String, dynamic> json) => _$LoanConfigFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String vehicleName;
@override@SafeDoubleConverter() final  double principal;
@override final  int termMonths;
 final  List<PrepaymentFeeRule> _prepaymentFeeRules;
@override List<PrepaymentFeeRule> get prepaymentFeeRules {
  if (_prepaymentFeeRules is EqualUnmodifiableListView) return _prepaymentFeeRules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_prepaymentFeeRules);
}

@override@DateOnlyConverter() final  DateTime startDate;
@override@SafeDoubleConverter() final  double monthlyMaintenance;
@override@SafeDoubleConverter() final  double bodyInsuranceMonthly;
@override final  int bodyInsuranceStartMonth;
@override@SafeDoubleConverter() final  double taxRate;
@override@JsonKey()@SafeDoubleConverter() final  double savingsInterestRate;
@override@JsonKey()@SafeDoubleConverter() final  double initialSavings;
@override@JsonKey()@SafeDoubleConverter() final  double expectedMonthlyNetIncome;
 final  List<RecurringCostItem> _recurringCosts;
@override@JsonKey() List<RecurringCostItem> get recurringCosts {
  if (_recurringCosts is EqualUnmodifiableListView) return _recurringCosts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recurringCosts);
}

 final  List<FreeChargingProgram> _freeChargingPrograms;
@override@JsonKey() List<FreeChargingProgram> get freeChargingPrograms {
  if (_freeChargingPrograms is EqualUnmodifiableListView) return _freeChargingPrograms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_freeChargingPrograms);
}


/// Create a copy of LoanConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoanConfigCopyWith<_LoanConfig> get copyWith => __$LoanConfigCopyWithImpl<_LoanConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoanConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoanConfig&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.vehicleName, vehicleName) || other.vehicleName == vehicleName)&&(identical(other.principal, principal) || other.principal == principal)&&(identical(other.termMonths, termMonths) || other.termMonths == termMonths)&&const DeepCollectionEquality().equals(other.prepaymentFeeRules, _prepaymentFeeRules)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.monthlyMaintenance, monthlyMaintenance) || other.monthlyMaintenance == monthlyMaintenance)&&(identical(other.bodyInsuranceMonthly, bodyInsuranceMonthly) || other.bodyInsuranceMonthly == bodyInsuranceMonthly)&&(identical(other.bodyInsuranceStartMonth, bodyInsuranceStartMonth) || other.bodyInsuranceStartMonth == bodyInsuranceStartMonth)&&(identical(other.taxRate, taxRate) || other.taxRate == taxRate)&&(identical(other.savingsInterestRate, savingsInterestRate) || other.savingsInterestRate == savingsInterestRate)&&(identical(other.initialSavings, initialSavings) || other.initialSavings == initialSavings)&&(identical(other.expectedMonthlyNetIncome, expectedMonthlyNetIncome) || other.expectedMonthlyNetIncome == expectedMonthlyNetIncome)&&const DeepCollectionEquality().equals(other.recurringCosts, _recurringCosts)&&const DeepCollectionEquality().equals(other.freeChargingPrograms, _freeChargingPrograms));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,vehicleName,principal,termMonths,const DeepCollectionEquality().hash(_prepaymentFeeRules),startDate,monthlyMaintenance,bodyInsuranceMonthly,bodyInsuranceStartMonth,taxRate,savingsInterestRate,initialSavings,expectedMonthlyNetIncome,const DeepCollectionEquality().hash(_recurringCosts),const DeepCollectionEquality().hash(_freeChargingPrograms));
}

@override
String toString() {
    return 'LoanConfig(id: $id, userId: $userId, vehicleName: $vehicleName, principal: $principal, termMonths: $termMonths, prepaymentFeeRules: $prepaymentFeeRules, startDate: $startDate, monthlyMaintenance: $monthlyMaintenance, bodyInsuranceMonthly: $bodyInsuranceMonthly, bodyInsuranceStartMonth: $bodyInsuranceStartMonth, taxRate: $taxRate, savingsInterestRate: $savingsInterestRate, initialSavings: $initialSavings, expectedMonthlyNetIncome: $expectedMonthlyNetIncome, recurringCosts: $recurringCosts, freeChargingPrograms: $freeChargingPrograms)';
}


}

/// @nodoc
abstract mixin class _$LoanConfigCopyWith<$Res> implements $LoanConfigCopyWith<$Res> {
  factory _$LoanConfigCopyWith(_LoanConfig value, $Res Function(_LoanConfig) _then) = __$LoanConfigCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String vehicleName,@SafeDoubleConverter() double principal, int termMonths, List<PrepaymentFeeRule> prepaymentFeeRules,@DateOnlyConverter() DateTime startDate,@SafeDoubleConverter() double monthlyMaintenance,@SafeDoubleConverter() double bodyInsuranceMonthly, int bodyInsuranceStartMonth,@SafeDoubleConverter() double taxRate,@SafeDoubleConverter() double savingsInterestRate,@SafeDoubleConverter() double initialSavings,@SafeDoubleConverter() double expectedMonthlyNetIncome, List<RecurringCostItem> recurringCosts, List<FreeChargingProgram> freeChargingPrograms
});




}
/// @nodoc
class __$LoanConfigCopyWithImpl<$Res>
    implements _$LoanConfigCopyWith<$Res> {
  __$LoanConfigCopyWithImpl(this._self, this._then);

  final _LoanConfig _self;
  final $Res Function(_LoanConfig) _then;

/// Create a copy of LoanConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? vehicleName = null,Object? principal = null,Object? termMonths = null,Object? prepaymentFeeRules = null,Object? startDate = null,Object? monthlyMaintenance = null,Object? bodyInsuranceMonthly = null,Object? bodyInsuranceStartMonth = null,Object? taxRate = null,Object? savingsInterestRate = null,Object? initialSavings = null,Object? expectedMonthlyNetIncome = null,Object? recurringCosts = null,Object? freeChargingPrograms = null,}) {
  return _then(_LoanConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,vehicleName: null == vehicleName ? _self.vehicleName : vehicleName // ignore: cast_nullable_to_non_nullable
as String,principal: null == principal ? _self.principal : principal // ignore: cast_nullable_to_non_nullable
as double,termMonths: null == termMonths ? _self.termMonths : termMonths // ignore: cast_nullable_to_non_nullable
as int,prepaymentFeeRules: null == prepaymentFeeRules ? _self._prepaymentFeeRules : prepaymentFeeRules // ignore: cast_nullable_to_non_nullable
as List<PrepaymentFeeRule>,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,monthlyMaintenance: null == monthlyMaintenance ? _self.monthlyMaintenance : monthlyMaintenance // ignore: cast_nullable_to_non_nullable
as double,bodyInsuranceMonthly: null == bodyInsuranceMonthly ? _self.bodyInsuranceMonthly : bodyInsuranceMonthly // ignore: cast_nullable_to_non_nullable
as double,bodyInsuranceStartMonth: null == bodyInsuranceStartMonth ? _self.bodyInsuranceStartMonth : bodyInsuranceStartMonth // ignore: cast_nullable_to_non_nullable
as int,taxRate: null == taxRate ? _self.taxRate : taxRate // ignore: cast_nullable_to_non_nullable
as double,savingsInterestRate: null == savingsInterestRate ? _self.savingsInterestRate : savingsInterestRate // ignore: cast_nullable_to_non_nullable
as double,initialSavings: null == initialSavings ? _self.initialSavings : initialSavings // ignore: cast_nullable_to_non_nullable
as double,expectedMonthlyNetIncome: null == expectedMonthlyNetIncome ? _self.expectedMonthlyNetIncome : expectedMonthlyNetIncome // ignore: cast_nullable_to_non_nullable
as double,recurringCosts: null == recurringCosts ? _self._recurringCosts : recurringCosts // ignore: cast_nullable_to_non_nullable
as List<RecurringCostItem>,freeChargingPrograms: null == freeChargingPrograms ? _self._freeChargingPrograms : freeChargingPrograms // ignore: cast_nullable_to_non_nullable
as List<FreeChargingProgram>,
  ));
}


}

// dart format on
