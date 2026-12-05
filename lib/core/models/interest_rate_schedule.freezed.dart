// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'interest_rate_schedule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InterestRateSchedule {

 String get id; String get loanConfigId; String get userId; int get effectiveMonth;@NullableDateOnlyConverter() DateTime? get effectiveDate;@SafeDoubleConverter() double get annualRate; String get note;
/// Create a copy of InterestRateSchedule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InterestRateScheduleCopyWith<InterestRateSchedule> get copyWith => _$InterestRateScheduleCopyWithImpl<InterestRateSchedule>(this as InterestRateSchedule, _$identity);

  /// Serializes this InterestRateSchedule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InterestRateSchedule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InterestRateSchedule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.loanConfigId, _this.loanConfigId) || other.loanConfigId == _this.loanConfigId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.effectiveMonth, _this.effectiveMonth) || other.effectiveMonth == _this.effectiveMonth)&&(identical(other.effectiveDate, _this.effectiveDate) || other.effectiveDate == _this.effectiveDate)&&(identical(other.annualRate, _this.annualRate) || other.annualRate == _this.annualRate)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InterestRateSchedule;
  return Object.hash(runtimeType,_this.id,_this.loanConfigId,_this.userId,_this.effectiveMonth,_this.effectiveDate,_this.annualRate,_this.note);
}

@override
String toString() {
  final _this = this as InterestRateSchedule;
  return 'InterestRateSchedule(id: ${_this.id}, loanConfigId: ${_this.loanConfigId}, userId: ${_this.userId}, effectiveMonth: ${_this.effectiveMonth}, effectiveDate: ${_this.effectiveDate}, annualRate: ${_this.annualRate}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $InterestRateScheduleCopyWith<$Res>  {
  factory $InterestRateScheduleCopyWith(InterestRateSchedule value, $Res Function(InterestRateSchedule) _then) = _$InterestRateScheduleCopyWithImpl;
@useResult
$Res call({
 String id, String loanConfigId, String userId, int effectiveMonth,@NullableDateOnlyConverter() DateTime? effectiveDate,@SafeDoubleConverter() double annualRate, String note
});




}
/// @nodoc
class _$InterestRateScheduleCopyWithImpl<$Res>
    implements $InterestRateScheduleCopyWith<$Res> {
  _$InterestRateScheduleCopyWithImpl(this._self, this._then);

  final InterestRateSchedule _self;
  final $Res Function(InterestRateSchedule) _then;

/// Create a copy of InterestRateSchedule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? loanConfigId = null,Object? userId = null,Object? effectiveMonth = null,Object? effectiveDate = freezed,Object? annualRate = null,Object? note = null,}) {
  return _then(InterestRateSchedule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,loanConfigId: null == loanConfigId ? _self.loanConfigId : loanConfigId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,effectiveMonth: null == effectiveMonth ? _self.effectiveMonth : effectiveMonth // ignore: cast_nullable_to_non_nullable
as int,effectiveDate: freezed == effectiveDate ? _self.effectiveDate : effectiveDate // ignore: cast_nullable_to_non_nullable
as DateTime?,annualRate: null == annualRate ? _self.annualRate : annualRate // ignore: cast_nullable_to_non_nullable
as double,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InterestRateSchedule].
extension InterestRateSchedulePatterns on InterestRateSchedule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InterestRateSchedule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InterestRateSchedule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InterestRateSchedule value)  $default,){
final _that = this;
switch (_that) {
case _InterestRateSchedule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InterestRateSchedule value)?  $default,){
final _that = this;
switch (_that) {
case _InterestRateSchedule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String loanConfigId,  String userId,  int effectiveMonth, @NullableDateOnlyConverter()  DateTime? effectiveDate, @SafeDoubleConverter()  double annualRate,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InterestRateSchedule() when $default != null:
return $default(_that.id,_that.loanConfigId,_that.userId,_that.effectiveMonth,_that.effectiveDate,_that.annualRate,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String loanConfigId,  String userId,  int effectiveMonth, @NullableDateOnlyConverter()  DateTime? effectiveDate, @SafeDoubleConverter()  double annualRate,  String note)  $default,) {final _that = this;
switch (_that) {
case _InterestRateSchedule():
return $default(_that.id,_that.loanConfigId,_that.userId,_that.effectiveMonth,_that.effectiveDate,_that.annualRate,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String loanConfigId,  String userId,  int effectiveMonth, @NullableDateOnlyConverter()  DateTime? effectiveDate, @SafeDoubleConverter()  double annualRate,  String note)?  $default,) {final _that = this;
switch (_that) {
case _InterestRateSchedule() when $default != null:
return $default(_that.id,_that.loanConfigId,_that.userId,_that.effectiveMonth,_that.effectiveDate,_that.annualRate,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InterestRateSchedule extends InterestRateSchedule {
  const _InterestRateSchedule({required this.id, required this.loanConfigId, required this.userId, required this.effectiveMonth, @NullableDateOnlyConverter() this.effectiveDate, @SafeDoubleConverter() required this.annualRate, this.note = ''}): super._();
  factory _InterestRateSchedule.fromJson(Map<String, dynamic> json) => _$InterestRateScheduleFromJson(json);

@override final  String id;
@override final  String loanConfigId;
@override final  String userId;
@override final  int effectiveMonth;
@override@NullableDateOnlyConverter() final  DateTime? effectiveDate;
@override@SafeDoubleConverter() final  double annualRate;
@override@JsonKey() final  String note;

/// Create a copy of InterestRateSchedule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InterestRateScheduleCopyWith<_InterestRateSchedule> get copyWith => __$InterestRateScheduleCopyWithImpl<_InterestRateSchedule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InterestRateScheduleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InterestRateSchedule&&(identical(other.id, id) || other.id == id)&&(identical(other.loanConfigId, loanConfigId) || other.loanConfigId == loanConfigId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.effectiveMonth, effectiveMonth) || other.effectiveMonth == effectiveMonth)&&(identical(other.effectiveDate, effectiveDate) || other.effectiveDate == effectiveDate)&&(identical(other.annualRate, annualRate) || other.annualRate == annualRate)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,loanConfigId,userId,effectiveMonth,effectiveDate,annualRate,note);
}

@override
String toString() {
    return 'InterestRateSchedule(id: $id, loanConfigId: $loanConfigId, userId: $userId, effectiveMonth: $effectiveMonth, effectiveDate: $effectiveDate, annualRate: $annualRate, note: $note)';
}


}

/// @nodoc
abstract mixin class _$InterestRateScheduleCopyWith<$Res> implements $InterestRateScheduleCopyWith<$Res> {
  factory _$InterestRateScheduleCopyWith(_InterestRateSchedule value, $Res Function(_InterestRateSchedule) _then) = __$InterestRateScheduleCopyWithImpl;
@override @useResult
$Res call({
 String id, String loanConfigId, String userId, int effectiveMonth,@NullableDateOnlyConverter() DateTime? effectiveDate,@SafeDoubleConverter() double annualRate, String note
});




}
/// @nodoc
class __$InterestRateScheduleCopyWithImpl<$Res>
    implements _$InterestRateScheduleCopyWith<$Res> {
  __$InterestRateScheduleCopyWithImpl(this._self, this._then);

  final _InterestRateSchedule _self;
  final $Res Function(_InterestRateSchedule) _then;

/// Create a copy of InterestRateSchedule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? loanConfigId = null,Object? userId = null,Object? effectiveMonth = null,Object? effectiveDate = freezed,Object? annualRate = null,Object? note = null,}) {
  return _then(_InterestRateSchedule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,loanConfigId: null == loanConfigId ? _self.loanConfigId : loanConfigId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,effectiveMonth: null == effectiveMonth ? _self.effectiveMonth : effectiveMonth // ignore: cast_nullable_to_non_nullable
as int,effectiveDate: freezed == effectiveDate ? _self.effectiveDate : effectiveDate // ignore: cast_nullable_to_non_nullable
as DateTime?,annualRate: null == annualRate ? _self.annualRate : annualRate // ignore: cast_nullable_to_non_nullable
as double,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
