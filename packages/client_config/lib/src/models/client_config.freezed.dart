// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'client_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClientConfig {

 String get schemaVersion; ClientInfo get client; BuildConfig get build; RuntimeSettings get runtime;
/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClientConfigCopyWith<ClientConfig> get copyWith => _$ClientConfigCopyWithImpl<ClientConfig>(this as ClientConfig, _$identity);

  /// Serializes this ClientConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClientConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientConfig&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.build, _this.build) || other.build == _this.build)&&(identical(other.runtime, _this.runtime) || other.runtime == _this.runtime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClientConfig;
  return Object.hash(runtimeType,_this.schemaVersion,_this.client,_this.build,_this.runtime);
}

@override
String toString() {
  final _this = this as ClientConfig;
  return 'ClientConfig(schemaVersion: ${_this.schemaVersion}, client: ${_this.client}, build: ${_this.build}, runtime: ${_this.runtime})';
}


}

/// @nodoc
abstract mixin class $ClientConfigCopyWith<$Res>  {
  factory $ClientConfigCopyWith(ClientConfig value, $Res Function(ClientConfig) _then) = _$ClientConfigCopyWithImpl;
@useResult
$Res call({
 String schemaVersion, ClientInfo client, BuildConfig build, RuntimeSettings runtime
});


$ClientInfoCopyWith<$Res> get client;$BuildConfigCopyWith<$Res> get build;$RuntimeSettingsCopyWith<$Res> get runtime;

}
/// @nodoc
class _$ClientConfigCopyWithImpl<$Res>
    implements $ClientConfigCopyWith<$Res> {
  _$ClientConfigCopyWithImpl(this._self, this._then);

  final ClientConfig _self;
  final $Res Function(ClientConfig) _then;

/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? client = null,Object? build = null,Object? runtime = null,}) {
  return _then(ClientConfig(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as String,client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientInfo,build: null == build ? _self.build : build // ignore: cast_nullable_to_non_nullable
as BuildConfig,runtime: null == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as RuntimeSettings,
  ));
}
/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientInfoCopyWith<$Res> get client {
  
  return $ClientInfoCopyWith<$Res>(_self.client, (value) {
    return _then(_self.copyWith(client: value));
  });
}/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BuildConfigCopyWith<$Res> get build {
  
  return $BuildConfigCopyWith<$Res>(_self.build, (value) {
    return _then(_self.copyWith(build: value));
  });
}/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeSettingsCopyWith<$Res> get runtime {
  
  return $RuntimeSettingsCopyWith<$Res>(_self.runtime, (value) {
    return _then(_self.copyWith(runtime: value));
  });
}
}


/// Adds pattern-matching-related methods to [ClientConfig].
extension ClientConfigPatterns on ClientConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClientConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClientConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClientConfig value)  $default,){
final _that = this;
switch (_that) {
case _ClientConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClientConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ClientConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String schemaVersion,  ClientInfo client,  BuildConfig build,  RuntimeSettings runtime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClientConfig() when $default != null:
return $default(_that.schemaVersion,_that.client,_that.build,_that.runtime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String schemaVersion,  ClientInfo client,  BuildConfig build,  RuntimeSettings runtime)  $default,) {final _that = this;
switch (_that) {
case _ClientConfig():
return $default(_that.schemaVersion,_that.client,_that.build,_that.runtime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String schemaVersion,  ClientInfo client,  BuildConfig build,  RuntimeSettings runtime)?  $default,) {final _that = this;
switch (_that) {
case _ClientConfig() when $default != null:
return $default(_that.schemaVersion,_that.client,_that.build,_that.runtime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClientConfig implements ClientConfig {
  const _ClientConfig({required this.schemaVersion, required this.client, required this.build, required this.runtime});
  factory _ClientConfig.fromJson(Map<String, dynamic> json) => _$ClientConfigFromJson(json);

@override final  String schemaVersion;
@override final  ClientInfo client;
@override final  BuildConfig build;
@override final  RuntimeSettings runtime;

/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClientConfigCopyWith<_ClientConfig> get copyWith => __$ClientConfigCopyWithImpl<_ClientConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClientConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientConfig&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.client, client) || other.client == client)&&(identical(other.build, build) || other.build == build)&&(identical(other.runtime, runtime) || other.runtime == runtime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,client,build,runtime);
}

@override
String toString() {
    return 'ClientConfig(schemaVersion: $schemaVersion, client: $client, build: $build, runtime: $runtime)';
}


}

/// @nodoc
abstract mixin class _$ClientConfigCopyWith<$Res> implements $ClientConfigCopyWith<$Res> {
  factory _$ClientConfigCopyWith(_ClientConfig value, $Res Function(_ClientConfig) _then) = __$ClientConfigCopyWithImpl;
@override @useResult
$Res call({
 String schemaVersion, ClientInfo client, BuildConfig build, RuntimeSettings runtime
});


@override $ClientInfoCopyWith<$Res> get client;@override $BuildConfigCopyWith<$Res> get build;@override $RuntimeSettingsCopyWith<$Res> get runtime;

}
/// @nodoc
class __$ClientConfigCopyWithImpl<$Res>
    implements _$ClientConfigCopyWith<$Res> {
  __$ClientConfigCopyWithImpl(this._self, this._then);

  final _ClientConfig _self;
  final $Res Function(_ClientConfig) _then;

/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? client = null,Object? build = null,Object? runtime = null,}) {
  return _then(_ClientConfig(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as String,client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientInfo,build: null == build ? _self.build : build // ignore: cast_nullable_to_non_nullable
as BuildConfig,runtime: null == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as RuntimeSettings,
  ));
}

/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientInfoCopyWith<$Res> get client {
  
  return $ClientInfoCopyWith<$Res>(_self.client, (value) {
    return _then(_self.copyWith(client: value));
  });
}/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BuildConfigCopyWith<$Res> get build {
  
  return $BuildConfigCopyWith<$Res>(_self.build, (value) {
    return _then(_self.copyWith(build: value));
  });
}/// Create a copy of ClientConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeSettingsCopyWith<$Res> get runtime {
  
  return $RuntimeSettingsCopyWith<$Res>(_self.runtime, (value) {
    return _then(_self.copyWith(runtime: value));
  });
}
}

// dart format on
