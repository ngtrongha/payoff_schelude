// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'savings_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavingsLog {

 String get id; String get userId;@DateOnlyConverter() DateTime get date; SavingsLogType get type;@SafeDoubleConverter() double get amount; String get note;
/// Create a copy of SavingsLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavingsLogCopyWith<SavingsLog> get copyWith => _$SavingsLogCopyWithImpl<SavingsLog>(this as SavingsLog, _$identity);

  /// Serializes this SavingsLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SavingsLog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavingsLog&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SavingsLog;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.date,_this.type,_this.amount,_this.note);
}

@override
String toString() {
  final _this = this as SavingsLog;
  return 'SavingsLog(id: ${_this.id}, userId: ${_this.userId}, date: ${_this.date}, type: ${_this.type}, amount: ${_this.amount}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $SavingsLogCopyWith<$Res>  {
  factory $SavingsLogCopyWith(SavingsLog value, $Res Function(SavingsLog) _then) = _$SavingsLogCopyWithImpl;
@useResult
$Res call({
 String id, String userId,@DateOnlyConverter() DateTime date, SavingsLogType type,@SafeDoubleConverter() double amount, String note
});




}
/// @nodoc
class _$SavingsLogCopyWithImpl<$Res>
    implements $SavingsLogCopyWith<$Res> {
  _$SavingsLogCopyWithImpl(this._self, this._then);

  final SavingsLog _self;
  final $Res Function(SavingsLog) _then;

/// Create a copy of SavingsLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? date = null,Object? type = null,Object? amount = null,Object? note = null,}) {
  return _then(SavingsLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SavingsLogType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SavingsLog].
extension SavingsLogPatterns on SavingsLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavingsLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavingsLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavingsLog value)  $default,){
final _that = this;
switch (_that) {
case _SavingsLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavingsLog value)?  $default,){
final _that = this;
switch (_that) {
case _SavingsLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId, @DateOnlyConverter()  DateTime date,  SavingsLogType type, @SafeDoubleConverter()  double amount,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavingsLog() when $default != null:
return $default(_that.id,_that.userId,_that.date,_that.type,_that.amount,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId, @DateOnlyConverter()  DateTime date,  SavingsLogType type, @SafeDoubleConverter()  double amount,  String note)  $default,) {final _that = this;
switch (_that) {
case _SavingsLog():
return $default(_that.id,_that.userId,_that.date,_that.type,_that.amount,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId, @DateOnlyConverter()  DateTime date,  SavingsLogType type, @SafeDoubleConverter()  double amount,  String note)?  $default,) {final _that = this;
switch (_that) {
case _SavingsLog() when $default != null:
return $default(_that.id,_that.userId,_that.date,_that.type,_that.amount,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SavingsLog implements SavingsLog {
  const _SavingsLog({required this.id, required this.userId, @DateOnlyConverter() required this.date, required this.type, @SafeDoubleConverter() required this.amount, this.note = ''});
  factory _SavingsLog.fromJson(Map<String, dynamic> json) => _$SavingsLogFromJson(json);

@override final  String id;
@override final  String userId;
@override@DateOnlyConverter() final  DateTime date;
@override final  SavingsLogType type;
@override@SafeDoubleConverter() final  double amount;
@override@JsonKey() final  String note;

/// Create a copy of SavingsLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavingsLogCopyWith<_SavingsLog> get copyWith => __$SavingsLogCopyWithImpl<_SavingsLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SavingsLogToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavingsLog&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.date, date) || other.date == date)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,date,type,amount,note);
}

@override
String toString() {
    return 'SavingsLog(id: $id, userId: $userId, date: $date, type: $type, amount: $amount, note: $note)';
}


}

/// @nodoc
abstract mixin class _$SavingsLogCopyWith<$Res> implements $SavingsLogCopyWith<$Res> {
  factory _$SavingsLogCopyWith(_SavingsLog value, $Res Function(_SavingsLog) _then) = __$SavingsLogCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId,@DateOnlyConverter() DateTime date, SavingsLogType type,@SafeDoubleConverter() double amount, String note
});




}
/// @nodoc
class __$SavingsLogCopyWithImpl<$Res>
    implements _$SavingsLogCopyWith<$Res> {
  __$SavingsLogCopyWithImpl(this._self, this._then);

  final _SavingsLog _self;
  final $Res Function(_SavingsLog) _then;

/// Create a copy of SavingsLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? date = null,Object? type = null,Object? amount = null,Object? note = null,}) {
  return _then(_SavingsLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SavingsLogType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
