// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_log_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuickLogState {

 TransactionType get type; String get category; double get amount; DateTime get date; String get note; double get taxRatePercent; bool get isSubmitting; bool get submitted; String? get errorMessage;
/// Create a copy of QuickLogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuickLogStateCopyWith<QuickLogState> get copyWith => _$QuickLogStateCopyWithImpl<QuickLogState>(this as QuickLogState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QuickLogState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuickLogState&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.taxRatePercent, _this.taxRatePercent) || other.taxRatePercent == _this.taxRatePercent)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting)&&(identical(other.submitted, _this.submitted) || other.submitted == _this.submitted)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as QuickLogState;
  return Object.hash(runtimeType,_this.type,_this.category,_this.amount,_this.date,_this.note,_this.taxRatePercent,_this.isSubmitting,_this.submitted,_this.errorMessage);
}

@override
String toString() {
  final _this = this as QuickLogState;
  return 'QuickLogState(type: ${_this.type}, category: ${_this.category}, amount: ${_this.amount}, date: ${_this.date}, note: ${_this.note}, taxRatePercent: ${_this.taxRatePercent}, isSubmitting: ${_this.isSubmitting}, submitted: ${_this.submitted}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $QuickLogStateCopyWith<$Res>  {
  factory $QuickLogStateCopyWith(QuickLogState value, $Res Function(QuickLogState) _then) = _$QuickLogStateCopyWithImpl;
@useResult
$Res call({
 TransactionType type, String category, double amount, DateTime date, String note, double taxRatePercent, bool isSubmitting, bool submitted, String? errorMessage
});




}
/// @nodoc
class _$QuickLogStateCopyWithImpl<$Res>
    implements $QuickLogStateCopyWith<$Res> {
  _$QuickLogStateCopyWithImpl(this._self, this._then);

  final QuickLogState _self;
  final $Res Function(QuickLogState) _then;

/// Create a copy of QuickLogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? category = null,Object? amount = null,Object? date = null,Object? note = null,Object? taxRatePercent = null,Object? isSubmitting = null,Object? submitted = null,Object? errorMessage = freezed,}) {
  return _then(QuickLogState(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,taxRatePercent: null == taxRatePercent ? _self.taxRatePercent : taxRatePercent // ignore: cast_nullable_to_non_nullable
as double,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuickLogState].
extension QuickLogStatePatterns on QuickLogState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuickLogState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuickLogState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuickLogState value)  $default,){
final _that = this;
switch (_that) {
case _QuickLogState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuickLogState value)?  $default,){
final _that = this;
switch (_that) {
case _QuickLogState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionType type,  String category,  double amount,  DateTime date,  String note,  double taxRatePercent,  bool isSubmitting,  bool submitted,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuickLogState() when $default != null:
return $default(_that.type,_that.category,_that.amount,_that.date,_that.note,_that.taxRatePercent,_that.isSubmitting,_that.submitted,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionType type,  String category,  double amount,  DateTime date,  String note,  double taxRatePercent,  bool isSubmitting,  bool submitted,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _QuickLogState():
return $default(_that.type,_that.category,_that.amount,_that.date,_that.note,_that.taxRatePercent,_that.isSubmitting,_that.submitted,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionType type,  String category,  double amount,  DateTime date,  String note,  double taxRatePercent,  bool isSubmitting,  bool submitted,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _QuickLogState() when $default != null:
return $default(_that.type,_that.category,_that.amount,_that.date,_that.note,_that.taxRatePercent,_that.isSubmitting,_that.submitted,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _QuickLogState extends QuickLogState {
  const _QuickLogState({this.type = TransactionType.income, this.category = 'Xanh SM Platform', this.amount = 0.0, required this.date, this.note = '', this.taxRatePercent = 4.5, this.isSubmitting = false, this.submitted = false, this.errorMessage}): super._();
  

@override@JsonKey() final  TransactionType type;
@override@JsonKey() final  String category;
@override@JsonKey() final  double amount;
@override final  DateTime date;
@override@JsonKey() final  String note;
@override@JsonKey() final  double taxRatePercent;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool submitted;
@override final  String? errorMessage;

/// Create a copy of QuickLogState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuickLogStateCopyWith<_QuickLogState> get copyWith => __$QuickLogStateCopyWithImpl<_QuickLogState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuickLogState&&(identical(other.type, type) || other.type == type)&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date)&&(identical(other.note, note) || other.note == note)&&(identical(other.taxRatePercent, taxRatePercent) || other.taxRatePercent == taxRatePercent)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,category,amount,date,note,taxRatePercent,isSubmitting,submitted,errorMessage);
}

@override
String toString() {
    return 'QuickLogState(type: $type, category: $category, amount: $amount, date: $date, note: $note, taxRatePercent: $taxRatePercent, isSubmitting: $isSubmitting, submitted: $submitted, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$QuickLogStateCopyWith<$Res> implements $QuickLogStateCopyWith<$Res> {
  factory _$QuickLogStateCopyWith(_QuickLogState value, $Res Function(_QuickLogState) _then) = __$QuickLogStateCopyWithImpl;
@override @useResult
$Res call({
 TransactionType type, String category, double amount, DateTime date, String note, double taxRatePercent, bool isSubmitting, bool submitted, String? errorMessage
});




}
/// @nodoc
class __$QuickLogStateCopyWithImpl<$Res>
    implements _$QuickLogStateCopyWith<$Res> {
  __$QuickLogStateCopyWithImpl(this._self, this._then);

  final _QuickLogState _self;
  final $Res Function(_QuickLogState) _then;

/// Create a copy of QuickLogState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? category = null,Object? amount = null,Object? date = null,Object? note = null,Object? taxRatePercent = null,Object? isSubmitting = null,Object? submitted = null,Object? errorMessage = freezed,}) {
  return _then(_QuickLogState(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,taxRatePercent: null == taxRatePercent ? _self.taxRatePercent : taxRatePercent // ignore: cast_nullable_to_non_nullable
as double,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,submitted: null == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
