// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'savings_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SavingsState {

 SavingsOperationMode get mode; double get amount; DateTime get date; String get note; double get currentBalance; int get currentPayoffMonth; PayoffProjection? get previewProjection; int get previewMonthsDelta; double get previewNewBalance; bool get isSubmitting; bool get submitted; String? get errorMessage;
/// Create a copy of SavingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavingsStateCopyWith<SavingsState> get copyWith => _$SavingsStateCopyWithImpl<SavingsState>(this as SavingsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SavingsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavingsState&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.currentBalance, _this.currentBalance) || other.currentBalance == _this.currentBalance)&&(identical(other.currentPayoffMonth, _this.currentPayoffMonth) || other.currentPayoffMonth == _this.currentPayoffMonth)&&(identical(other.previewProjection, _this.previewProjection) || other.previewProjection == _this.previewProjection)&&(identical(other.previewMonthsDelta, _this.previewMonthsDelta) || other.previewMonthsDelta == _this.previewMonthsDelta)&&(identical(other.previewNewBalance, _this.previewNewBalance) || other.previewNewBalance == _this.previewNewBalance)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting)&&(identical(other.submitted, _this.submitted) || other.submitted == _this.submitted)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as SavingsState;
  return Object.hash(runtimeType,_this.mode,_this.amount,_this.date,_this.note,_this.currentBalance,_this.currentPayoffMonth,_this.previewProjection,_this.previewMonthsDelta,_this.previewNewBalance,_this.isSubmitting,_this.submitted,_this.errorMessage);
}

@override
String toString() {
  final _this = this as SavingsState;
  return 'SavingsState(mode: ${_this.mode}, amount: ${_this.amount}, date: ${_this.date}, note: ${_this.note}, currentBalance: ${_this.currentBalance}, currentPayoffMonth: ${_this.currentPayoffMonth}, previewProjection: ${_this.previewProjection}, previewMonthsDelta: ${_this.previewMonthsDelta}, previewNewBalance: ${_this.previewNewBalance}, isSubmitting: ${_this.isSubmitting}, submitted: ${_this.submitted}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $SavingsStateCopyWith<$Res>  {
  factory $SavingsStateCopyWith(SavingsState value, $Res Function(SavingsState) _then) = _$SavingsStateCopyWithImpl;
@useResult
$Res call({
 SavingsOperationMode mode, double amount, DateTime date, String note, double currentBalance, int currentPayoffMonth, PayoffProjection? previewProjection, int previewMonthsDelta, double previewNewBalance, bool isSubmitting, bool submitted, String? errorMessage
});


$PayoffProjectionCopyWith<$Res>? get previewProjection;

}
/// @nodoc
class _$SavingsStateCopyWithImpl<$Res>
    implements $SavingsStateCopyWith<$Res> {
  _$SavingsStateCopyWithImpl(this._self, this._then);

  final SavingsState _self;
  final $Res Function(SavingsState) _then;

/// Create a copy of SavingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? amount = null,Object? date = null,Object? note = null,Object? currentBalance = null,Object? currentPayoffMonth = null,Object? previewProjection = freezed,Object? previewMonthsDelta = null,Object? previewNewBalance = null,Object? isSubmitting = null,Object? submitted = null,Object? errorMessage = freezed,}) {
  return _then(SavingsState(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SavingsOperationMode,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,currentBalance: null == currentBalance ? _self.currentBalance : currentBalance // ignore: cast_nullable_to_non_nullable
as double,currentPayoffMonth: null == currentPayoffMonth ? _self.currentPayoffMonth : currentPayoffMonth // ignore: cast_nullable_to_non_nullable
as int,previewProjection: freezed == previewProjection ? _self.previewProjection : previewProjection // ignore: cast_nullable_to_non_nullable
as PayoffProjection?,previewMonthsDelta: null == previewMonthsDelta ? _self.previewMonthsDelta : previewMonthsDelta // ignore: cast_nullable_to_non_nullable
as int,previewNewBalance: null == previewNewBalance ? _self.previewNewBalance : previewNewBalance // ignore: cast_nullable_to_non_nullable
as double,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SavingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffProjectionCopyWith<$Res>? get previewProjection {
    if (_self.previewProjection == null) {
    return null;
  }

  return $PayoffProjectionCopyWith<$Res>(_self.previewProjection!, (value) {
    return _then(_self.copyWith(previewProjection: value));
  });
}
}


/// Adds pattern-matching-related methods to [SavingsState].
extension SavingsStatePatterns on SavingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavingsState value)  $default,){
final _that = this;
switch (_that) {
case _SavingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavingsState value)?  $default,){
final _that = this;
switch (_that) {
case _SavingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SavingsOperationMode mode,  double amount,  DateTime date,  String note,  double currentBalance,  int currentPayoffMonth,  PayoffProjection? previewProjection,  int previewMonthsDelta,  double previewNewBalance,  bool isSubmitting,  bool submitted,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavingsState() when $default != null:
return $default(_that.mode,_that.amount,_that.date,_that.note,_that.currentBalance,_that.currentPayoffMonth,_that.previewProjection,_that.previewMonthsDelta,_that.previewNewBalance,_that.isSubmitting,_that.submitted,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SavingsOperationMode mode,  double amount,  DateTime date,  String note,  double currentBalance,  int currentPayoffMonth,  PayoffProjection? previewProjection,  int previewMonthsDelta,  double previewNewBalance,  bool isSubmitting,  bool submitted,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _SavingsState():
return $default(_that.mode,_that.amount,_that.date,_that.note,_that.currentBalance,_that.currentPayoffMonth,_that.previewProjection,_that.previewMonthsDelta,_that.previewNewBalance,_that.isSubmitting,_that.submitted,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SavingsOperationMode mode,  double amount,  DateTime date,  String note,  double currentBalance,  int currentPayoffMonth,  PayoffProjection? previewProjection,  int previewMonthsDelta,  double previewNewBalance,  bool isSubmitting,  bool submitted,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _SavingsState() when $default != null:
return $default(_that.mode,_that.amount,_that.date,_that.note,_that.currentBalance,_that.currentPayoffMonth,_that.previewProjection,_that.previewMonthsDelta,_that.previewNewBalance,_that.isSubmitting,_that.submitted,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _SavingsState implements SavingsState {
  const _SavingsState({this.mode = SavingsOperationMode.deposit, this.amount = 0.0, required this.date, this.note = '', required this.currentBalance, required this.currentPayoffMonth, this.previewProjection, this.previewMonthsDelta = 0, this.previewNewBalance = 0.0, this.isSubmitting = false, this.submitted = false, this.errorMessage});
  

@override@JsonKey() final  SavingsOperationMode mode;
@override@JsonKey() final  double amount;
@override final  DateTime date;
@override@JsonKey() final  String note;
@override final  double currentBalance;
@override final  int currentPayoffMonth;
@override final  PayoffProjection? previewProjection;
@override@JsonKey() final  int previewMonthsDelta;
@override@JsonKey() final  double previewNewBalance;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool submitted;
@override final  String? errorMessage;

/// Create a copy of SavingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavingsStateCopyWith<_SavingsState> get copyWith => __$SavingsStateCopyWithImpl<_SavingsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavingsState&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date)&&(identical(other.note, note) || other.note == note)&&(identical(other.currentBalance, currentBalance) || other.currentBalance == currentBalance)&&(identical(other.currentPayoffMonth, currentPayoffMonth) || other.currentPayoffMonth == currentPayoffMonth)&&(identical(other.previewProjection, previewProjection) || other.previewProjection == previewProjection)&&(identical(other.previewMonthsDelta, previewMonthsDelta) || other.previewMonthsDelta == previewMonthsDelta)&&(identical(other.previewNewBalance, previewNewBalance) || other.previewNewBalance == previewNewBalance)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode,amount,date,note,currentBalance,currentPayoffMonth,previewProjection,previewMonthsDelta,previewNewBalance,isSubmitting,submitted,errorMessage);
}

@override
String toString() {
    return 'SavingsState(mode: $mode, amount: $amount, date: $date, note: $note, currentBalance: $currentBalance, currentPayoffMonth: $currentPayoffMonth, previewProjection: $previewProjection, previewMonthsDelta: $previewMonthsDelta, previewNewBalance: $previewNewBalance, isSubmitting: $isSubmitting, submitted: $submitted, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$SavingsStateCopyWith<$Res> implements $SavingsStateCopyWith<$Res> {
  factory _$SavingsStateCopyWith(_SavingsState value, $Res Function(_SavingsState) _then) = __$SavingsStateCopyWithImpl;
@override @useResult
$Res call({
 SavingsOperationMode mode, double amount, DateTime date, String note, double currentBalance, int currentPayoffMonth, PayoffProjection? previewProjection, int previewMonthsDelta, double previewNewBalance, bool isSubmitting, bool submitted, String? errorMessage
});


@override $PayoffProjectionCopyWith<$Res>? get previewProjection;

}
/// @nodoc
class __$SavingsStateCopyWithImpl<$Res>
    implements _$SavingsStateCopyWith<$Res> {
  __$SavingsStateCopyWithImpl(this._self, this._then);

  final _SavingsState _self;
  final $Res Function(_SavingsState) _then;

/// Create a copy of SavingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? amount = null,Object? date = null,Object? note = null,Object? currentBalance = null,Object? currentPayoffMonth = null,Object? previewProjection = freezed,Object? previewMonthsDelta = null,Object? previewNewBalance = null,Object? isSubmitting = null,Object? submitted = null,Object? errorMessage = freezed,}) {
  return _then(_SavingsState(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SavingsOperationMode,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,currentBalance: null == currentBalance ? _self.currentBalance : currentBalance // ignore: cast_nullable_to_non_nullable
as double,currentPayoffMonth: null == currentPayoffMonth ? _self.currentPayoffMonth : currentPayoffMonth // ignore: cast_nullable_to_non_nullable
as int,previewProjection: freezed == previewProjection ? _self.previewProjection : previewProjection // ignore: cast_nullable_to_non_nullable
as PayoffProjection?,previewMonthsDelta: null == previewMonthsDelta ? _self.previewMonthsDelta : previewMonthsDelta // ignore: cast_nullable_to_non_nullable
as int,previewNewBalance: null == previewNewBalance ? _self.previewNewBalance : previewNewBalance // ignore: cast_nullable_to_non_nullable
as double,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SavingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffProjectionCopyWith<$Res>? get previewProjection {
    if (_self.previewProjection == null) {
    return null;
  }

  return $PayoffProjectionCopyWith<$Res>(_self.previewProjection!, (value) {
    return _then(_self.copyWith(previewProjection: value));
  });
}
}

// dart format on
