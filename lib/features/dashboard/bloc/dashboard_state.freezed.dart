// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardState {

 bool get isLoading; PayoffDataBundle? get bundle; PayoffProjection? get projection; String? get errorMessage; bool get isCloudSynced; String get syncStatusLabel;
/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardStateCopyWith<DashboardState> get copyWith => _$DashboardStateCopyWithImpl<DashboardState>(this as DashboardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DashboardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardState&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.bundle, _this.bundle) || other.bundle == _this.bundle)&&(identical(other.projection, _this.projection) || other.projection == _this.projection)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.isCloudSynced, _this.isCloudSynced) || other.isCloudSynced == _this.isCloudSynced)&&(identical(other.syncStatusLabel, _this.syncStatusLabel) || other.syncStatusLabel == _this.syncStatusLabel));
}


@override
int get hashCode {
  final _this = this as DashboardState;
  return Object.hash(runtimeType,_this.isLoading,_this.bundle,_this.projection,_this.errorMessage,_this.isCloudSynced,_this.syncStatusLabel);
}

@override
String toString() {
  final _this = this as DashboardState;
  return 'DashboardState(isLoading: ${_this.isLoading}, bundle: ${_this.bundle}, projection: ${_this.projection}, errorMessage: ${_this.errorMessage}, isCloudSynced: ${_this.isCloudSynced}, syncStatusLabel: ${_this.syncStatusLabel})';
}


}

/// @nodoc
abstract mixin class $DashboardStateCopyWith<$Res>  {
  factory $DashboardStateCopyWith(DashboardState value, $Res Function(DashboardState) _then) = _$DashboardStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, PayoffDataBundle? bundle, PayoffProjection? projection, String? errorMessage, bool isCloudSynced, String syncStatusLabel
});


$PayoffDataBundleCopyWith<$Res>? get bundle;$PayoffProjectionCopyWith<$Res>? get projection;

}
/// @nodoc
class _$DashboardStateCopyWithImpl<$Res>
    implements $DashboardStateCopyWith<$Res> {
  _$DashboardStateCopyWithImpl(this._self, this._then);

  final DashboardState _self;
  final $Res Function(DashboardState) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? bundle = freezed,Object? projection = freezed,Object? errorMessage = freezed,Object? isCloudSynced = null,Object? syncStatusLabel = null,}) {
  return _then(DashboardState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,bundle: freezed == bundle ? _self.bundle : bundle // ignore: cast_nullable_to_non_nullable
as PayoffDataBundle?,projection: freezed == projection ? _self.projection : projection // ignore: cast_nullable_to_non_nullable
as PayoffProjection?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isCloudSynced: null == isCloudSynced ? _self.isCloudSynced : isCloudSynced // ignore: cast_nullable_to_non_nullable
as bool,syncStatusLabel: null == syncStatusLabel ? _self.syncStatusLabel : syncStatusLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffDataBundleCopyWith<$Res>? get bundle {
    if (_self.bundle == null) {
    return null;
  }

  return $PayoffDataBundleCopyWith<$Res>(_self.bundle!, (value) {
    return _then(_self.copyWith(bundle: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffProjectionCopyWith<$Res>? get projection {
    if (_self.projection == null) {
    return null;
  }

  return $PayoffProjectionCopyWith<$Res>(_self.projection!, (value) {
    return _then(_self.copyWith(projection: value));
  });
}
}


/// Adds pattern-matching-related methods to [DashboardState].
extension DashboardStatePatterns on DashboardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardState value)  $default,){
final _that = this;
switch (_that) {
case _DashboardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardState value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  PayoffDataBundle? bundle,  PayoffProjection? projection,  String? errorMessage,  bool isCloudSynced,  String syncStatusLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
return $default(_that.isLoading,_that.bundle,_that.projection,_that.errorMessage,_that.isCloudSynced,_that.syncStatusLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  PayoffDataBundle? bundle,  PayoffProjection? projection,  String? errorMessage,  bool isCloudSynced,  String syncStatusLabel)  $default,) {final _that = this;
switch (_that) {
case _DashboardState():
return $default(_that.isLoading,_that.bundle,_that.projection,_that.errorMessage,_that.isCloudSynced,_that.syncStatusLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  PayoffDataBundle? bundle,  PayoffProjection? projection,  String? errorMessage,  bool isCloudSynced,  String syncStatusLabel)?  $default,) {final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
return $default(_that.isLoading,_that.bundle,_that.projection,_that.errorMessage,_that.isCloudSynced,_that.syncStatusLabel);case _:
  return null;

}
}

}

/// @nodoc


class _DashboardState implements DashboardState {
  const _DashboardState({this.isLoading = true, this.bundle, this.projection, this.errorMessage, this.isCloudSynced = false, this.syncStatusLabel = 'Dữ liệu mẫu cục bộ'});
  

@override@JsonKey() final  bool isLoading;
@override final  PayoffDataBundle? bundle;
@override final  PayoffProjection? projection;
@override final  String? errorMessage;
@override@JsonKey() final  bool isCloudSynced;
@override@JsonKey() final  String syncStatusLabel;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardStateCopyWith<_DashboardState> get copyWith => __$DashboardStateCopyWithImpl<_DashboardState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.bundle, bundle) || other.bundle == bundle)&&(identical(other.projection, projection) || other.projection == projection)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.isCloudSynced, isCloudSynced) || other.isCloudSynced == isCloudSynced)&&(identical(other.syncStatusLabel, syncStatusLabel) || other.syncStatusLabel == syncStatusLabel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isLoading,bundle,projection,errorMessage,isCloudSynced,syncStatusLabel);
}

@override
String toString() {
    return 'DashboardState(isLoading: $isLoading, bundle: $bundle, projection: $projection, errorMessage: $errorMessage, isCloudSynced: $isCloudSynced, syncStatusLabel: $syncStatusLabel)';
}


}

/// @nodoc
abstract mixin class _$DashboardStateCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory _$DashboardStateCopyWith(_DashboardState value, $Res Function(_DashboardState) _then) = __$DashboardStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, PayoffDataBundle? bundle, PayoffProjection? projection, String? errorMessage, bool isCloudSynced, String syncStatusLabel
});


@override $PayoffDataBundleCopyWith<$Res>? get bundle;@override $PayoffProjectionCopyWith<$Res>? get projection;

}
/// @nodoc
class __$DashboardStateCopyWithImpl<$Res>
    implements _$DashboardStateCopyWith<$Res> {
  __$DashboardStateCopyWithImpl(this._self, this._then);

  final _DashboardState _self;
  final $Res Function(_DashboardState) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? bundle = freezed,Object? projection = freezed,Object? errorMessage = freezed,Object? isCloudSynced = null,Object? syncStatusLabel = null,}) {
  return _then(_DashboardState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,bundle: freezed == bundle ? _self.bundle : bundle // ignore: cast_nullable_to_non_nullable
as PayoffDataBundle?,projection: freezed == projection ? _self.projection : projection // ignore: cast_nullable_to_non_nullable
as PayoffProjection?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,isCloudSynced: null == isCloudSynced ? _self.isCloudSynced : isCloudSynced // ignore: cast_nullable_to_non_nullable
as bool,syncStatusLabel: null == syncStatusLabel ? _self.syncStatusLabel : syncStatusLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffDataBundleCopyWith<$Res>? get bundle {
    if (_self.bundle == null) {
    return null;
  }

  return $PayoffDataBundleCopyWith<$Res>(_self.bundle!, (value) {
    return _then(_self.copyWith(bundle: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffProjectionCopyWith<$Res>? get projection {
    if (_self.projection == null) {
    return null;
  }

  return $PayoffProjectionCopyWith<$Res>(_self.projection!, (value) {
    return _then(_self.copyWith(projection: value));
  });
}
}

// dart format on
