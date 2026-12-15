// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClientInfo {

 String get id; String get displayName; AppMode get mode; String get organizationId; String? get eventId;
/// Create a copy of ClientInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientInfoCopyWith<ClientInfo> get copyWith => _$ClientInfoCopyWithImpl<ClientInfo>(this as ClientInfo, _$identity);

  /// Serializes this ClientInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClientInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.organizationId, _this.organizationId) || other.organizationId == _this.organizationId)&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClientInfo;
  return Object.hash(runtimeType,_this.id,_this.displayName,_this.mode,_this.organizationId,_this.eventId);
}

@override
String toString() {
  final _this = this as ClientInfo;
  return 'ClientInfo(id: ${_this.id}, displayName: ${_this.displayName}, mode: ${_this.mode}, organizationId: ${_this.organizationId}, eventId: ${_this.eventId})';
}


}

/// @nodoc
abstract mixin class $ClientInfoCopyWith<$Res>  {
  factory $ClientInfoCopyWith(ClientInfo value, $Res Function(ClientInfo) _then) = _$ClientInfoCopyWithImpl;
@useResult
$Res call({
 String id, String displayName, AppMode mode, String organizationId, String? eventId
});




}
/// @nodoc
class _$ClientInfoCopyWithImpl<$Res>
    implements $ClientInfoCopyWith<$Res> {
  _$ClientInfoCopyWithImpl(this._self, this._then);

  final ClientInfo _self;
  final $Res Function(ClientInfo) _then;

/// Create a copy of ClientInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? displayName = null,Object? mode = null,Object? organizationId = null,Object? eventId = freezed,}) {
  return _then(ClientInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as AppMode,organizationId: null == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String,eventId: freezed == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ClientInfo].
extension ClientInfoPatterns on ClientInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientInfo value)  $default,){
final _that = this;
switch (_that) {
case _ClientInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ClientInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String displayName,  AppMode mode,  String organizationId,  String? eventId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientInfo() when $default != null:
return $default(_that.id,_that.displayName,_that.mode,_that.organizationId,_that.eventId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String displayName,  AppMode mode,  String organizationId,  String? eventId)  $default,) {final _that = this;
switch (_that) {
case _ClientInfo():
return $default(_that.id,_that.displayName,_that.mode,_that.organizationId,_that.eventId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String displayName,  AppMode mode,  String organizationId,  String? eventId)?  $default,) {final _that = this;
switch (_that) {
case _ClientInfo() when $default != null:
return $default(_that.id,_that.displayName,_that.mode,_that.organizationId,_that.eventId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientInfo implements ClientInfo {
  const _ClientInfo({required this.id, required this.displayName, required this.mode, required this.organizationId, this.eventId});
  factory _ClientInfo.fromJson(Map<String, dynamic> json) => _$ClientInfoFromJson(json);

@override final  String id;
@override final  String displayName;
@override final  AppMode mode;
@override final  String organizationId;
@override final  String? eventId;

/// Create a copy of ClientInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientInfoCopyWith<_ClientInfo> get copyWith => __$ClientInfoCopyWithImpl<_ClientInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId)&&(identical(other.eventId, eventId) || other.eventId == eventId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,displayName,mode,organizationId,eventId);
}

@override
String toString() {
    return 'ClientInfo(id: $id, displayName: $displayName, mode: $mode, organizationId: $organizationId, eventId: $eventId)';
}


}

/// @nodoc
abstract mixin class _$ClientInfoCopyWith<$Res> implements $ClientInfoCopyWith<$Res> {
  factory _$ClientInfoCopyWith(_ClientInfo value, $Res Function(_ClientInfo) _then) = __$ClientInfoCopyWithImpl;
@override @useResult
$Res call({
 String id, String displayName, AppMode mode, String organizationId, String? eventId
});




}
/// @nodoc
class __$ClientInfoCopyWithImpl<$Res>
    implements _$ClientInfoCopyWith<$Res> {
  __$ClientInfoCopyWithImpl(this._self, this._then);

  final _ClientInfo _self;
  final $Res Function(_ClientInfo) _then;

/// Create a copy of ClientInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? displayName = null,Object? mode = null,Object? organizationId = null,Object? eventId = freezed,}) {
  return _then(_ClientInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as AppMode,organizationId: null == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String,eventId: freezed == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
