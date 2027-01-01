// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent()';
}


}

/// @nodoc
class $DashboardEventCopyWith<$Res>  {
$DashboardEventCopyWith(DashboardEvent _, $Res Function(DashboardEvent) __);
}


/// Adds pattern-matching-related methods to [DashboardEvent].
extension DashboardEventPatterns on DashboardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _BundleUpdated value)?  bundleUpdated,TResult Function( _Refreshed value)?  refreshed,TResult Function( _DeleteTransaction value)?  deleteTransaction,TResult Function( _DeleteSavingsLog value)?  deleteSavingsLog,TResult Function( _DeleteChargingLog value)?  deleteChargingLog,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _BundleUpdated() when bundleUpdated != null:
return bundleUpdated(_that);case _Refreshed() when refreshed != null:
return refreshed(_that);case _DeleteTransaction() when deleteTransaction != null:
return deleteTransaction(_that);case _DeleteSavingsLog() when deleteSavingsLog != null:
return deleteSavingsLog(_that);case _DeleteChargingLog() when deleteChargingLog != null:
return deleteChargingLog(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _BundleUpdated value)  bundleUpdated,required TResult Function( _Refreshed value)  refreshed,required TResult Function( _DeleteTransaction value)  deleteTransaction,required TResult Function( _DeleteSavingsLog value)  deleteSavingsLog,required TResult Function( _DeleteChargingLog value)  deleteChargingLog,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _BundleUpdated():
return bundleUpdated(_that);case _Refreshed():
return refreshed(_that);case _DeleteTransaction():
return deleteTransaction(_that);case _DeleteSavingsLog():
return deleteSavingsLog(_that);case _DeleteChargingLog():
return deleteChargingLog(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _BundleUpdated value)?  bundleUpdated,TResult? Function( _Refreshed value)?  refreshed,TResult? Function( _DeleteTransaction value)?  deleteTransaction,TResult? Function( _DeleteSavingsLog value)?  deleteSavingsLog,TResult? Function( _DeleteChargingLog value)?  deleteChargingLog,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _BundleUpdated() when bundleUpdated != null:
return bundleUpdated(_that);case _Refreshed() when refreshed != null:
return refreshed(_that);case _DeleteTransaction() when deleteTransaction != null:
return deleteTransaction(_that);case _DeleteSavingsLog() when deleteSavingsLog != null:
return deleteSavingsLog(_that);case _DeleteChargingLog() when deleteChargingLog != null:
return deleteChargingLog(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( PayoffDataBundle? bundle)?  bundleUpdated,TResult Function()?  refreshed,TResult Function( String id)?  deleteTransaction,TResult Function( String id)?  deleteSavingsLog,TResult Function( String id,  String? linkedTransactionId)?  deleteChargingLog,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _BundleUpdated() when bundleUpdated != null:
return bundleUpdated(_that.bundle);case _Refreshed() when refreshed != null:
return refreshed();case _DeleteTransaction() when deleteTransaction != null:
return deleteTransaction(_that.id);case _DeleteSavingsLog() when deleteSavingsLog != null:
return deleteSavingsLog(_that.id);case _DeleteChargingLog() when deleteChargingLog != null:
return deleteChargingLog(_that.id,_that.linkedTransactionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( PayoffDataBundle? bundle)  bundleUpdated,required TResult Function()  refreshed,required TResult Function( String id)  deleteTransaction,required TResult Function( String id)  deleteSavingsLog,required TResult Function( String id,  String? linkedTransactionId)  deleteChargingLog,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _BundleUpdated():
return bundleUpdated(_that.bundle);case _Refreshed():
return refreshed();case _DeleteTransaction():
return deleteTransaction(_that.id);case _DeleteSavingsLog():
return deleteSavingsLog(_that.id);case _DeleteChargingLog():
return deleteChargingLog(_that.id,_that.linkedTransactionId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( PayoffDataBundle? bundle)?  bundleUpdated,TResult? Function()?  refreshed,TResult? Function( String id)?  deleteTransaction,TResult? Function( String id)?  deleteSavingsLog,TResult? Function( String id,  String? linkedTransactionId)?  deleteChargingLog,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _BundleUpdated() when bundleUpdated != null:
return bundleUpdated(_that.bundle);case _Refreshed() when refreshed != null:
return refreshed();case _DeleteTransaction() when deleteTransaction != null:
return deleteTransaction(_that.id);case _DeleteSavingsLog() when deleteSavingsLog != null:
return deleteSavingsLog(_that.id);case _DeleteChargingLog() when deleteChargingLog != null:
return deleteChargingLog(_that.id,_that.linkedTransactionId);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements DashboardEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent.started()';
}


}




/// @nodoc


class _BundleUpdated implements DashboardEvent {
  const _BundleUpdated(this.bundle);
  

 final  PayoffDataBundle? bundle;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BundleUpdatedCopyWith<_BundleUpdated> get copyWith => __$BundleUpdatedCopyWithImpl<_BundleUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BundleUpdated&&(identical(other.bundle, bundle) || other.bundle == bundle));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bundle);
}

@override
String toString() {
    return 'DashboardEvent.bundleUpdated(bundle: $bundle)';
}


}

/// @nodoc
abstract mixin class _$BundleUpdatedCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$BundleUpdatedCopyWith(_BundleUpdated value, $Res Function(_BundleUpdated) _then) = __$BundleUpdatedCopyWithImpl;
@useResult
$Res call({
 PayoffDataBundle? bundle
});


$PayoffDataBundleCopyWith<$Res>? get bundle;

}
/// @nodoc
class __$BundleUpdatedCopyWithImpl<$Res>
    implements _$BundleUpdatedCopyWith<$Res> {
  __$BundleUpdatedCopyWithImpl(this._self, this._then);

  final _BundleUpdated _self;
  final $Res Function(_BundleUpdated) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bundle = freezed,}) {
  return _then(_BundleUpdated(
freezed == bundle ? _self.bundle : bundle // ignore: cast_nullable_to_non_nullable
as PayoffDataBundle?,
  ));
}

/// Create a copy of DashboardEvent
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
}
}

/// @nodoc


class _Refreshed implements DashboardEvent {
  const _Refreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DashboardEvent.refreshed()';
}


}




/// @nodoc


class _DeleteTransaction implements DashboardEvent {
  const _DeleteTransaction(this.id);
  

 final  String id;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteTransactionCopyWith<_DeleteTransaction> get copyWith => __$DeleteTransactionCopyWithImpl<_DeleteTransaction>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteTransaction&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'DashboardEvent.deleteTransaction(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteTransactionCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$DeleteTransactionCopyWith(_DeleteTransaction value, $Res Function(_DeleteTransaction) _then) = __$DeleteTransactionCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$DeleteTransactionCopyWithImpl<$Res>
    implements _$DeleteTransactionCopyWith<$Res> {
  __$DeleteTransactionCopyWithImpl(this._self, this._then);

  final _DeleteTransaction _self;
  final $Res Function(_DeleteTransaction) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteTransaction(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DeleteSavingsLog implements DashboardEvent {
  const _DeleteSavingsLog(this.id);
  

 final  String id;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteSavingsLogCopyWith<_DeleteSavingsLog> get copyWith => __$DeleteSavingsLogCopyWithImpl<_DeleteSavingsLog>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteSavingsLog&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'DashboardEvent.deleteSavingsLog(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteSavingsLogCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$DeleteSavingsLogCopyWith(_DeleteSavingsLog value, $Res Function(_DeleteSavingsLog) _then) = __$DeleteSavingsLogCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$DeleteSavingsLogCopyWithImpl<$Res>
    implements _$DeleteSavingsLogCopyWith<$Res> {
  __$DeleteSavingsLogCopyWithImpl(this._self, this._then);

  final _DeleteSavingsLog _self;
  final $Res Function(_DeleteSavingsLog) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteSavingsLog(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DeleteChargingLog implements DashboardEvent {
  const _DeleteChargingLog(this.id, {this.linkedTransactionId});
  

 final  String id;
 final  String? linkedTransactionId;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteChargingLogCopyWith<_DeleteChargingLog> get copyWith => __$DeleteChargingLogCopyWithImpl<_DeleteChargingLog>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteChargingLog&&(identical(other.id, id) || other.id == id)&&(identical(other.linkedTransactionId, linkedTransactionId) || other.linkedTransactionId == linkedTransactionId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,linkedTransactionId);
}

@override
String toString() {
    return 'DashboardEvent.deleteChargingLog(id: $id, linkedTransactionId: $linkedTransactionId)';
}


}

/// @nodoc
abstract mixin class _$DeleteChargingLogCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$DeleteChargingLogCopyWith(_DeleteChargingLog value, $Res Function(_DeleteChargingLog) _then) = __$DeleteChargingLogCopyWithImpl;
@useResult
$Res call({
 String id, String? linkedTransactionId
});




}
/// @nodoc
class __$DeleteChargingLogCopyWithImpl<$Res>
    implements _$DeleteChargingLogCopyWith<$Res> {
  __$DeleteChargingLogCopyWithImpl(this._self, this._then);

  final _DeleteChargingLog _self;
  final $Res Function(_DeleteChargingLog) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? linkedTransactionId = freezed,}) {
  return _then(_DeleteChargingLog(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,linkedTransactionId: freezed == linkedTransactionId ? _self.linkedTransactionId : linkedTransactionId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
