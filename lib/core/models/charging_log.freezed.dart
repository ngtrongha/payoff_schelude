// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'charging_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChargingLog {

 String get id; String get userId;@DateOnlyConverter() DateTime get date; int get startPercent; int get endPercent; ChargeType get chargeType;@SafeDoubleConverter() double get cost; String? get transactionId; String get note; DateTime? get createdAt;
/// Create a copy of ChargingLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChargingLogCopyWith<ChargingLog> get copyWith => _$ChargingLogCopyWithImpl<ChargingLog>(this as ChargingLog, _$identity);

  /// Serializes this ChargingLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChargingLog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChargingLog&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.startPercent, _this.startPercent) || other.startPercent == _this.startPercent)&&(identical(other.endPercent, _this.endPercent) || other.endPercent == _this.endPercent)&&(identical(other.chargeType, _this.chargeType) || other.chargeType == _this.chargeType)&&(identical(other.cost, _this.cost) || other.cost == _this.cost)&&(identical(other.transactionId, _this.transactionId) || other.transactionId == _this.transactionId)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChargingLog;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.date,_this.startPercent,_this.endPercent,_this.chargeType,_this.cost,_this.transactionId,_this.note,_this.createdAt);
}

@override
String toString() {
  final _this = this as ChargingLog;
  return 'ChargingLog(id: ${_this.id}, userId: ${_this.userId}, date: ${_this.date}, startPercent: ${_this.startPercent}, endPercent: ${_this.endPercent}, chargeType: ${_this.chargeType}, cost: ${_this.cost}, transactionId: ${_this.transactionId}, note: ${_this.note}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ChargingLogCopyWith<$Res>  {
  factory $ChargingLogCopyWith(ChargingLog value, $Res Function(ChargingLog) _then) = _$ChargingLogCopyWithImpl;
@useResult
$Res call({
 String id, String userId,@DateOnlyConverter() DateTime date, int startPercent, int endPercent, ChargeType chargeType,@SafeDoubleConverter() double cost, String? transactionId, String note, DateTime? createdAt
});




}
/// @nodoc
class _$ChargingLogCopyWithImpl<$Res>
    implements $ChargingLogCopyWith<$Res> {
  _$ChargingLogCopyWithImpl(this._self, this._then);

  final ChargingLog _self;
  final $Res Function(ChargingLog) _then;

/// Create a copy of ChargingLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? date = null,Object? startPercent = null,Object? endPercent = null,Object? chargeType = null,Object? cost = null,Object? transactionId = freezed,Object? note = null,Object? createdAt = freezed,}) {
  return _then(ChargingLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,startPercent: null == startPercent ? _self.startPercent : startPercent // ignore: cast_nullable_to_non_nullable
as int,endPercent: null == endPercent ? _self.endPercent : endPercent // ignore: cast_nullable_to_non_nullable
as int,chargeType: null == chargeType ? _self.chargeType : chargeType // ignore: cast_nullable_to_non_nullable
as ChargeType,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChargingLog].
extension ChargingLogPatterns on ChargingLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChargingLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChargingLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChargingLog value)  $default,){
final _that = this;
switch (_that) {
case _ChargingLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChargingLog value)?  $default,){
final _that = this;
switch (_that) {
case _ChargingLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId, @DateOnlyConverter()  DateTime date,  int startPercent,  int endPercent,  ChargeType chargeType, @SafeDoubleConverter()  double cost,  String? transactionId,  String note,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChargingLog() when $default != null:
return $default(_that.id,_that.userId,_that.date,_that.startPercent,_that.endPercent,_that.chargeType,_that.cost,_that.transactionId,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId, @DateOnlyConverter()  DateTime date,  int startPercent,  int endPercent,  ChargeType chargeType, @SafeDoubleConverter()  double cost,  String? transactionId,  String note,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _ChargingLog():
return $default(_that.id,_that.userId,_that.date,_that.startPercent,_that.endPercent,_that.chargeType,_that.cost,_that.transactionId,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId, @DateOnlyConverter()  DateTime date,  int startPercent,  int endPercent,  ChargeType chargeType, @SafeDoubleConverter()  double cost,  String? transactionId,  String note,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ChargingLog() when $default != null:
return $default(_that.id,_that.userId,_that.date,_that.startPercent,_that.endPercent,_that.chargeType,_that.cost,_that.transactionId,_that.note,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChargingLog extends ChargingLog {
  const _ChargingLog({required this.id, required this.userId, @DateOnlyConverter() required this.date, required this.startPercent, required this.endPercent, this.chargeType = ChargeType.dc, @SafeDoubleConverter() this.cost = 0.0, this.transactionId, this.note = '', this.createdAt}): super._();
  factory _ChargingLog.fromJson(Map<String, dynamic> json) => _$ChargingLogFromJson(json);

@override final  String id;
@override final  String userId;
@override@DateOnlyConverter() final  DateTime date;
@override final  int startPercent;
@override final  int endPercent;
@override@JsonKey() final  ChargeType chargeType;
@override@JsonKey()@SafeDoubleConverter() final  double cost;
@override final  String? transactionId;
@override@JsonKey() final  String note;
@override final  DateTime? createdAt;

/// Create a copy of ChargingLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChargingLogCopyWith<_ChargingLog> get copyWith => __$ChargingLogCopyWithImpl<_ChargingLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChargingLogToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChargingLog&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.date, date) || other.date == date)&&(identical(other.startPercent, startPercent) || other.startPercent == startPercent)&&(identical(other.endPercent, endPercent) || other.endPercent == endPercent)&&(identical(other.chargeType, chargeType) || other.chargeType == chargeType)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,date,startPercent,endPercent,chargeType,cost,transactionId,note,createdAt);
}

@override
String toString() {
    return 'ChargingLog(id: $id, userId: $userId, date: $date, startPercent: $startPercent, endPercent: $endPercent, chargeType: $chargeType, cost: $cost, transactionId: $transactionId, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ChargingLogCopyWith<$Res> implements $ChargingLogCopyWith<$Res> {
  factory _$ChargingLogCopyWith(_ChargingLog value, $Res Function(_ChargingLog) _then) = __$ChargingLogCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId,@DateOnlyConverter() DateTime date, int startPercent, int endPercent, ChargeType chargeType,@SafeDoubleConverter() double cost, String? transactionId, String note, DateTime? createdAt
});




}
/// @nodoc
class __$ChargingLogCopyWithImpl<$Res>
    implements _$ChargingLogCopyWith<$Res> {
  __$ChargingLogCopyWithImpl(this._self, this._then);

  final _ChargingLog _self;
  final $Res Function(_ChargingLog) _then;

/// Create a copy of ChargingLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? date = null,Object? startPercent = null,Object? endPercent = null,Object? chargeType = null,Object? cost = null,Object? transactionId = freezed,Object? note = null,Object? createdAt = freezed,}) {
  return _then(_ChargingLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,startPercent: null == startPercent ? _self.startPercent : startPercent // ignore: cast_nullable_to_non_nullable
as int,endPercent: null == endPercent ? _self.endPercent : endPercent // ignore: cast_nullable_to_non_nullable
as int,chargeType: null == chargeType ? _self.chargeType : chargeType // ignore: cast_nullable_to_non_nullable
as ChargeType,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
