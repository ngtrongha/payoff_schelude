// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'simulator_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SimulatorParams {

 double get extraMonthlySavings; double get oneTimeLumpSumDeposit; double get floatingRateDeltaPercent; double? get savingsInterestRateOverride; double? get fixedMonthlySavingsOverride;
/// Create a copy of SimulatorParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SimulatorParamsCopyWith<SimulatorParams> get copyWith => _$SimulatorParamsCopyWithImpl<SimulatorParams>(this as SimulatorParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SimulatorParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SimulatorParams&&(identical(other.extraMonthlySavings, _this.extraMonthlySavings) || other.extraMonthlySavings == _this.extraMonthlySavings)&&(identical(other.oneTimeLumpSumDeposit, _this.oneTimeLumpSumDeposit) || other.oneTimeLumpSumDeposit == _this.oneTimeLumpSumDeposit)&&(identical(other.floatingRateDeltaPercent, _this.floatingRateDeltaPercent) || other.floatingRateDeltaPercent == _this.floatingRateDeltaPercent)&&(identical(other.savingsInterestRateOverride, _this.savingsInterestRateOverride) || other.savingsInterestRateOverride == _this.savingsInterestRateOverride)&&(identical(other.fixedMonthlySavingsOverride, _this.fixedMonthlySavingsOverride) || other.fixedMonthlySavingsOverride == _this.fixedMonthlySavingsOverride));
}


@override
int get hashCode {
  final _this = this as SimulatorParams;
  return Object.hash(runtimeType,_this.extraMonthlySavings,_this.oneTimeLumpSumDeposit,_this.floatingRateDeltaPercent,_this.savingsInterestRateOverride,_this.fixedMonthlySavingsOverride);
}

@override
String toString() {
  final _this = this as SimulatorParams;
  return 'SimulatorParams(extraMonthlySavings: ${_this.extraMonthlySavings}, oneTimeLumpSumDeposit: ${_this.oneTimeLumpSumDeposit}, floatingRateDeltaPercent: ${_this.floatingRateDeltaPercent}, savingsInterestRateOverride: ${_this.savingsInterestRateOverride}, fixedMonthlySavingsOverride: ${_this.fixedMonthlySavingsOverride})';
}


}

/// @nodoc
abstract mixin class $SimulatorParamsCopyWith<$Res>  {
  factory $SimulatorParamsCopyWith(SimulatorParams value, $Res Function(SimulatorParams) _then) = _$SimulatorParamsCopyWithImpl;
@useResult
$Res call({
 double extraMonthlySavings, double oneTimeLumpSumDeposit, double floatingRateDeltaPercent, double? savingsInterestRateOverride, double? fixedMonthlySavingsOverride
});




}
/// @nodoc
class _$SimulatorParamsCopyWithImpl<$Res>
    implements $SimulatorParamsCopyWith<$Res> {
  _$SimulatorParamsCopyWithImpl(this._self, this._then);

  final SimulatorParams _self;
  final $Res Function(SimulatorParams) _then;

/// Create a copy of SimulatorParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? extraMonthlySavings = null,Object? oneTimeLumpSumDeposit = null,Object? floatingRateDeltaPercent = null,Object? savingsInterestRateOverride = freezed,Object? fixedMonthlySavingsOverride = freezed,}) {
  return _then(SimulatorParams(
extraMonthlySavings: null == extraMonthlySavings ? _self.extraMonthlySavings : extraMonthlySavings // ignore: cast_nullable_to_non_nullable
as double,oneTimeLumpSumDeposit: null == oneTimeLumpSumDeposit ? _self.oneTimeLumpSumDeposit : oneTimeLumpSumDeposit // ignore: cast_nullable_to_non_nullable
as double,floatingRateDeltaPercent: null == floatingRateDeltaPercent ? _self.floatingRateDeltaPercent : floatingRateDeltaPercent // ignore: cast_nullable_to_non_nullable
as double,savingsInterestRateOverride: freezed == savingsInterestRateOverride ? _self.savingsInterestRateOverride : savingsInterestRateOverride // ignore: cast_nullable_to_non_nullable
as double?,fixedMonthlySavingsOverride: freezed == fixedMonthlySavingsOverride ? _self.fixedMonthlySavingsOverride : fixedMonthlySavingsOverride // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [SimulatorParams].
extension SimulatorParamsPatterns on SimulatorParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SimulatorParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SimulatorParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SimulatorParams value)  $default,){
final _that = this;
switch (_that) {
case _SimulatorParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SimulatorParams value)?  $default,){
final _that = this;
switch (_that) {
case _SimulatorParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double extraMonthlySavings,  double oneTimeLumpSumDeposit,  double floatingRateDeltaPercent,  double? savingsInterestRateOverride,  double? fixedMonthlySavingsOverride)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SimulatorParams() when $default != null:
return $default(_that.extraMonthlySavings,_that.oneTimeLumpSumDeposit,_that.floatingRateDeltaPercent,_that.savingsInterestRateOverride,_that.fixedMonthlySavingsOverride);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double extraMonthlySavings,  double oneTimeLumpSumDeposit,  double floatingRateDeltaPercent,  double? savingsInterestRateOverride,  double? fixedMonthlySavingsOverride)  $default,) {final _that = this;
switch (_that) {
case _SimulatorParams():
return $default(_that.extraMonthlySavings,_that.oneTimeLumpSumDeposit,_that.floatingRateDeltaPercent,_that.savingsInterestRateOverride,_that.fixedMonthlySavingsOverride);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double extraMonthlySavings,  double oneTimeLumpSumDeposit,  double floatingRateDeltaPercent,  double? savingsInterestRateOverride,  double? fixedMonthlySavingsOverride)?  $default,) {final _that = this;
switch (_that) {
case _SimulatorParams() when $default != null:
return $default(_that.extraMonthlySavings,_that.oneTimeLumpSumDeposit,_that.floatingRateDeltaPercent,_that.savingsInterestRateOverride,_that.fixedMonthlySavingsOverride);case _:
  return null;

}
}

}

/// @nodoc


class _SimulatorParams extends SimulatorParams {
  const _SimulatorParams({this.extraMonthlySavings = 0.0, this.oneTimeLumpSumDeposit = 0.0, this.floatingRateDeltaPercent = 0.0, this.savingsInterestRateOverride, this.fixedMonthlySavingsOverride}): super._();
  

@override@JsonKey() final  double extraMonthlySavings;
@override@JsonKey() final  double oneTimeLumpSumDeposit;
@override@JsonKey() final  double floatingRateDeltaPercent;
@override final  double? savingsInterestRateOverride;
@override final  double? fixedMonthlySavingsOverride;

/// Create a copy of SimulatorParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SimulatorParamsCopyWith<_SimulatorParams> get copyWith => __$SimulatorParamsCopyWithImpl<_SimulatorParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SimulatorParams&&(identical(other.extraMonthlySavings, extraMonthlySavings) || other.extraMonthlySavings == extraMonthlySavings)&&(identical(other.oneTimeLumpSumDeposit, oneTimeLumpSumDeposit) || other.oneTimeLumpSumDeposit == oneTimeLumpSumDeposit)&&(identical(other.floatingRateDeltaPercent, floatingRateDeltaPercent) || other.floatingRateDeltaPercent == floatingRateDeltaPercent)&&(identical(other.savingsInterestRateOverride, savingsInterestRateOverride) || other.savingsInterestRateOverride == savingsInterestRateOverride)&&(identical(other.fixedMonthlySavingsOverride, fixedMonthlySavingsOverride) || other.fixedMonthlySavingsOverride == fixedMonthlySavingsOverride));
}


@override
int get hashCode {
    return Object.hash(runtimeType,extraMonthlySavings,oneTimeLumpSumDeposit,floatingRateDeltaPercent,savingsInterestRateOverride,fixedMonthlySavingsOverride);
}

@override
String toString() {
    return 'SimulatorParams(extraMonthlySavings: $extraMonthlySavings, oneTimeLumpSumDeposit: $oneTimeLumpSumDeposit, floatingRateDeltaPercent: $floatingRateDeltaPercent, savingsInterestRateOverride: $savingsInterestRateOverride, fixedMonthlySavingsOverride: $fixedMonthlySavingsOverride)';
}


}

/// @nodoc
abstract mixin class _$SimulatorParamsCopyWith<$Res> implements $SimulatorParamsCopyWith<$Res> {
  factory _$SimulatorParamsCopyWith(_SimulatorParams value, $Res Function(_SimulatorParams) _then) = __$SimulatorParamsCopyWithImpl;
@override @useResult
$Res call({
 double extraMonthlySavings, double oneTimeLumpSumDeposit, double floatingRateDeltaPercent, double? savingsInterestRateOverride, double? fixedMonthlySavingsOverride
});




}
/// @nodoc
class __$SimulatorParamsCopyWithImpl<$Res>
    implements _$SimulatorParamsCopyWith<$Res> {
  __$SimulatorParamsCopyWithImpl(this._self, this._then);

  final _SimulatorParams _self;
  final $Res Function(_SimulatorParams) _then;

/// Create a copy of SimulatorParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? extraMonthlySavings = null,Object? oneTimeLumpSumDeposit = null,Object? floatingRateDeltaPercent = null,Object? savingsInterestRateOverride = freezed,Object? fixedMonthlySavingsOverride = freezed,}) {
  return _then(_SimulatorParams(
extraMonthlySavings: null == extraMonthlySavings ? _self.extraMonthlySavings : extraMonthlySavings // ignore: cast_nullable_to_non_nullable
as double,oneTimeLumpSumDeposit: null == oneTimeLumpSumDeposit ? _self.oneTimeLumpSumDeposit : oneTimeLumpSumDeposit // ignore: cast_nullable_to_non_nullable
as double,floatingRateDeltaPercent: null == floatingRateDeltaPercent ? _self.floatingRateDeltaPercent : floatingRateDeltaPercent // ignore: cast_nullable_to_non_nullable
as double,savingsInterestRateOverride: freezed == savingsInterestRateOverride ? _self.savingsInterestRateOverride : savingsInterestRateOverride // ignore: cast_nullable_to_non_nullable
as double?,fixedMonthlySavingsOverride: freezed == fixedMonthlySavingsOverride ? _self.fixedMonthlySavingsOverride : fixedMonthlySavingsOverride // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
