// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_installment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardInstallment {

 String get id; String get userId; String get cardName;@SafeDoubleConverter() double get totalAmount; int get termMonths;@SafeDoubleConverter() double get conversionFee;@DateOnlyConverter() DateTime get startDate;
/// Create a copy of CardInstallment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardInstallmentCopyWith<CardInstallment> get copyWith => _$CardInstallmentCopyWithImpl<CardInstallment>(this as CardInstallment, _$identity);

  /// Serializes this CardInstallment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CardInstallment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardInstallment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.cardName, _this.cardName) || other.cardName == _this.cardName)&&(identical(other.totalAmount, _this.totalAmount) || other.totalAmount == _this.totalAmount)&&(identical(other.termMonths, _this.termMonths) || other.termMonths == _this.termMonths)&&(identical(other.conversionFee, _this.conversionFee) || other.conversionFee == _this.conversionFee)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CardInstallment;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.cardName,_this.totalAmount,_this.termMonths,_this.conversionFee,_this.startDate);
}

@override
String toString() {
  final _this = this as CardInstallment;
  return 'CardInstallment(id: ${_this.id}, userId: ${_this.userId}, cardName: ${_this.cardName}, totalAmount: ${_this.totalAmount}, termMonths: ${_this.termMonths}, conversionFee: ${_this.conversionFee}, startDate: ${_this.startDate})';
}


}

/// @nodoc
abstract mixin class $CardInstallmentCopyWith<$Res>  {
  factory $CardInstallmentCopyWith(CardInstallment value, $Res Function(CardInstallment) _then) = _$CardInstallmentCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String cardName,@SafeDoubleConverter() double totalAmount, int termMonths,@SafeDoubleConverter() double conversionFee,@DateOnlyConverter() DateTime startDate
});




}
/// @nodoc
class _$CardInstallmentCopyWithImpl<$Res>
    implements $CardInstallmentCopyWith<$Res> {
  _$CardInstallmentCopyWithImpl(this._self, this._then);

  final CardInstallment _self;
  final $Res Function(CardInstallment) _then;

/// Create a copy of CardInstallment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? cardName = null,Object? totalAmount = null,Object? termMonths = null,Object? conversionFee = null,Object? startDate = null,}) {
  return _then(CardInstallment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardName: null == cardName ? _self.cardName : cardName // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,termMonths: null == termMonths ? _self.termMonths : termMonths // ignore: cast_nullable_to_non_nullable
as int,conversionFee: null == conversionFee ? _self.conversionFee : conversionFee // ignore: cast_nullable_to_non_nullable
as double,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CardInstallment].
extension CardInstallmentPatterns on CardInstallment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardInstallment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardInstallment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardInstallment value)  $default,){
final _that = this;
switch (_that) {
case _CardInstallment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardInstallment value)?  $default,){
final _that = this;
switch (_that) {
case _CardInstallment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String cardName, @SafeDoubleConverter()  double totalAmount,  int termMonths, @SafeDoubleConverter()  double conversionFee, @DateOnlyConverter()  DateTime startDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardInstallment() when $default != null:
return $default(_that.id,_that.userId,_that.cardName,_that.totalAmount,_that.termMonths,_that.conversionFee,_that.startDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String cardName, @SafeDoubleConverter()  double totalAmount,  int termMonths, @SafeDoubleConverter()  double conversionFee, @DateOnlyConverter()  DateTime startDate)  $default,) {final _that = this;
switch (_that) {
case _CardInstallment():
return $default(_that.id,_that.userId,_that.cardName,_that.totalAmount,_that.termMonths,_that.conversionFee,_that.startDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String cardName, @SafeDoubleConverter()  double totalAmount,  int termMonths, @SafeDoubleConverter()  double conversionFee, @DateOnlyConverter()  DateTime startDate)?  $default,) {final _that = this;
switch (_that) {
case _CardInstallment() when $default != null:
return $default(_that.id,_that.userId,_that.cardName,_that.totalAmount,_that.termMonths,_that.conversionFee,_that.startDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardInstallment extends CardInstallment {
  const _CardInstallment({required this.id, required this.userId, required this.cardName, @SafeDoubleConverter() required this.totalAmount, required this.termMonths, @SafeDoubleConverter() this.conversionFee = 6.99, @DateOnlyConverter() required this.startDate}): super._();
  factory _CardInstallment.fromJson(Map<String, dynamic> json) => _$CardInstallmentFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String cardName;
@override@SafeDoubleConverter() final  double totalAmount;
@override final  int termMonths;
@override@JsonKey()@SafeDoubleConverter() final  double conversionFee;
@override@DateOnlyConverter() final  DateTime startDate;

/// Create a copy of CardInstallment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardInstallmentCopyWith<_CardInstallment> get copyWith => __$CardInstallmentCopyWithImpl<_CardInstallment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardInstallmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardInstallment&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.cardName, cardName) || other.cardName == cardName)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.termMonths, termMonths) || other.termMonths == termMonths)&&(identical(other.conversionFee, conversionFee) || other.conversionFee == conversionFee)&&(identical(other.startDate, startDate) || other.startDate == startDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,cardName,totalAmount,termMonths,conversionFee,startDate);
}

@override
String toString() {
    return 'CardInstallment(id: $id, userId: $userId, cardName: $cardName, totalAmount: $totalAmount, termMonths: $termMonths, conversionFee: $conversionFee, startDate: $startDate)';
}


}

/// @nodoc
abstract mixin class _$CardInstallmentCopyWith<$Res> implements $CardInstallmentCopyWith<$Res> {
  factory _$CardInstallmentCopyWith(_CardInstallment value, $Res Function(_CardInstallment) _then) = __$CardInstallmentCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String cardName,@SafeDoubleConverter() double totalAmount, int termMonths,@SafeDoubleConverter() double conversionFee,@DateOnlyConverter() DateTime startDate
});




}
/// @nodoc
class __$CardInstallmentCopyWithImpl<$Res>
    implements _$CardInstallmentCopyWith<$Res> {
  __$CardInstallmentCopyWithImpl(this._self, this._then);

  final _CardInstallment _self;
  final $Res Function(_CardInstallment) _then;

/// Create a copy of CardInstallment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? cardName = null,Object? totalAmount = null,Object? termMonths = null,Object? conversionFee = null,Object? startDate = null,}) {
  return _then(_CardInstallment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,cardName: null == cardName ? _self.cardName : cardName // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,termMonths: null == termMonths ? _self.termMonths : termMonths // ignore: cast_nullable_to_non_nullable
as int,conversionFee: null == conversionFee ? _self.conversionFee : conversionFee // ignore: cast_nullable_to_non_nullable
as double,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
