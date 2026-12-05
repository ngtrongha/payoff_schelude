// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'simulator_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SimulatorState {

 SimulatorParams get params; PayoffProjection? get liveProjection; PayoffProjection? get simulatedProjection; double get interestSaved;
/// Create a copy of SimulatorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SimulatorStateCopyWith<SimulatorState> get copyWith => _$SimulatorStateCopyWithImpl<SimulatorState>(this as SimulatorState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SimulatorState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SimulatorState&&(identical(other.params, _this.params) || other.params == _this.params)&&(identical(other.liveProjection, _this.liveProjection) || other.liveProjection == _this.liveProjection)&&(identical(other.simulatedProjection, _this.simulatedProjection) || other.simulatedProjection == _this.simulatedProjection)&&(identical(other.interestSaved, _this.interestSaved) || other.interestSaved == _this.interestSaved));
}


@override
int get hashCode {
  final _this = this as SimulatorState;
  return Object.hash(runtimeType,_this.params,_this.liveProjection,_this.simulatedProjection,_this.interestSaved);
}

@override
String toString() {
  final _this = this as SimulatorState;
  return 'SimulatorState(params: ${_this.params}, liveProjection: ${_this.liveProjection}, simulatedProjection: ${_this.simulatedProjection}, interestSaved: ${_this.interestSaved})';
}


}

/// @nodoc
abstract mixin class $SimulatorStateCopyWith<$Res>  {
  factory $SimulatorStateCopyWith(SimulatorState value, $Res Function(SimulatorState) _then) = _$SimulatorStateCopyWithImpl;
@useResult
$Res call({
 SimulatorParams params, PayoffProjection? liveProjection, PayoffProjection? simulatedProjection, double interestSaved
});


$SimulatorParamsCopyWith<$Res> get params;$PayoffProjectionCopyWith<$Res>? get liveProjection;$PayoffProjectionCopyWith<$Res>? get simulatedProjection;

}
/// @nodoc
class _$SimulatorStateCopyWithImpl<$Res>
    implements $SimulatorStateCopyWith<$Res> {
  _$SimulatorStateCopyWithImpl(this._self, this._then);

  final SimulatorState _self;
  final $Res Function(SimulatorState) _then;

/// Create a copy of SimulatorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? params = null,Object? liveProjection = freezed,Object? simulatedProjection = freezed,Object? interestSaved = null,}) {
  return _then(SimulatorState(
params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as SimulatorParams,liveProjection: freezed == liveProjection ? _self.liveProjection : liveProjection // ignore: cast_nullable_to_non_nullable
as PayoffProjection?,simulatedProjection: freezed == simulatedProjection ? _self.simulatedProjection : simulatedProjection // ignore: cast_nullable_to_non_nullable
as PayoffProjection?,interestSaved: null == interestSaved ? _self.interestSaved : interestSaved // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of SimulatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SimulatorParamsCopyWith<$Res> get params {
  
  return $SimulatorParamsCopyWith<$Res>(_self.params, (value) {
    return _then(_self.copyWith(params: value));
  });
}/// Create a copy of SimulatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffProjectionCopyWith<$Res>? get liveProjection {
    if (_self.liveProjection == null) {
    return null;
  }

  return $PayoffProjectionCopyWith<$Res>(_self.liveProjection!, (value) {
    return _then(_self.copyWith(liveProjection: value));
  });
}/// Create a copy of SimulatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffProjectionCopyWith<$Res>? get simulatedProjection {
    if (_self.simulatedProjection == null) {
    return null;
  }

  return $PayoffProjectionCopyWith<$Res>(_self.simulatedProjection!, (value) {
    return _then(_self.copyWith(simulatedProjection: value));
  });
}
}


/// Adds pattern-matching-related methods to [SimulatorState].
extension SimulatorStatePatterns on SimulatorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SimulatorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SimulatorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SimulatorState value)  $default,){
final _that = this;
switch (_that) {
case _SimulatorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SimulatorState value)?  $default,){
final _that = this;
switch (_that) {
case _SimulatorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SimulatorParams params,  PayoffProjection? liveProjection,  PayoffProjection? simulatedProjection,  double interestSaved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SimulatorState() when $default != null:
return $default(_that.params,_that.liveProjection,_that.simulatedProjection,_that.interestSaved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SimulatorParams params,  PayoffProjection? liveProjection,  PayoffProjection? simulatedProjection,  double interestSaved)  $default,) {final _that = this;
switch (_that) {
case _SimulatorState():
return $default(_that.params,_that.liveProjection,_that.simulatedProjection,_that.interestSaved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SimulatorParams params,  PayoffProjection? liveProjection,  PayoffProjection? simulatedProjection,  double interestSaved)?  $default,) {final _that = this;
switch (_that) {
case _SimulatorState() when $default != null:
return $default(_that.params,_that.liveProjection,_that.simulatedProjection,_that.interestSaved);case _:
  return null;

}
}

}

/// @nodoc


class _SimulatorState extends SimulatorState {
  const _SimulatorState({this.params = SimulatorParams.none, this.liveProjection, this.simulatedProjection, this.interestSaved = 0.0}): super._();
  

@override@JsonKey() final  SimulatorParams params;
@override final  PayoffProjection? liveProjection;
@override final  PayoffProjection? simulatedProjection;
@override@JsonKey() final  double interestSaved;

/// Create a copy of SimulatorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SimulatorStateCopyWith<_SimulatorState> get copyWith => __$SimulatorStateCopyWithImpl<_SimulatorState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SimulatorState&&(identical(other.params, params) || other.params == params)&&(identical(other.liveProjection, liveProjection) || other.liveProjection == liveProjection)&&(identical(other.simulatedProjection, simulatedProjection) || other.simulatedProjection == simulatedProjection)&&(identical(other.interestSaved, interestSaved) || other.interestSaved == interestSaved));
}


@override
int get hashCode {
    return Object.hash(runtimeType,params,liveProjection,simulatedProjection,interestSaved);
}

@override
String toString() {
    return 'SimulatorState(params: $params, liveProjection: $liveProjection, simulatedProjection: $simulatedProjection, interestSaved: $interestSaved)';
}


}

/// @nodoc
abstract mixin class _$SimulatorStateCopyWith<$Res> implements $SimulatorStateCopyWith<$Res> {
  factory _$SimulatorStateCopyWith(_SimulatorState value, $Res Function(_SimulatorState) _then) = __$SimulatorStateCopyWithImpl;
@override @useResult
$Res call({
 SimulatorParams params, PayoffProjection? liveProjection, PayoffProjection? simulatedProjection, double interestSaved
});


@override $SimulatorParamsCopyWith<$Res> get params;@override $PayoffProjectionCopyWith<$Res>? get liveProjection;@override $PayoffProjectionCopyWith<$Res>? get simulatedProjection;

}
/// @nodoc
class __$SimulatorStateCopyWithImpl<$Res>
    implements _$SimulatorStateCopyWith<$Res> {
  __$SimulatorStateCopyWithImpl(this._self, this._then);

  final _SimulatorState _self;
  final $Res Function(_SimulatorState) _then;

/// Create a copy of SimulatorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? params = null,Object? liveProjection = freezed,Object? simulatedProjection = freezed,Object? interestSaved = null,}) {
  return _then(_SimulatorState(
params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as SimulatorParams,liveProjection: freezed == liveProjection ? _self.liveProjection : liveProjection // ignore: cast_nullable_to_non_nullable
as PayoffProjection?,simulatedProjection: freezed == simulatedProjection ? _self.simulatedProjection : simulatedProjection // ignore: cast_nullable_to_non_nullable
as PayoffProjection?,interestSaved: null == interestSaved ? _self.interestSaved : interestSaved // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of SimulatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SimulatorParamsCopyWith<$Res> get params {
  
  return $SimulatorParamsCopyWith<$Res>(_self.params, (value) {
    return _then(_self.copyWith(params: value));
  });
}/// Create a copy of SimulatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffProjectionCopyWith<$Res>? get liveProjection {
    if (_self.liveProjection == null) {
    return null;
  }

  return $PayoffProjectionCopyWith<$Res>(_self.liveProjection!, (value) {
    return _then(_self.copyWith(liveProjection: value));
  });
}/// Create a copy of SimulatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffProjectionCopyWith<$Res>? get simulatedProjection {
    if (_self.simulatedProjection == null) {
    return null;
  }

  return $PayoffProjectionCopyWith<$Res>(_self.simulatedProjection!, (value) {
    return _then(_self.copyWith(simulatedProjection: value));
  });
}
}

// dart format on
