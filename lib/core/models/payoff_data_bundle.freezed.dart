// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payoff_data_bundle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PayoffDataBundle {

 LoanConfig get loanConfig; List<InterestRateSchedule> get interestRates; List<CardInstallment> get cardInstallments; List<TransactionRecord> get transactions; List<SavingsLog> get savingsLogs; List<MonthlySnapshot> get monthlySnapshots; List<ChargingLog> get chargingLogs;
/// Create a copy of PayoffDataBundle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayoffDataBundleCopyWith<PayoffDataBundle> get copyWith => _$PayoffDataBundleCopyWithImpl<PayoffDataBundle>(this as PayoffDataBundle, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PayoffDataBundle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayoffDataBundle&&(identical(other.loanConfig, _this.loanConfig) || other.loanConfig == _this.loanConfig)&&const DeepCollectionEquality().equals(other.interestRates, _this.interestRates)&&const DeepCollectionEquality().equals(other.cardInstallments, _this.cardInstallments)&&const DeepCollectionEquality().equals(other.transactions, _this.transactions)&&const DeepCollectionEquality().equals(other.savingsLogs, _this.savingsLogs)&&const DeepCollectionEquality().equals(other.monthlySnapshots, _this.monthlySnapshots)&&const DeepCollectionEquality().equals(other.chargingLogs, _this.chargingLogs));
}


@override
int get hashCode {
  final _this = this as PayoffDataBundle;
  return Object.hash(runtimeType,_this.loanConfig,const DeepCollectionEquality().hash(_this.interestRates),const DeepCollectionEquality().hash(_this.cardInstallments),const DeepCollectionEquality().hash(_this.transactions),const DeepCollectionEquality().hash(_this.savingsLogs),const DeepCollectionEquality().hash(_this.monthlySnapshots),const DeepCollectionEquality().hash(_this.chargingLogs));
}

@override
String toString() {
  final _this = this as PayoffDataBundle;
  return 'PayoffDataBundle(loanConfig: ${_this.loanConfig}, interestRates: ${_this.interestRates}, cardInstallments: ${_this.cardInstallments}, transactions: ${_this.transactions}, savingsLogs: ${_this.savingsLogs}, monthlySnapshots: ${_this.monthlySnapshots}, chargingLogs: ${_this.chargingLogs})';
}


}

/// @nodoc
abstract mixin class $PayoffDataBundleCopyWith<$Res>  {
  factory $PayoffDataBundleCopyWith(PayoffDataBundle value, $Res Function(PayoffDataBundle) _then) = _$PayoffDataBundleCopyWithImpl;
@useResult
$Res call({
 LoanConfig loanConfig, List<InterestRateSchedule> interestRates, List<CardInstallment> cardInstallments, List<TransactionRecord> transactions, List<SavingsLog> savingsLogs, List<MonthlySnapshot> monthlySnapshots, List<ChargingLog> chargingLogs
});


$LoanConfigCopyWith<$Res> get loanConfig;

}
/// @nodoc
class _$PayoffDataBundleCopyWithImpl<$Res>
    implements $PayoffDataBundleCopyWith<$Res> {
  _$PayoffDataBundleCopyWithImpl(this._self, this._then);

  final PayoffDataBundle _self;
  final $Res Function(PayoffDataBundle) _then;

/// Create a copy of PayoffDataBundle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loanConfig = null,Object? interestRates = null,Object? cardInstallments = null,Object? transactions = null,Object? savingsLogs = null,Object? monthlySnapshots = null,Object? chargingLogs = null,}) {
  return _then(PayoffDataBundle(
loanConfig: null == loanConfig ? _self.loanConfig : loanConfig // ignore: cast_nullable_to_non_nullable
as LoanConfig,interestRates: null == interestRates ? _self.interestRates : interestRates // ignore: cast_nullable_to_non_nullable
as List<InterestRateSchedule>,cardInstallments: null == cardInstallments ? _self.cardInstallments : cardInstallments // ignore: cast_nullable_to_non_nullable
as List<CardInstallment>,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionRecord>,savingsLogs: null == savingsLogs ? _self.savingsLogs : savingsLogs // ignore: cast_nullable_to_non_nullable
as List<SavingsLog>,monthlySnapshots: null == monthlySnapshots ? _self.monthlySnapshots : monthlySnapshots // ignore: cast_nullable_to_non_nullable
as List<MonthlySnapshot>,chargingLogs: null == chargingLogs ? _self.chargingLogs : chargingLogs // ignore: cast_nullable_to_non_nullable
as List<ChargingLog>,
  ));
}
/// Create a copy of PayoffDataBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoanConfigCopyWith<$Res> get loanConfig {
  
  return $LoanConfigCopyWith<$Res>(_self.loanConfig, (value) {
    return _then(_self.copyWith(loanConfig: value));
  });
}
}


/// Adds pattern-matching-related methods to [PayoffDataBundle].
extension PayoffDataBundlePatterns on PayoffDataBundle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayoffDataBundle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayoffDataBundle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayoffDataBundle value)  $default,){
final _that = this;
switch (_that) {
case _PayoffDataBundle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayoffDataBundle value)?  $default,){
final _that = this;
switch (_that) {
case _PayoffDataBundle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoanConfig loanConfig,  List<InterestRateSchedule> interestRates,  List<CardInstallment> cardInstallments,  List<TransactionRecord> transactions,  List<SavingsLog> savingsLogs,  List<MonthlySnapshot> monthlySnapshots,  List<ChargingLog> chargingLogs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayoffDataBundle() when $default != null:
return $default(_that.loanConfig,_that.interestRates,_that.cardInstallments,_that.transactions,_that.savingsLogs,_that.monthlySnapshots,_that.chargingLogs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoanConfig loanConfig,  List<InterestRateSchedule> interestRates,  List<CardInstallment> cardInstallments,  List<TransactionRecord> transactions,  List<SavingsLog> savingsLogs,  List<MonthlySnapshot> monthlySnapshots,  List<ChargingLog> chargingLogs)  $default,) {final _that = this;
switch (_that) {
case _PayoffDataBundle():
return $default(_that.loanConfig,_that.interestRates,_that.cardInstallments,_that.transactions,_that.savingsLogs,_that.monthlySnapshots,_that.chargingLogs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoanConfig loanConfig,  List<InterestRateSchedule> interestRates,  List<CardInstallment> cardInstallments,  List<TransactionRecord> transactions,  List<SavingsLog> savingsLogs,  List<MonthlySnapshot> monthlySnapshots,  List<ChargingLog> chargingLogs)?  $default,) {final _that = this;
switch (_that) {
case _PayoffDataBundle() when $default != null:
return $default(_that.loanConfig,_that.interestRates,_that.cardInstallments,_that.transactions,_that.savingsLogs,_that.monthlySnapshots,_that.chargingLogs);case _:
  return null;

}
}

}

/// @nodoc


class _PayoffDataBundle implements PayoffDataBundle {
  const _PayoffDataBundle({required this.loanConfig,  List<InterestRateSchedule> interestRates = const [],  List<CardInstallment> cardInstallments = const [],  List<TransactionRecord> transactions = const [],  List<SavingsLog> savingsLogs = const [],  List<MonthlySnapshot> monthlySnapshots = const [],  List<ChargingLog> chargingLogs = const []}): _interestRates = interestRates,_cardInstallments = cardInstallments,_transactions = transactions,_savingsLogs = savingsLogs,_monthlySnapshots = monthlySnapshots,_chargingLogs = chargingLogs;
  

@override final  LoanConfig loanConfig;
 final  List<InterestRateSchedule> _interestRates;
@override@JsonKey() List<InterestRateSchedule> get interestRates {
  if (_interestRates is EqualUnmodifiableListView) return _interestRates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interestRates);
}

 final  List<CardInstallment> _cardInstallments;
@override@JsonKey() List<CardInstallment> get cardInstallments {
  if (_cardInstallments is EqualUnmodifiableListView) return _cardInstallments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cardInstallments);
}

 final  List<TransactionRecord> _transactions;
@override@JsonKey() List<TransactionRecord> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}

 final  List<SavingsLog> _savingsLogs;
@override@JsonKey() List<SavingsLog> get savingsLogs {
  if (_savingsLogs is EqualUnmodifiableListView) return _savingsLogs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_savingsLogs);
}

 final  List<MonthlySnapshot> _monthlySnapshots;
@override@JsonKey() List<MonthlySnapshot> get monthlySnapshots {
  if (_monthlySnapshots is EqualUnmodifiableListView) return _monthlySnapshots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_monthlySnapshots);
}

 final  List<ChargingLog> _chargingLogs;
@override@JsonKey() List<ChargingLog> get chargingLogs {
  if (_chargingLogs is EqualUnmodifiableListView) return _chargingLogs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chargingLogs);
}


/// Create a copy of PayoffDataBundle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayoffDataBundleCopyWith<_PayoffDataBundle> get copyWith => __$PayoffDataBundleCopyWithImpl<_PayoffDataBundle>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayoffDataBundle&&(identical(other.loanConfig, loanConfig) || other.loanConfig == loanConfig)&&const DeepCollectionEquality().equals(other.interestRates, _interestRates)&&const DeepCollectionEquality().equals(other.cardInstallments, _cardInstallments)&&const DeepCollectionEquality().equals(other.transactions, _transactions)&&const DeepCollectionEquality().equals(other.savingsLogs, _savingsLogs)&&const DeepCollectionEquality().equals(other.monthlySnapshots, _monthlySnapshots)&&const DeepCollectionEquality().equals(other.chargingLogs, _chargingLogs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loanConfig,const DeepCollectionEquality().hash(_interestRates),const DeepCollectionEquality().hash(_cardInstallments),const DeepCollectionEquality().hash(_transactions),const DeepCollectionEquality().hash(_savingsLogs),const DeepCollectionEquality().hash(_monthlySnapshots),const DeepCollectionEquality().hash(_chargingLogs));
}

@override
String toString() {
    return 'PayoffDataBundle(loanConfig: $loanConfig, interestRates: $interestRates, cardInstallments: $cardInstallments, transactions: $transactions, savingsLogs: $savingsLogs, monthlySnapshots: $monthlySnapshots, chargingLogs: $chargingLogs)';
}


}

/// @nodoc
abstract mixin class _$PayoffDataBundleCopyWith<$Res> implements $PayoffDataBundleCopyWith<$Res> {
  factory _$PayoffDataBundleCopyWith(_PayoffDataBundle value, $Res Function(_PayoffDataBundle) _then) = __$PayoffDataBundleCopyWithImpl;
@override @useResult
$Res call({
 LoanConfig loanConfig, List<InterestRateSchedule> interestRates, List<CardInstallment> cardInstallments, List<TransactionRecord> transactions, List<SavingsLog> savingsLogs, List<MonthlySnapshot> monthlySnapshots, List<ChargingLog> chargingLogs
});


@override $LoanConfigCopyWith<$Res> get loanConfig;

}
/// @nodoc
class __$PayoffDataBundleCopyWithImpl<$Res>
    implements _$PayoffDataBundleCopyWith<$Res> {
  __$PayoffDataBundleCopyWithImpl(this._self, this._then);

  final _PayoffDataBundle _self;
  final $Res Function(_PayoffDataBundle) _then;

/// Create a copy of PayoffDataBundle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loanConfig = null,Object? interestRates = null,Object? cardInstallments = null,Object? transactions = null,Object? savingsLogs = null,Object? monthlySnapshots = null,Object? chargingLogs = null,}) {
  return _then(_PayoffDataBundle(
loanConfig: null == loanConfig ? _self.loanConfig : loanConfig // ignore: cast_nullable_to_non_nullable
as LoanConfig,interestRates: null == interestRates ? _self._interestRates : interestRates // ignore: cast_nullable_to_non_nullable
as List<InterestRateSchedule>,cardInstallments: null == cardInstallments ? _self._cardInstallments : cardInstallments // ignore: cast_nullable_to_non_nullable
as List<CardInstallment>,transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionRecord>,savingsLogs: null == savingsLogs ? _self._savingsLogs : savingsLogs // ignore: cast_nullable_to_non_nullable
as List<SavingsLog>,monthlySnapshots: null == monthlySnapshots ? _self._monthlySnapshots : monthlySnapshots // ignore: cast_nullable_to_non_nullable
as List<MonthlySnapshot>,chargingLogs: null == chargingLogs ? _self._chargingLogs : chargingLogs // ignore: cast_nullable_to_non_nullable
as List<ChargingLog>,
  ));
}

/// Create a copy of PayoffDataBundle
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoanConfigCopyWith<$Res> get loanConfig {
  
  return $LoanConfigCopyWith<$Res>(_self.loanConfig, (value) {
    return _then(_self.copyWith(loanConfig: value));
  });
}
}

// dart format on
