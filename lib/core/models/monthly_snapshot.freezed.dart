// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monthly_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MonthlySnapshot {

 String get id; String get userId; String get monthKey;@SafeDoubleConverter() double get actualCashIn;@SafeDoubleConverter() double get actualObligation;@SafeDoubleConverter() double get monthlySurplus;@SafeDoubleConverter() double get actualSavingsBalance;@SafeDoubleConverter() double get remainingDebt;
/// Create a copy of MonthlySnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlySnapshotCopyWith<MonthlySnapshot> get copyWith => _$MonthlySnapshotCopyWithImpl<MonthlySnapshot>(this as MonthlySnapshot, _$identity);

  /// Serializes this MonthlySnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MonthlySnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlySnapshot&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.monthKey, _this.monthKey) || other.monthKey == _this.monthKey)&&(identical(other.actualCashIn, _this.actualCashIn) || other.actualCashIn == _this.actualCashIn)&&(identical(other.actualObligation, _this.actualObligation) || other.actualObligation == _this.actualObligation)&&(identical(other.monthlySurplus, _this.monthlySurplus) || other.monthlySurplus == _this.monthlySurplus)&&(identical(other.actualSavingsBalance, _this.actualSavingsBalance) || other.actualSavingsBalance == _this.actualSavingsBalance)&&(identical(other.remainingDebt, _this.remainingDebt) || other.remainingDebt == _this.remainingDebt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MonthlySnapshot;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.monthKey,_this.actualCashIn,_this.actualObligation,_this.monthlySurplus,_this.actualSavingsBalance,_this.remainingDebt);
}

@override
String toString() {
  final _this = this as MonthlySnapshot;
  return 'MonthlySnapshot(id: ${_this.id}, userId: ${_this.userId}, monthKey: ${_this.monthKey}, actualCashIn: ${_this.actualCashIn}, actualObligation: ${_this.actualObligation}, monthlySurplus: ${_this.monthlySurplus}, actualSavingsBalance: ${_this.actualSavingsBalance}, remainingDebt: ${_this.remainingDebt})';
}


}

/// @nodoc
abstract mixin class $MonthlySnapshotCopyWith<$Res>  {
  factory $MonthlySnapshotCopyWith(MonthlySnapshot value, $Res Function(MonthlySnapshot) _then) = _$MonthlySnapshotCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String monthKey,@SafeDoubleConverter() double actualCashIn,@SafeDoubleConverter() double actualObligation,@SafeDoubleConverter() double monthlySurplus,@SafeDoubleConverter() double actualSavingsBalance,@SafeDoubleConverter() double remainingDebt
});




}
/// @nodoc
class _$MonthlySnapshotCopyWithImpl<$Res>
    implements $MonthlySnapshotCopyWith<$Res> {
  _$MonthlySnapshotCopyWithImpl(this._self, this._then);

  final MonthlySnapshot _self;
  final $Res Function(MonthlySnapshot) _then;

/// Create a copy of MonthlySnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? monthKey = null,Object? actualCashIn = null,Object? actualObligation = null,Object? monthlySurplus = null,Object? actualSavingsBalance = null,Object? remainingDebt = null,}) {
  return _then(MonthlySnapshot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,monthKey: null == monthKey ? _self.monthKey : monthKey // ignore: cast_nullable_to_non_nullable
as String,actualCashIn: null == actualCashIn ? _self.actualCashIn : actualCashIn // ignore: cast_nullable_to_non_nullable
as double,actualObligation: null == actualObligation ? _self.actualObligation : actualObligation // ignore: cast_nullable_to_non_nullable
as double,monthlySurplus: null == monthlySurplus ? _self.monthlySurplus : monthlySurplus // ignore: cast_nullable_to_non_nullable
as double,actualSavingsBalance: null == actualSavingsBalance ? _self.actualSavingsBalance : actualSavingsBalance // ignore: cast_nullable_to_non_nullable
as double,remainingDebt: null == remainingDebt ? _self.remainingDebt : remainingDebt // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthlySnapshot].
extension MonthlySnapshotPatterns on MonthlySnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlySnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlySnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlySnapshot value)  $default,){
final _that = this;
switch (_that) {
case _MonthlySnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlySnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlySnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String monthKey, @SafeDoubleConverter()  double actualCashIn, @SafeDoubleConverter()  double actualObligation, @SafeDoubleConverter()  double monthlySurplus, @SafeDoubleConverter()  double actualSavingsBalance, @SafeDoubleConverter()  double remainingDebt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlySnapshot() when $default != null:
return $default(_that.id,_that.userId,_that.monthKey,_that.actualCashIn,_that.actualObligation,_that.monthlySurplus,_that.actualSavingsBalance,_that.remainingDebt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String monthKey, @SafeDoubleConverter()  double actualCashIn, @SafeDoubleConverter()  double actualObligation, @SafeDoubleConverter()  double monthlySurplus, @SafeDoubleConverter()  double actualSavingsBalance, @SafeDoubleConverter()  double remainingDebt)  $default,) {final _that = this;
switch (_that) {
case _MonthlySnapshot():
return $default(_that.id,_that.userId,_that.monthKey,_that.actualCashIn,_that.actualObligation,_that.monthlySurplus,_that.actualSavingsBalance,_that.remainingDebt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String monthKey, @SafeDoubleConverter()  double actualCashIn, @SafeDoubleConverter()  double actualObligation, @SafeDoubleConverter()  double monthlySurplus, @SafeDoubleConverter()  double actualSavingsBalance, @SafeDoubleConverter()  double remainingDebt)?  $default,) {final _that = this;
switch (_that) {
case _MonthlySnapshot() when $default != null:
return $default(_that.id,_that.userId,_that.monthKey,_that.actualCashIn,_that.actualObligation,_that.monthlySurplus,_that.actualSavingsBalance,_that.remainingDebt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MonthlySnapshot implements MonthlySnapshot {
  const _MonthlySnapshot({required this.id, required this.userId, required this.monthKey, @SafeDoubleConverter() required this.actualCashIn, @SafeDoubleConverter() required this.actualObligation, @SafeDoubleConverter() required this.monthlySurplus, @SafeDoubleConverter() required this.actualSavingsBalance, @SafeDoubleConverter() required this.remainingDebt});
  factory _MonthlySnapshot.fromJson(Map<String, dynamic> json) => _$MonthlySnapshotFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String monthKey;
@override@SafeDoubleConverter() final  double actualCashIn;
@override@SafeDoubleConverter() final  double actualObligation;
@override@SafeDoubleConverter() final  double monthlySurplus;
@override@SafeDoubleConverter() final  double actualSavingsBalance;
@override@SafeDoubleConverter() final  double remainingDebt;

/// Create a copy of MonthlySnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlySnapshotCopyWith<_MonthlySnapshot> get copyWith => __$MonthlySnapshotCopyWithImpl<_MonthlySnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthlySnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlySnapshot&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.monthKey, monthKey) || other.monthKey == monthKey)&&(identical(other.actualCashIn, actualCashIn) || other.actualCashIn == actualCashIn)&&(identical(other.actualObligation, actualObligation) || other.actualObligation == actualObligation)&&(identical(other.monthlySurplus, monthlySurplus) || other.monthlySurplus == monthlySurplus)&&(identical(other.actualSavingsBalance, actualSavingsBalance) || other.actualSavingsBalance == actualSavingsBalance)&&(identical(other.remainingDebt, remainingDebt) || other.remainingDebt == remainingDebt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,monthKey,actualCashIn,actualObligation,monthlySurplus,actualSavingsBalance,remainingDebt);
}

@override
String toString() {
    return 'MonthlySnapshot(id: $id, userId: $userId, monthKey: $monthKey, actualCashIn: $actualCashIn, actualObligation: $actualObligation, monthlySurplus: $monthlySurplus, actualSavingsBalance: $actualSavingsBalance, remainingDebt: $remainingDebt)';
}


}

/// @nodoc
abstract mixin class _$MonthlySnapshotCopyWith<$Res> implements $MonthlySnapshotCopyWith<$Res> {
  factory _$MonthlySnapshotCopyWith(_MonthlySnapshot value, $Res Function(_MonthlySnapshot) _then) = __$MonthlySnapshotCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String monthKey,@SafeDoubleConverter() double actualCashIn,@SafeDoubleConverter() double actualObligation,@SafeDoubleConverter() double monthlySurplus,@SafeDoubleConverter() double actualSavingsBalance,@SafeDoubleConverter() double remainingDebt
});




}
/// @nodoc
class __$MonthlySnapshotCopyWithImpl<$Res>
    implements _$MonthlySnapshotCopyWith<$Res> {
  __$MonthlySnapshotCopyWithImpl(this._self, this._then);

  final _MonthlySnapshot _self;
  final $Res Function(_MonthlySnapshot) _then;

/// Create a copy of MonthlySnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? monthKey = null,Object? actualCashIn = null,Object? actualObligation = null,Object? monthlySurplus = null,Object? actualSavingsBalance = null,Object? remainingDebt = null,}) {
  return _then(_MonthlySnapshot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,monthKey: null == monthKey ? _self.monthKey : monthKey // ignore: cast_nullable_to_non_nullable
as String,actualCashIn: null == actualCashIn ? _self.actualCashIn : actualCashIn // ignore: cast_nullable_to_non_nullable
as double,actualObligation: null == actualObligation ? _self.actualObligation : actualObligation // ignore: cast_nullable_to_non_nullable
as double,monthlySurplus: null == monthlySurplus ? _self.monthlySurplus : monthlySurplus // ignore: cast_nullable_to_non_nullable
as double,actualSavingsBalance: null == actualSavingsBalance ? _self.actualSavingsBalance : actualSavingsBalance // ignore: cast_nullable_to_non_nullable
as double,remainingDebt: null == remainingDebt ? _self.remainingDebt : remainingDebt // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
