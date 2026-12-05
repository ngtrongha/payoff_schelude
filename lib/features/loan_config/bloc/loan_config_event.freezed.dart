// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loan_config_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoanConfigEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoanConfigEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoanConfigEvent()';
}


}

/// @nodoc
class $LoanConfigEventCopyWith<$Res>  {
$LoanConfigEventCopyWith(LoanConfigEvent _, $Res Function(LoanConfigEvent) __);
}


/// Adds pattern-matching-related methods to [LoanConfigEvent].
extension LoanConfigEventPatterns on LoanConfigEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _UpdateLoanConfig value)?  updateLoanConfig,TResult Function( _SaveInterestRate value)?  saveInterestRate,TResult Function( _DeleteInterestRate value)?  deleteInterestRate,TResult Function( _SaveCardInstallment value)?  saveCardInstallment,TResult Function( _DeleteCardInstallment value)?  deleteCardInstallment,TResult Function( _CloseMonthlySnapshot value)?  closeMonthlySnapshot,TResult Function( _ApplySimulatorGoal value)?  applySimulatorGoal,TResult Function( _ClearFeedback value)?  clearFeedback,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateLoanConfig() when updateLoanConfig != null:
return updateLoanConfig(_that);case _SaveInterestRate() when saveInterestRate != null:
return saveInterestRate(_that);case _DeleteInterestRate() when deleteInterestRate != null:
return deleteInterestRate(_that);case _SaveCardInstallment() when saveCardInstallment != null:
return saveCardInstallment(_that);case _DeleteCardInstallment() when deleteCardInstallment != null:
return deleteCardInstallment(_that);case _CloseMonthlySnapshot() when closeMonthlySnapshot != null:
return closeMonthlySnapshot(_that);case _ApplySimulatorGoal() when applySimulatorGoal != null:
return applySimulatorGoal(_that);case _ClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _UpdateLoanConfig value)  updateLoanConfig,required TResult Function( _SaveInterestRate value)  saveInterestRate,required TResult Function( _DeleteInterestRate value)  deleteInterestRate,required TResult Function( _SaveCardInstallment value)  saveCardInstallment,required TResult Function( _DeleteCardInstallment value)  deleteCardInstallment,required TResult Function( _CloseMonthlySnapshot value)  closeMonthlySnapshot,required TResult Function( _ApplySimulatorGoal value)  applySimulatorGoal,required TResult Function( _ClearFeedback value)  clearFeedback,}){
final _that = this;
switch (_that) {
case _UpdateLoanConfig():
return updateLoanConfig(_that);case _SaveInterestRate():
return saveInterestRate(_that);case _DeleteInterestRate():
return deleteInterestRate(_that);case _SaveCardInstallment():
return saveCardInstallment(_that);case _DeleteCardInstallment():
return deleteCardInstallment(_that);case _CloseMonthlySnapshot():
return closeMonthlySnapshot(_that);case _ApplySimulatorGoal():
return applySimulatorGoal(_that);case _ClearFeedback():
return clearFeedback(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _UpdateLoanConfig value)?  updateLoanConfig,TResult? Function( _SaveInterestRate value)?  saveInterestRate,TResult? Function( _DeleteInterestRate value)?  deleteInterestRate,TResult? Function( _SaveCardInstallment value)?  saveCardInstallment,TResult? Function( _DeleteCardInstallment value)?  deleteCardInstallment,TResult? Function( _CloseMonthlySnapshot value)?  closeMonthlySnapshot,TResult? Function( _ApplySimulatorGoal value)?  applySimulatorGoal,TResult? Function( _ClearFeedback value)?  clearFeedback,}){
final _that = this;
switch (_that) {
case _UpdateLoanConfig() when updateLoanConfig != null:
return updateLoanConfig(_that);case _SaveInterestRate() when saveInterestRate != null:
return saveInterestRate(_that);case _DeleteInterestRate() when deleteInterestRate != null:
return deleteInterestRate(_that);case _SaveCardInstallment() when saveCardInstallment != null:
return saveCardInstallment(_that);case _DeleteCardInstallment() when deleteCardInstallment != null:
return deleteCardInstallment(_that);case _CloseMonthlySnapshot() when closeMonthlySnapshot != null:
return closeMonthlySnapshot(_that);case _ApplySimulatorGoal() when applySimulatorGoal != null:
return applySimulatorGoal(_that);case _ClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( LoanConfig config)?  updateLoanConfig,TResult Function( InterestRateSchedule rate)?  saveInterestRate,TResult Function( String id)?  deleteInterestRate,TResult Function( CardInstallment card)?  saveCardInstallment,TResult Function( String id)?  deleteCardInstallment,TResult Function( MonthlyScheduleItem item,  String userId)?  closeMonthlySnapshot,TResult Function( PayoffDataBundle bundle,  SimulatorParams params,  DateTime date)?  applySimulatorGoal,TResult Function()?  clearFeedback,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateLoanConfig() when updateLoanConfig != null:
return updateLoanConfig(_that.config);case _SaveInterestRate() when saveInterestRate != null:
return saveInterestRate(_that.rate);case _DeleteInterestRate() when deleteInterestRate != null:
return deleteInterestRate(_that.id);case _SaveCardInstallment() when saveCardInstallment != null:
return saveCardInstallment(_that.card);case _DeleteCardInstallment() when deleteCardInstallment != null:
return deleteCardInstallment(_that.id);case _CloseMonthlySnapshot() when closeMonthlySnapshot != null:
return closeMonthlySnapshot(_that.item,_that.userId);case _ApplySimulatorGoal() when applySimulatorGoal != null:
return applySimulatorGoal(_that.bundle,_that.params,_that.date);case _ClearFeedback() when clearFeedback != null:
return clearFeedback();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( LoanConfig config)  updateLoanConfig,required TResult Function( InterestRateSchedule rate)  saveInterestRate,required TResult Function( String id)  deleteInterestRate,required TResult Function( CardInstallment card)  saveCardInstallment,required TResult Function( String id)  deleteCardInstallment,required TResult Function( MonthlyScheduleItem item,  String userId)  closeMonthlySnapshot,required TResult Function( PayoffDataBundle bundle,  SimulatorParams params,  DateTime date)  applySimulatorGoal,required TResult Function()  clearFeedback,}) {final _that = this;
switch (_that) {
case _UpdateLoanConfig():
return updateLoanConfig(_that.config);case _SaveInterestRate():
return saveInterestRate(_that.rate);case _DeleteInterestRate():
return deleteInterestRate(_that.id);case _SaveCardInstallment():
return saveCardInstallment(_that.card);case _DeleteCardInstallment():
return deleteCardInstallment(_that.id);case _CloseMonthlySnapshot():
return closeMonthlySnapshot(_that.item,_that.userId);case _ApplySimulatorGoal():
return applySimulatorGoal(_that.bundle,_that.params,_that.date);case _ClearFeedback():
return clearFeedback();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( LoanConfig config)?  updateLoanConfig,TResult? Function( InterestRateSchedule rate)?  saveInterestRate,TResult? Function( String id)?  deleteInterestRate,TResult? Function( CardInstallment card)?  saveCardInstallment,TResult? Function( String id)?  deleteCardInstallment,TResult? Function( MonthlyScheduleItem item,  String userId)?  closeMonthlySnapshot,TResult? Function( PayoffDataBundle bundle,  SimulatorParams params,  DateTime date)?  applySimulatorGoal,TResult? Function()?  clearFeedback,}) {final _that = this;
switch (_that) {
case _UpdateLoanConfig() when updateLoanConfig != null:
return updateLoanConfig(_that.config);case _SaveInterestRate() when saveInterestRate != null:
return saveInterestRate(_that.rate);case _DeleteInterestRate() when deleteInterestRate != null:
return deleteInterestRate(_that.id);case _SaveCardInstallment() when saveCardInstallment != null:
return saveCardInstallment(_that.card);case _DeleteCardInstallment() when deleteCardInstallment != null:
return deleteCardInstallment(_that.id);case _CloseMonthlySnapshot() when closeMonthlySnapshot != null:
return closeMonthlySnapshot(_that.item,_that.userId);case _ApplySimulatorGoal() when applySimulatorGoal != null:
return applySimulatorGoal(_that.bundle,_that.params,_that.date);case _ClearFeedback() when clearFeedback != null:
return clearFeedback();case _:
  return null;

}
}

}

/// @nodoc


class _UpdateLoanConfig implements LoanConfigEvent {
  const _UpdateLoanConfig(this.config);
  

 final  LoanConfig config;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateLoanConfigCopyWith<_UpdateLoanConfig> get copyWith => __$UpdateLoanConfigCopyWithImpl<_UpdateLoanConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateLoanConfig&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode {
    return Object.hash(runtimeType,config);
}

@override
String toString() {
    return 'LoanConfigEvent.updateLoanConfig(config: $config)';
}


}

/// @nodoc
abstract mixin class _$UpdateLoanConfigCopyWith<$Res> implements $LoanConfigEventCopyWith<$Res> {
  factory _$UpdateLoanConfigCopyWith(_UpdateLoanConfig value, $Res Function(_UpdateLoanConfig) _then) = __$UpdateLoanConfigCopyWithImpl;
@useResult
$Res call({
 LoanConfig config
});


$LoanConfigCopyWith<$Res> get config;

}
/// @nodoc
class __$UpdateLoanConfigCopyWithImpl<$Res>
    implements _$UpdateLoanConfigCopyWith<$Res> {
  __$UpdateLoanConfigCopyWithImpl(this._self, this._then);

  final _UpdateLoanConfig _self;
  final $Res Function(_UpdateLoanConfig) _then;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? config = null,}) {
  return _then(_UpdateLoanConfig(
null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as LoanConfig,
  ));
}

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoanConfigCopyWith<$Res> get config {
  
  return $LoanConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class _SaveInterestRate implements LoanConfigEvent {
  const _SaveInterestRate(this.rate);
  

 final  InterestRateSchedule rate;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveInterestRateCopyWith<_SaveInterestRate> get copyWith => __$SaveInterestRateCopyWithImpl<_SaveInterestRate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveInterestRate&&(identical(other.rate, rate) || other.rate == rate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rate);
}

@override
String toString() {
    return 'LoanConfigEvent.saveInterestRate(rate: $rate)';
}


}

/// @nodoc
abstract mixin class _$SaveInterestRateCopyWith<$Res> implements $LoanConfigEventCopyWith<$Res> {
  factory _$SaveInterestRateCopyWith(_SaveInterestRate value, $Res Function(_SaveInterestRate) _then) = __$SaveInterestRateCopyWithImpl;
@useResult
$Res call({
 InterestRateSchedule rate
});


$InterestRateScheduleCopyWith<$Res> get rate;

}
/// @nodoc
class __$SaveInterestRateCopyWithImpl<$Res>
    implements _$SaveInterestRateCopyWith<$Res> {
  __$SaveInterestRateCopyWithImpl(this._self, this._then);

  final _SaveInterestRate _self;
  final $Res Function(_SaveInterestRate) _then;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rate = null,}) {
  return _then(_SaveInterestRate(
null == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as InterestRateSchedule,
  ));
}

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InterestRateScheduleCopyWith<$Res> get rate {
  
  return $InterestRateScheduleCopyWith<$Res>(_self.rate, (value) {
    return _then(_self.copyWith(rate: value));
  });
}
}

/// @nodoc


class _DeleteInterestRate implements LoanConfigEvent {
  const _DeleteInterestRate(this.id);
  

 final  String id;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteInterestRateCopyWith<_DeleteInterestRate> get copyWith => __$DeleteInterestRateCopyWithImpl<_DeleteInterestRate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteInterestRate&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'LoanConfigEvent.deleteInterestRate(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteInterestRateCopyWith<$Res> implements $LoanConfigEventCopyWith<$Res> {
  factory _$DeleteInterestRateCopyWith(_DeleteInterestRate value, $Res Function(_DeleteInterestRate) _then) = __$DeleteInterestRateCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$DeleteInterestRateCopyWithImpl<$Res>
    implements _$DeleteInterestRateCopyWith<$Res> {
  __$DeleteInterestRateCopyWithImpl(this._self, this._then);

  final _DeleteInterestRate _self;
  final $Res Function(_DeleteInterestRate) _then;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteInterestRate(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SaveCardInstallment implements LoanConfigEvent {
  const _SaveCardInstallment(this.card);
  

 final  CardInstallment card;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveCardInstallmentCopyWith<_SaveCardInstallment> get copyWith => __$SaveCardInstallmentCopyWithImpl<_SaveCardInstallment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveCardInstallment&&(identical(other.card, card) || other.card == card));
}


@override
int get hashCode {
    return Object.hash(runtimeType,card);
}

@override
String toString() {
    return 'LoanConfigEvent.saveCardInstallment(card: $card)';
}


}

/// @nodoc
abstract mixin class _$SaveCardInstallmentCopyWith<$Res> implements $LoanConfigEventCopyWith<$Res> {
  factory _$SaveCardInstallmentCopyWith(_SaveCardInstallment value, $Res Function(_SaveCardInstallment) _then) = __$SaveCardInstallmentCopyWithImpl;
@useResult
$Res call({
 CardInstallment card
});


$CardInstallmentCopyWith<$Res> get card;

}
/// @nodoc
class __$SaveCardInstallmentCopyWithImpl<$Res>
    implements _$SaveCardInstallmentCopyWith<$Res> {
  __$SaveCardInstallmentCopyWithImpl(this._self, this._then);

  final _SaveCardInstallment _self;
  final $Res Function(_SaveCardInstallment) _then;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? card = null,}) {
  return _then(_SaveCardInstallment(
null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as CardInstallment,
  ));
}

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardInstallmentCopyWith<$Res> get card {
  
  return $CardInstallmentCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}

/// @nodoc


class _DeleteCardInstallment implements LoanConfigEvent {
  const _DeleteCardInstallment(this.id);
  

 final  String id;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteCardInstallmentCopyWith<_DeleteCardInstallment> get copyWith => __$DeleteCardInstallmentCopyWithImpl<_DeleteCardInstallment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteCardInstallment&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'LoanConfigEvent.deleteCardInstallment(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteCardInstallmentCopyWith<$Res> implements $LoanConfigEventCopyWith<$Res> {
  factory _$DeleteCardInstallmentCopyWith(_DeleteCardInstallment value, $Res Function(_DeleteCardInstallment) _then) = __$DeleteCardInstallmentCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$DeleteCardInstallmentCopyWithImpl<$Res>
    implements _$DeleteCardInstallmentCopyWith<$Res> {
  __$DeleteCardInstallmentCopyWithImpl(this._self, this._then);

  final _DeleteCardInstallment _self;
  final $Res Function(_DeleteCardInstallment) _then;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteCardInstallment(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CloseMonthlySnapshot implements LoanConfigEvent {
  const _CloseMonthlySnapshot(this.item, this.userId);
  

 final  MonthlyScheduleItem item;
 final  String userId;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CloseMonthlySnapshotCopyWith<_CloseMonthlySnapshot> get copyWith => __$CloseMonthlySnapshotCopyWithImpl<_CloseMonthlySnapshot>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CloseMonthlySnapshot&&(identical(other.item, item) || other.item == item)&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item,userId);
}

@override
String toString() {
    return 'LoanConfigEvent.closeMonthlySnapshot(item: $item, userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$CloseMonthlySnapshotCopyWith<$Res> implements $LoanConfigEventCopyWith<$Res> {
  factory _$CloseMonthlySnapshotCopyWith(_CloseMonthlySnapshot value, $Res Function(_CloseMonthlySnapshot) _then) = __$CloseMonthlySnapshotCopyWithImpl;
@useResult
$Res call({
 MonthlyScheduleItem item, String userId
});


$MonthlyScheduleItemCopyWith<$Res> get item;

}
/// @nodoc
class __$CloseMonthlySnapshotCopyWithImpl<$Res>
    implements _$CloseMonthlySnapshotCopyWith<$Res> {
  __$CloseMonthlySnapshotCopyWithImpl(this._self, this._then);

  final _CloseMonthlySnapshot _self;
  final $Res Function(_CloseMonthlySnapshot) _then;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? item = null,Object? userId = null,}) {
  return _then(_CloseMonthlySnapshot(
null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as MonthlyScheduleItem,null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthlyScheduleItemCopyWith<$Res> get item {
  
  return $MonthlyScheduleItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc


class _ApplySimulatorGoal implements LoanConfigEvent {
  const _ApplySimulatorGoal({required this.bundle, required this.params, required this.date});
  

 final  PayoffDataBundle bundle;
 final  SimulatorParams params;
 final  DateTime date;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplySimulatorGoalCopyWith<_ApplySimulatorGoal> get copyWith => __$ApplySimulatorGoalCopyWithImpl<_ApplySimulatorGoal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplySimulatorGoal&&(identical(other.bundle, bundle) || other.bundle == bundle)&&(identical(other.params, params) || other.params == params)&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bundle,params,date);
}

@override
String toString() {
    return 'LoanConfigEvent.applySimulatorGoal(bundle: $bundle, params: $params, date: $date)';
}


}

/// @nodoc
abstract mixin class _$ApplySimulatorGoalCopyWith<$Res> implements $LoanConfigEventCopyWith<$Res> {
  factory _$ApplySimulatorGoalCopyWith(_ApplySimulatorGoal value, $Res Function(_ApplySimulatorGoal) _then) = __$ApplySimulatorGoalCopyWithImpl;
@useResult
$Res call({
 PayoffDataBundle bundle, SimulatorParams params, DateTime date
});


$PayoffDataBundleCopyWith<$Res> get bundle;$SimulatorParamsCopyWith<$Res> get params;

}
/// @nodoc
class __$ApplySimulatorGoalCopyWithImpl<$Res>
    implements _$ApplySimulatorGoalCopyWith<$Res> {
  __$ApplySimulatorGoalCopyWithImpl(this._self, this._then);

  final _ApplySimulatorGoal _self;
  final $Res Function(_ApplySimulatorGoal) _then;

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bundle = null,Object? params = null,Object? date = null,}) {
  return _then(_ApplySimulatorGoal(
bundle: null == bundle ? _self.bundle : bundle // ignore: cast_nullable_to_non_nullable
as PayoffDataBundle,params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as SimulatorParams,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffDataBundleCopyWith<$Res> get bundle {
  
  return $PayoffDataBundleCopyWith<$Res>(_self.bundle, (value) {
    return _then(_self.copyWith(bundle: value));
  });
}/// Create a copy of LoanConfigEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SimulatorParamsCopyWith<$Res> get params {
  
  return $SimulatorParamsCopyWith<$Res>(_self.params, (value) {
    return _then(_self.copyWith(params: value));
  });
}
}

/// @nodoc


class _ClearFeedback implements LoanConfigEvent {
  const _ClearFeedback();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoanConfigEvent.clearFeedback()';
}


}




// dart format on
