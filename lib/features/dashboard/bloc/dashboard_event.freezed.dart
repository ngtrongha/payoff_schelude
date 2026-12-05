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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _BundleUpdated value)?  bundleUpdated,TResult Function( _Refreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _BundleUpdated() when bundleUpdated != null:
return bundleUpdated(_that);case _Refreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _BundleUpdated value)  bundleUpdated,required TResult Function( _Refreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _BundleUpdated():
return bundleUpdated(_that);case _Refreshed():
return refreshed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _BundleUpdated value)?  bundleUpdated,TResult? Function( _Refreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _BundleUpdated() when bundleUpdated != null:
return bundleUpdated(_that);case _Refreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( PayoffDataBundle bundle)?  bundleUpdated,TResult Function()?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _BundleUpdated() when bundleUpdated != null:
return bundleUpdated(_that.bundle);case _Refreshed() when refreshed != null:
return refreshed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( PayoffDataBundle bundle)  bundleUpdated,required TResult Function()  refreshed,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _BundleUpdated():
return bundleUpdated(_that.bundle);case _Refreshed():
return refreshed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( PayoffDataBundle bundle)?  bundleUpdated,TResult? Function()?  refreshed,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _BundleUpdated() when bundleUpdated != null:
return bundleUpdated(_that.bundle);case _Refreshed() when refreshed != null:
return refreshed();case _:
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
  

 final  PayoffDataBundle bundle;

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
 PayoffDataBundle bundle
});


$PayoffDataBundleCopyWith<$Res> get bundle;

}
/// @nodoc
class __$BundleUpdatedCopyWithImpl<$Res>
    implements _$BundleUpdatedCopyWith<$Res> {
  __$BundleUpdatedCopyWithImpl(this._self, this._then);

  final _BundleUpdated _self;
  final $Res Function(_BundleUpdated) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bundle = null,}) {
  return _then(_BundleUpdated(
null == bundle ? _self.bundle : bundle // ignore: cast_nullable_to_non_nullable
as PayoffDataBundle,
  ));
}

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoffDataBundleCopyWith<$Res> get bundle {
  
  return $PayoffDataBundleCopyWith<$Res>(_self.bundle, (value) {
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




// dart format on
