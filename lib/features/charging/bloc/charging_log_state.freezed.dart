// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'charging_log_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChargingLogState {

 int get startPercent; int get endPercent; ChargeType get chargeType; double get cost; DateTime get date; String get note; bool get isSubmitting; bool get submitted; String? get errorMessage;
/// Create a copy of ChargingLogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChargingLogStateCopyWith<ChargingLogState> get copyWith => _$ChargingLogStateCopyWithImpl<ChargingLogState>(this as ChargingLogState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChargingLogState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChargingLogState&&(identical(other.startPercent, _this.startPercent) || other.startPercent == _this.startPercent)&&(identical(other.endPercent, _this.endPercent) || other.endPercent == _this.endPercent)&&(identical(other.chargeType, _this.chargeType) || other.chargeType == _this.chargeType)&&(identical(other.cost, _this.cost) || other.cost == _this.cost)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting)&&(identical(other.submitted, _this.submitted) || other.submitted == _this.submitted)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as ChargingLogState;
  return Object.hash(runtimeType,_this.startPercent,_this.endPercent,_this.chargeType,_this.cost,_this.date,_this.note,_this.isSubmitting,_this.submitted,_this.errorMessage);
}

@override
String toString() {
  final _this = this as ChargingLogState;
  return 'ChargingLogState(startPercent: ${_this.startPercent}, endPercent: ${_this.endPercent}, chargeType: ${_this.chargeType}, cost: ${_this.cost}, date: ${_this.date}, note: ${_this.note}, isSubmitting: ${_this.isSubmitting}, submitted: ${_this.submitted}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $ChargingLogStateCopyWith<$Res>  {
  factory $ChargingLogStateCopyWith(ChargingLogState value, $Res Function(ChargingLogState) _then) = _$ChargingLogStateCopyWithImpl;
@useResult
$Res call({
 int startPercent, int endPercent, ChargeType chargeType, double cost, DateTime date, String note, bool isSubmitting, bool submitted, String? errorMessage
});




}
/// @nodoc
class _$ChargingLogStateCopyWithImpl<$Res>
    implements $ChargingLogStateCopyWith<$Res> {
  _$ChargingLogStateCopyWithImpl(this._self, this._then);

  final ChargingLogState _self;
  final $Res Function(ChargingLogState) _then;

/// Create a copy of ChargingLogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startPercent = null,Object? endPercent = null,Object? chargeType = null,Object? cost = null,Object? date = null,Object? note = null,Object? isSubmitting = null,Object? submitted = null,Object? errorMessage = freezed,}) {
  return _then(ChargingLogState(
startPercent: null == startPercent ? _self.startPercent : startPercent // ignore: cast_nullable_to_non_nullable
as int,endPercent: null == endPercent ? _self.endPercent : endPercent // ignore: cast_nullable_to_non_nullable
as int,chargeType: null == chargeType ? _self.chargeType : chargeType // ignore: cast_nullable_to_non_nullable
as ChargeType,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChargingLogState].
extension ChargingLogStatePatterns on ChargingLogState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChargingLogState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChargingLogState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChargingLogState value)  $default,){
final _that = this;
switch (_that) {
case _ChargingLogState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChargingLogState value)?  $default,){
final _that = this;
switch (_that) {
case _ChargingLogState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int startPercent,  int endPercent,  ChargeType chargeType,  double cost,  DateTime date,  String note,  bool isSubmitting,  bool submitted,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChargingLogState() when $default != null:
return $default(_that.startPercent,_that.endPercent,_that.chargeType,_that.cost,_that.date,_that.note,_that.isSubmitting,_that.submitted,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int startPercent,  int endPercent,  ChargeType chargeType,  double cost,  DateTime date,  String note,  bool isSubmitting,  bool submitted,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ChargingLogState():
return $default(_that.startPercent,_that.endPercent,_that.chargeType,_that.cost,_that.date,_that.note,_that.isSubmitting,_that.submitted,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int startPercent,  int endPercent,  ChargeType chargeType,  double cost,  DateTime date,  String note,  bool isSubmitting,  bool submitted,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ChargingLogState() when $default != null:
return $default(_that.startPercent,_that.endPercent,_that.chargeType,_that.cost,_that.date,_that.note,_that.isSubmitting,_that.submitted,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ChargingLogState extends ChargingLogState {
  const _ChargingLogState({this.startPercent = 20, this.endPercent = 80, this.chargeType = ChargeType.dc, this.cost = 0.0, required this.date, this.note = '', this.isSubmitting = false, this.submitted = false, this.errorMessage}): super._();
  

@override@JsonKey() final  int startPercent;
@override@JsonKey() final  int endPercent;
@override@JsonKey() final  ChargeType chargeType;
@override@JsonKey() final  double cost;
@override final  DateTime date;
@override@JsonKey() final  String note;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool submitted;
@override final  String? errorMessage;

/// Create a copy of ChargingLogState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChargingLogStateCopyWith<_ChargingLogState> get copyWith => __$ChargingLogStateCopyWithImpl<_ChargingLogState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChargingLogState&&(identical(other.startPercent, startPercent) || other.startPercent == startPercent)&&(identical(other.endPercent, endPercent) || other.endPercent == endPercent)&&(identical(other.chargeType, chargeType) || other.chargeType == chargeType)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.date, date) || other.date == date)&&(identical(other.note, note) || other.note == note)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,startPercent,endPercent,chargeType,cost,date,note,isSubmitting,submitted,errorMessage);
}

@override
String toString() {
    return 'ChargingLogState(startPercent: $startPercent, endPercent: $endPercent, chargeType: $chargeType, cost: $cost, date: $date, note: $note, isSubmitting: $isSubmitting, submitted: $submitted, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ChargingLogStateCopyWith<$Res> implements $ChargingLogStateCopyWith<$Res> {
  factory _$ChargingLogStateCopyWith(_ChargingLogState value, $Res Function(_ChargingLogState) _then) = __$ChargingLogStateCopyWithImpl;
@override @useResult
$Res call({
 int startPercent, int endPercent, ChargeType chargeType, double cost, DateTime date, String note, bool isSubmitting, bool submitted, String? errorMessage
});




}
/// @nodoc
class __$ChargingLogStateCopyWithImpl<$Res>
    implements _$ChargingLogStateCopyWith<$Res> {
  __$ChargingLogStateCopyWithImpl(this._self, this._then);

  final _ChargingLogState _self;
  final $Res Function(_ChargingLogState) _then;

/// Create a copy of ChargingLogState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startPercent = null,Object? endPercent = null,Object? chargeType = null,Object? cost = null,Object? date = null,Object? note = null,Object? isSubmitting = null,Object? submitted = null,Object? errorMessage = freezed,}) {
  return _then(_ChargingLogState(
startPercent: null == startPercent ? _self.startPercent : startPercent // ignore: cast_nullable_to_non_nullable
as int,endPercent: null == endPercent ? _self.endPercent : endPercent // ignore: cast_nullable_to_non_nullable
as int,chargeType: null == chargeType ? _self.chargeType : chargeType // ignore: cast_nullable_to_non_nullable
as ChargeType,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
