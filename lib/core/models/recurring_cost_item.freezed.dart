// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recurring_cost_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecurringCostItem {

 String get id; String get name;@SafeDoubleConverter() double get amount; CostFrequency get frequency; int get startMonth;
/// Create a copy of RecurringCostItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecurringCostItemCopyWith<RecurringCostItem> get copyWith => _$RecurringCostItemCopyWithImpl<RecurringCostItem>(this as RecurringCostItem, _$identity);

  /// Serializes this RecurringCostItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecurringCostItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecurringCostItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.frequency, _this.frequency) || other.frequency == _this.frequency)&&(identical(other.startMonth, _this.startMonth) || other.startMonth == _this.startMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecurringCostItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.amount,_this.frequency,_this.startMonth);
}

@override
String toString() {
  final _this = this as RecurringCostItem;
  return 'RecurringCostItem(id: ${_this.id}, name: ${_this.name}, amount: ${_this.amount}, frequency: ${_this.frequency}, startMonth: ${_this.startMonth})';
}


}

/// @nodoc
abstract mixin class $RecurringCostItemCopyWith<$Res>  {
  factory $RecurringCostItemCopyWith(RecurringCostItem value, $Res Function(RecurringCostItem) _then) = _$RecurringCostItemCopyWithImpl;
@useResult
$Res call({
 String id, String name,@SafeDoubleConverter() double amount, CostFrequency frequency, int startMonth
});




}
/// @nodoc
class _$RecurringCostItemCopyWithImpl<$Res>
    implements $RecurringCostItemCopyWith<$Res> {
  _$RecurringCostItemCopyWithImpl(this._self, this._then);

  final RecurringCostItem _self;
  final $Res Function(RecurringCostItem) _then;

/// Create a copy of RecurringCostItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? amount = null,Object? frequency = null,Object? startMonth = null,}) {
  return _then(RecurringCostItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as CostFrequency,startMonth: null == startMonth ? _self.startMonth : startMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RecurringCostItem].
extension RecurringCostItemPatterns on RecurringCostItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecurringCostItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecurringCostItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecurringCostItem value)  $default,){
final _that = this;
switch (_that) {
case _RecurringCostItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecurringCostItem value)?  $default,){
final _that = this;
switch (_that) {
case _RecurringCostItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @SafeDoubleConverter()  double amount,  CostFrequency frequency,  int startMonth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecurringCostItem() when $default != null:
return $default(_that.id,_that.name,_that.amount,_that.frequency,_that.startMonth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @SafeDoubleConverter()  double amount,  CostFrequency frequency,  int startMonth)  $default,) {final _that = this;
switch (_that) {
case _RecurringCostItem():
return $default(_that.id,_that.name,_that.amount,_that.frequency,_that.startMonth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @SafeDoubleConverter()  double amount,  CostFrequency frequency,  int startMonth)?  $default,) {final _that = this;
switch (_that) {
case _RecurringCostItem() when $default != null:
return $default(_that.id,_that.name,_that.amount,_that.frequency,_that.startMonth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecurringCostItem extends RecurringCostItem {
  const _RecurringCostItem({required this.id, required this.name, @SafeDoubleConverter() required this.amount, this.frequency = CostFrequency.yearly, this.startMonth = 1}): super._();
  factory _RecurringCostItem.fromJson(Map<String, dynamic> json) => _$RecurringCostItemFromJson(json);

@override final  String id;
@override final  String name;
@override@SafeDoubleConverter() final  double amount;
@override@JsonKey() final  CostFrequency frequency;
@override@JsonKey() final  int startMonth;

/// Create a copy of RecurringCostItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecurringCostItemCopyWith<_RecurringCostItem> get copyWith => __$RecurringCostItemCopyWithImpl<_RecurringCostItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecurringCostItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecurringCostItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.startMonth, startMonth) || other.startMonth == startMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,amount,frequency,startMonth);
}

@override
String toString() {
    return 'RecurringCostItem(id: $id, name: $name, amount: $amount, frequency: $frequency, startMonth: $startMonth)';
}


}

/// @nodoc
abstract mixin class _$RecurringCostItemCopyWith<$Res> implements $RecurringCostItemCopyWith<$Res> {
  factory _$RecurringCostItemCopyWith(_RecurringCostItem value, $Res Function(_RecurringCostItem) _then) = __$RecurringCostItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@SafeDoubleConverter() double amount, CostFrequency frequency, int startMonth
});




}
/// @nodoc
class __$RecurringCostItemCopyWithImpl<$Res>
    implements _$RecurringCostItemCopyWith<$Res> {
  __$RecurringCostItemCopyWithImpl(this._self, this._then);

  final _RecurringCostItem _self;
  final $Res Function(_RecurringCostItem) _then;

/// Create a copy of RecurringCostItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? amount = null,Object? frequency = null,Object? startMonth = null,}) {
  return _then(_RecurringCostItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as CostFrequency,startMonth: null == startMonth ? _self.startMonth : startMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
