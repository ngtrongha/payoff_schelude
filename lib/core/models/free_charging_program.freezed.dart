// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'free_charging_program.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FreeChargingTimeSlot {

 int get startMinutes; int get endMinutes;
/// Create a copy of FreeChargingTimeSlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FreeChargingTimeSlotCopyWith<FreeChargingTimeSlot> get copyWith => _$FreeChargingTimeSlotCopyWithImpl<FreeChargingTimeSlot>(this as FreeChargingTimeSlot, _$identity);

  /// Serializes this FreeChargingTimeSlot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FreeChargingTimeSlot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FreeChargingTimeSlot&&(identical(other.startMinutes, _this.startMinutes) || other.startMinutes == _this.startMinutes)&&(identical(other.endMinutes, _this.endMinutes) || other.endMinutes == _this.endMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FreeChargingTimeSlot;
  return Object.hash(runtimeType,_this.startMinutes,_this.endMinutes);
}

@override
String toString() {
  final _this = this as FreeChargingTimeSlot;
  return 'FreeChargingTimeSlot(startMinutes: ${_this.startMinutes}, endMinutes: ${_this.endMinutes})';
}


}

/// @nodoc
abstract mixin class $FreeChargingTimeSlotCopyWith<$Res>  {
  factory $FreeChargingTimeSlotCopyWith(FreeChargingTimeSlot value, $Res Function(FreeChargingTimeSlot) _then) = _$FreeChargingTimeSlotCopyWithImpl;
@useResult
$Res call({
 int startMinutes, int endMinutes
});




}
/// @nodoc
class _$FreeChargingTimeSlotCopyWithImpl<$Res>
    implements $FreeChargingTimeSlotCopyWith<$Res> {
  _$FreeChargingTimeSlotCopyWithImpl(this._self, this._then);

  final FreeChargingTimeSlot _self;
  final $Res Function(FreeChargingTimeSlot) _then;

/// Create a copy of FreeChargingTimeSlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startMinutes = null,Object? endMinutes = null,}) {
  return _then(FreeChargingTimeSlot(
startMinutes: null == startMinutes ? _self.startMinutes : startMinutes // ignore: cast_nullable_to_non_nullable
as int,endMinutes: null == endMinutes ? _self.endMinutes : endMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FreeChargingTimeSlot].
extension FreeChargingTimeSlotPatterns on FreeChargingTimeSlot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FreeChargingTimeSlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FreeChargingTimeSlot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FreeChargingTimeSlot value)  $default,){
final _that = this;
switch (_that) {
case _FreeChargingTimeSlot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FreeChargingTimeSlot value)?  $default,){
final _that = this;
switch (_that) {
case _FreeChargingTimeSlot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int startMinutes,  int endMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FreeChargingTimeSlot() when $default != null:
return $default(_that.startMinutes,_that.endMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int startMinutes,  int endMinutes)  $default,) {final _that = this;
switch (_that) {
case _FreeChargingTimeSlot():
return $default(_that.startMinutes,_that.endMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int startMinutes,  int endMinutes)?  $default,) {final _that = this;
switch (_that) {
case _FreeChargingTimeSlot() when $default != null:
return $default(_that.startMinutes,_that.endMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FreeChargingTimeSlot extends FreeChargingTimeSlot {
  const _FreeChargingTimeSlot({required this.startMinutes, required this.endMinutes}): super._();
  factory _FreeChargingTimeSlot.fromJson(Map<String, dynamic> json) => _$FreeChargingTimeSlotFromJson(json);

@override final  int startMinutes;
@override final  int endMinutes;

/// Create a copy of FreeChargingTimeSlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FreeChargingTimeSlotCopyWith<_FreeChargingTimeSlot> get copyWith => __$FreeChargingTimeSlotCopyWithImpl<_FreeChargingTimeSlot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FreeChargingTimeSlotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FreeChargingTimeSlot&&(identical(other.startMinutes, startMinutes) || other.startMinutes == startMinutes)&&(identical(other.endMinutes, endMinutes) || other.endMinutes == endMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,startMinutes,endMinutes);
}

@override
String toString() {
    return 'FreeChargingTimeSlot(startMinutes: $startMinutes, endMinutes: $endMinutes)';
}


}

/// @nodoc
abstract mixin class _$FreeChargingTimeSlotCopyWith<$Res> implements $FreeChargingTimeSlotCopyWith<$Res> {
  factory _$FreeChargingTimeSlotCopyWith(_FreeChargingTimeSlot value, $Res Function(_FreeChargingTimeSlot) _then) = __$FreeChargingTimeSlotCopyWithImpl;
@override @useResult
$Res call({
 int startMinutes, int endMinutes
});




}
/// @nodoc
class __$FreeChargingTimeSlotCopyWithImpl<$Res>
    implements _$FreeChargingTimeSlotCopyWith<$Res> {
  __$FreeChargingTimeSlotCopyWithImpl(this._self, this._then);

  final _FreeChargingTimeSlot _self;
  final $Res Function(_FreeChargingTimeSlot) _then;

/// Create a copy of FreeChargingTimeSlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startMinutes = null,Object? endMinutes = null,}) {
  return _then(_FreeChargingTimeSlot(
startMinutes: null == startMinutes ? _self.startMinutes : startMinutes // ignore: cast_nullable_to_non_nullable
as int,endMinutes: null == endMinutes ? _self.endMinutes : endMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FreeChargingProgram {

 String get id; String get name; List<FreeChargingTimeSlot> get timeSlots; List<int> get daysOfWeek;@NullableDateOnlyConverter() DateTime? get expiresAt; FreeChargeScope get chargerScope; int? get monthlyFreeSessionLimit; String get note; bool get isEnabled;
/// Create a copy of FreeChargingProgram
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FreeChargingProgramCopyWith<FreeChargingProgram> get copyWith => _$FreeChargingProgramCopyWithImpl<FreeChargingProgram>(this as FreeChargingProgram, _$identity);

  /// Serializes this FreeChargingProgram to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FreeChargingProgram;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FreeChargingProgram&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.timeSlots, _this.timeSlots)&&const DeepCollectionEquality().equals(other.daysOfWeek, _this.daysOfWeek)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.chargerScope, _this.chargerScope) || other.chargerScope == _this.chargerScope)&&(identical(other.monthlyFreeSessionLimit, _this.monthlyFreeSessionLimit) || other.monthlyFreeSessionLimit == _this.monthlyFreeSessionLimit)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.isEnabled, _this.isEnabled) || other.isEnabled == _this.isEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FreeChargingProgram;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.timeSlots),const DeepCollectionEquality().hash(_this.daysOfWeek),_this.expiresAt,_this.chargerScope,_this.monthlyFreeSessionLimit,_this.note,_this.isEnabled);
}

@override
String toString() {
  final _this = this as FreeChargingProgram;
  return 'FreeChargingProgram(id: ${_this.id}, name: ${_this.name}, timeSlots: ${_this.timeSlots}, daysOfWeek: ${_this.daysOfWeek}, expiresAt: ${_this.expiresAt}, chargerScope: ${_this.chargerScope}, monthlyFreeSessionLimit: ${_this.monthlyFreeSessionLimit}, note: ${_this.note}, isEnabled: ${_this.isEnabled})';
}


}

/// @nodoc
abstract mixin class $FreeChargingProgramCopyWith<$Res>  {
  factory $FreeChargingProgramCopyWith(FreeChargingProgram value, $Res Function(FreeChargingProgram) _then) = _$FreeChargingProgramCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<FreeChargingTimeSlot> timeSlots, List<int> daysOfWeek,@NullableDateOnlyConverter() DateTime? expiresAt, FreeChargeScope chargerScope, int? monthlyFreeSessionLimit, String note, bool isEnabled
});




}
/// @nodoc
class _$FreeChargingProgramCopyWithImpl<$Res>
    implements $FreeChargingProgramCopyWith<$Res> {
  _$FreeChargingProgramCopyWithImpl(this._self, this._then);

  final FreeChargingProgram _self;
  final $Res Function(FreeChargingProgram) _then;

/// Create a copy of FreeChargingProgram
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? timeSlots = null,Object? daysOfWeek = null,Object? expiresAt = freezed,Object? chargerScope = null,Object? monthlyFreeSessionLimit = freezed,Object? note = null,Object? isEnabled = null,}) {
  return _then(FreeChargingProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,timeSlots: null == timeSlots ? _self.timeSlots : timeSlots // ignore: cast_nullable_to_non_nullable
as List<FreeChargingTimeSlot>,daysOfWeek: null == daysOfWeek ? _self.daysOfWeek : daysOfWeek // ignore: cast_nullable_to_non_nullable
as List<int>,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,chargerScope: null == chargerScope ? _self.chargerScope : chargerScope // ignore: cast_nullable_to_non_nullable
as FreeChargeScope,monthlyFreeSessionLimit: freezed == monthlyFreeSessionLimit ? _self.monthlyFreeSessionLimit : monthlyFreeSessionLimit // ignore: cast_nullable_to_non_nullable
as int?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FreeChargingProgram].
extension FreeChargingProgramPatterns on FreeChargingProgram {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FreeChargingProgram value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FreeChargingProgram() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FreeChargingProgram value)  $default,){
final _that = this;
switch (_that) {
case _FreeChargingProgram():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FreeChargingProgram value)?  $default,){
final _that = this;
switch (_that) {
case _FreeChargingProgram() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<FreeChargingTimeSlot> timeSlots,  List<int> daysOfWeek, @NullableDateOnlyConverter()  DateTime? expiresAt,  FreeChargeScope chargerScope,  int? monthlyFreeSessionLimit,  String note,  bool isEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FreeChargingProgram() when $default != null:
return $default(_that.id,_that.name,_that.timeSlots,_that.daysOfWeek,_that.expiresAt,_that.chargerScope,_that.monthlyFreeSessionLimit,_that.note,_that.isEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<FreeChargingTimeSlot> timeSlots,  List<int> daysOfWeek, @NullableDateOnlyConverter()  DateTime? expiresAt,  FreeChargeScope chargerScope,  int? monthlyFreeSessionLimit,  String note,  bool isEnabled)  $default,) {final _that = this;
switch (_that) {
case _FreeChargingProgram():
return $default(_that.id,_that.name,_that.timeSlots,_that.daysOfWeek,_that.expiresAt,_that.chargerScope,_that.monthlyFreeSessionLimit,_that.note,_that.isEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<FreeChargingTimeSlot> timeSlots,  List<int> daysOfWeek, @NullableDateOnlyConverter()  DateTime? expiresAt,  FreeChargeScope chargerScope,  int? monthlyFreeSessionLimit,  String note,  bool isEnabled)?  $default,) {final _that = this;
switch (_that) {
case _FreeChargingProgram() when $default != null:
return $default(_that.id,_that.name,_that.timeSlots,_that.daysOfWeek,_that.expiresAt,_that.chargerScope,_that.monthlyFreeSessionLimit,_that.note,_that.isEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FreeChargingProgram extends FreeChargingProgram {
  const _FreeChargingProgram({required this.id, required this.name,  List<FreeChargingTimeSlot> timeSlots = const [],  List<int> daysOfWeek = const [1, 2, 3, 4, 5, 6, 7], @NullableDateOnlyConverter() this.expiresAt, this.chargerScope = FreeChargeScope.all, this.monthlyFreeSessionLimit, this.note = '', this.isEnabled = true}): _timeSlots = timeSlots,_daysOfWeek = daysOfWeek,super._();
  factory _FreeChargingProgram.fromJson(Map<String, dynamic> json) => _$FreeChargingProgramFromJson(json);

@override final  String id;
@override final  String name;
 final  List<FreeChargingTimeSlot> _timeSlots;
@override@JsonKey() List<FreeChargingTimeSlot> get timeSlots {
  if (_timeSlots is EqualUnmodifiableListView) return _timeSlots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timeSlots);
}

 final  List<int> _daysOfWeek;
@override@JsonKey() List<int> get daysOfWeek {
  if (_daysOfWeek is EqualUnmodifiableListView) return _daysOfWeek;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_daysOfWeek);
}

@override@NullableDateOnlyConverter() final  DateTime? expiresAt;
@override@JsonKey() final  FreeChargeScope chargerScope;
@override final  int? monthlyFreeSessionLimit;
@override@JsonKey() final  String note;
@override@JsonKey() final  bool isEnabled;

/// Create a copy of FreeChargingProgram
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FreeChargingProgramCopyWith<_FreeChargingProgram> get copyWith => __$FreeChargingProgramCopyWithImpl<_FreeChargingProgram>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FreeChargingProgramToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FreeChargingProgram&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.timeSlots, _timeSlots)&&const DeepCollectionEquality().equals(other.daysOfWeek, _daysOfWeek)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.chargerScope, chargerScope) || other.chargerScope == chargerScope)&&(identical(other.monthlyFreeSessionLimit, monthlyFreeSessionLimit) || other.monthlyFreeSessionLimit == monthlyFreeSessionLimit)&&(identical(other.note, note) || other.note == note)&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_timeSlots),const DeepCollectionEquality().hash(_daysOfWeek),expiresAt,chargerScope,monthlyFreeSessionLimit,note,isEnabled);
}

@override
String toString() {
    return 'FreeChargingProgram(id: $id, name: $name, timeSlots: $timeSlots, daysOfWeek: $daysOfWeek, expiresAt: $expiresAt, chargerScope: $chargerScope, monthlyFreeSessionLimit: $monthlyFreeSessionLimit, note: $note, isEnabled: $isEnabled)';
}


}

/// @nodoc
abstract mixin class _$FreeChargingProgramCopyWith<$Res> implements $FreeChargingProgramCopyWith<$Res> {
  factory _$FreeChargingProgramCopyWith(_FreeChargingProgram value, $Res Function(_FreeChargingProgram) _then) = __$FreeChargingProgramCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<FreeChargingTimeSlot> timeSlots, List<int> daysOfWeek,@NullableDateOnlyConverter() DateTime? expiresAt, FreeChargeScope chargerScope, int? monthlyFreeSessionLimit, String note, bool isEnabled
});




}
/// @nodoc
class __$FreeChargingProgramCopyWithImpl<$Res>
    implements _$FreeChargingProgramCopyWith<$Res> {
  __$FreeChargingProgramCopyWithImpl(this._self, this._then);

  final _FreeChargingProgram _self;
  final $Res Function(_FreeChargingProgram) _then;

/// Create a copy of FreeChargingProgram
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? timeSlots = null,Object? daysOfWeek = null,Object? expiresAt = freezed,Object? chargerScope = null,Object? monthlyFreeSessionLimit = freezed,Object? note = null,Object? isEnabled = null,}) {
  return _then(_FreeChargingProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,timeSlots: null == timeSlots ? _self._timeSlots : timeSlots // ignore: cast_nullable_to_non_nullable
as List<FreeChargingTimeSlot>,daysOfWeek: null == daysOfWeek ? _self._daysOfWeek : daysOfWeek // ignore: cast_nullable_to_non_nullable
as List<int>,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,chargerScope: null == chargerScope ? _self.chargerScope : chargerScope // ignore: cast_nullable_to_non_nullable
as FreeChargeScope,monthlyFreeSessionLimit: freezed == monthlyFreeSessionLimit ? _self.monthlyFreeSessionLimit : monthlyFreeSessionLimit // ignore: cast_nullable_to_non_nullable
as int?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
