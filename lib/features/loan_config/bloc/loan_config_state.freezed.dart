// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loan_config_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoanConfigState {

 bool get isSaving; String? get successMessage; String? get errorMessage;
/// Create a copy of LoanConfigState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoanConfigStateCopyWith<LoanConfigState> get copyWith => _$LoanConfigStateCopyWithImpl<LoanConfigState>(this as LoanConfigState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LoanConfigState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoanConfigState&&(identical(other.isSaving, _this.isSaving) || other.isSaving == _this.isSaving)&&(identical(other.successMessage, _this.successMessage) || other.successMessage == _this.successMessage)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as LoanConfigState;
  return Object.hash(runtimeType,_this.isSaving,_this.successMessage,_this.errorMessage);
}

@override
String toString() {
  final _this = this as LoanConfigState;
  return 'LoanConfigState(isSaving: ${_this.isSaving}, successMessage: ${_this.successMessage}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $LoanConfigStateCopyWith<$Res>  {
  factory $LoanConfigStateCopyWith(LoanConfigState value, $Res Function(LoanConfigState) _then) = _$LoanConfigStateCopyWithImpl;
@useResult
$Res call({
 bool isSaving, String? successMessage, String? errorMessage
});




}
/// @nodoc
class _$LoanConfigStateCopyWithImpl<$Res>
    implements $LoanConfigStateCopyWith<$Res> {
  _$LoanConfigStateCopyWithImpl(this._self, this._then);

  final LoanConfigState _self;
  final $Res Function(LoanConfigState) _then;

/// Create a copy of LoanConfigState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isSaving = null,Object? successMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(LoanConfigState(
isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LoanConfigState].
extension LoanConfigStatePatterns on LoanConfigState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoanConfigState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoanConfigState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoanConfigState value)  $default,){
final _that = this;
switch (_that) {
case _LoanConfigState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoanConfigState value)?  $default,){
final _that = this;
switch (_that) {
case _LoanConfigState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isSaving,  String? successMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoanConfigState() when $default != null:
return $default(_that.isSaving,_that.successMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isSaving,  String? successMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _LoanConfigState():
return $default(_that.isSaving,_that.successMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isSaving,  String? successMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _LoanConfigState() when $default != null:
return $default(_that.isSaving,_that.successMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _LoanConfigState implements LoanConfigState {
  const _LoanConfigState({this.isSaving = false, this.successMessage, this.errorMessage});
  

@override@JsonKey() final  bool isSaving;
@override final  String? successMessage;
@override final  String? errorMessage;

/// Create a copy of LoanConfigState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoanConfigStateCopyWith<_LoanConfigState> get copyWith => __$LoanConfigStateCopyWithImpl<_LoanConfigState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoanConfigState&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isSaving,successMessage,errorMessage);
}

@override
String toString() {
    return 'LoanConfigState(isSaving: $isSaving, successMessage: $successMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$LoanConfigStateCopyWith<$Res> implements $LoanConfigStateCopyWith<$Res> {
  factory _$LoanConfigStateCopyWith(_LoanConfigState value, $Res Function(_LoanConfigState) _then) = __$LoanConfigStateCopyWithImpl;
@override @useResult
$Res call({
 bool isSaving, String? successMessage, String? errorMessage
});




}
/// @nodoc
class __$LoanConfigStateCopyWithImpl<$Res>
    implements _$LoanConfigStateCopyWith<$Res> {
  __$LoanConfigStateCopyWithImpl(this._self, this._then);

  final _LoanConfigState _self;
  final $Res Function(_LoanConfigState) _then;

/// Create a copy of LoanConfigState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isSaving = null,Object? successMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_LoanConfigState(
isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
