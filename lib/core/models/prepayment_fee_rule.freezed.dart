// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prepayment_fee_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrepaymentFeeRule {

 int get fromMonth; int get toMonth;@SafeDoubleConverter() double get feePercent;
/// Create a copy of PrepaymentFeeRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrepaymentFeeRuleCopyWith<PrepaymentFeeRule> get copyWith => _$PrepaymentFeeRuleCopyWithImpl<PrepaymentFeeRule>(this as PrepaymentFeeRule, _$identity);

  /// Serializes this PrepaymentFeeRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PrepaymentFeeRule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrepaymentFeeRule&&(identical(other.fromMonth, _this.fromMonth) || other.fromMonth == _this.fromMonth)&&(identical(other.toMonth, _this.toMonth) || other.toMonth == _this.toMonth)&&(identical(other.feePercent, _this.feePercent) || other.feePercent == _this.feePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PrepaymentFeeRule;
  return Object.hash(runtimeType,_this.fromMonth,_this.toMonth,_this.feePercent);
}

@override
String toString() {
  final _this = this as PrepaymentFeeRule;
  return 'PrepaymentFeeRule(fromMonth: ${_this.fromMonth}, toMonth: ${_this.toMonth}, feePercent: ${_this.feePercent})';
}


}

/// @nodoc
abstract mixin class $PrepaymentFeeRuleCopyWith<$Res>  {
  factory $PrepaymentFeeRuleCopyWith(PrepaymentFeeRule value, $Res Function(PrepaymentFeeRule) _then) = _$PrepaymentFeeRuleCopyWithImpl;
@useResult
$Res call({
 int fromMonth, int toMonth,@SafeDoubleConverter() double feePercent
});




}
/// @nodoc
class _$PrepaymentFeeRuleCopyWithImpl<$Res>
    implements $PrepaymentFeeRuleCopyWith<$Res> {
  _$PrepaymentFeeRuleCopyWithImpl(this._self, this._then);

  final PrepaymentFeeRule _self;
  final $Res Function(PrepaymentFeeRule) _then;

/// Create a copy of PrepaymentFeeRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fromMonth = null,Object? toMonth = null,Object? feePercent = null,}) {
  return _then(PrepaymentFeeRule(
fromMonth: null == fromMonth ? _self.fromMonth : fromMonth // ignore: cast_nullable_to_non_nullable
as int,toMonth: null == toMonth ? _self.toMonth : toMonth // ignore: cast_nullable_to_non_nullable
as int,feePercent: null == feePercent ? _self.feePercent : feePercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PrepaymentFeeRule].
extension PrepaymentFeeRulePatterns on PrepaymentFeeRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrepaymentFeeRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrepaymentFeeRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrepaymentFeeRule value)  $default,){
final _that = this;
switch (_that) {
case _PrepaymentFeeRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrepaymentFeeRule value)?  $default,){
final _that = this;
switch (_that) {
case _PrepaymentFeeRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int fromMonth,  int toMonth, @SafeDoubleConverter()  double feePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrepaymentFeeRule() when $default != null:
return $default(_that.fromMonth,_that.toMonth,_that.feePercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int fromMonth,  int toMonth, @SafeDoubleConverter()  double feePercent)  $default,) {final _that = this;
switch (_that) {
case _PrepaymentFeeRule():
return $default(_that.fromMonth,_that.toMonth,_that.feePercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int fromMonth,  int toMonth, @SafeDoubleConverter()  double feePercent)?  $default,) {final _that = this;
switch (_that) {
case _PrepaymentFeeRule() when $default != null:
return $default(_that.fromMonth,_that.toMonth,_that.feePercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrepaymentFeeRule extends PrepaymentFeeRule {
  const _PrepaymentFeeRule({required this.fromMonth, required this.toMonth, @SafeDoubleConverter() required this.feePercent}): super._();
  factory _PrepaymentFeeRule.fromJson(Map<String, dynamic> json) => _$PrepaymentFeeRuleFromJson(json);

@override final  int fromMonth;
@override final  int toMonth;
@override@SafeDoubleConverter() final  double feePercent;

/// Create a copy of PrepaymentFeeRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrepaymentFeeRuleCopyWith<_PrepaymentFeeRule> get copyWith => __$PrepaymentFeeRuleCopyWithImpl<_PrepaymentFeeRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrepaymentFeeRuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrepaymentFeeRule&&(identical(other.fromMonth, fromMonth) || other.fromMonth == fromMonth)&&(identical(other.toMonth, toMonth) || other.toMonth == toMonth)&&(identical(other.feePercent, feePercent) || other.feePercent == feePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fromMonth,toMonth,feePercent);
}

@override
String toString() {
    return 'PrepaymentFeeRule(fromMonth: $fromMonth, toMonth: $toMonth, feePercent: $feePercent)';
}


}

/// @nodoc
abstract mixin class _$PrepaymentFeeRuleCopyWith<$Res> implements $PrepaymentFeeRuleCopyWith<$Res> {
  factory _$PrepaymentFeeRuleCopyWith(_PrepaymentFeeRule value, $Res Function(_PrepaymentFeeRule) _then) = __$PrepaymentFeeRuleCopyWithImpl;
@override @useResult
$Res call({
 int fromMonth, int toMonth,@SafeDoubleConverter() double feePercent
});




}
/// @nodoc
class __$PrepaymentFeeRuleCopyWithImpl<$Res>
    implements _$PrepaymentFeeRuleCopyWith<$Res> {
  __$PrepaymentFeeRuleCopyWithImpl(this._self, this._then);

  final _PrepaymentFeeRule _self;
  final $Res Function(_PrepaymentFeeRule) _then;

/// Create a copy of PrepaymentFeeRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fromMonth = null,Object? toMonth = null,Object? feePercent = null,}) {
  return _then(_PrepaymentFeeRule(
fromMonth: null == fromMonth ? _self.fromMonth : fromMonth // ignore: cast_nullable_to_non_nullable
as int,toMonth: null == toMonth ? _self.toMonth : toMonth // ignore: cast_nullable_to_non_nullable
as int,feePercent: null == feePercent ? _self.feePercent : feePercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
