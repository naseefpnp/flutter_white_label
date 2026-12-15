// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'environment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Environments {

 EnvironmentConfig get demo; EnvironmentConfig? get development; EnvironmentConfig? get staging; EnvironmentConfig? get production;
/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnvironmentsCopyWith<Environments> get copyWith => _$EnvironmentsCopyWithImpl<Environments>(this as Environments, _$identity);

  /// Serializes this Environments to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Environments;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Environments&&(identical(other.demo, _this.demo) || other.demo == _this.demo)&&(identical(other.development, _this.development) || other.development == _this.development)&&(identical(other.staging, _this.staging) || other.staging == _this.staging)&&(identical(other.production, _this.production) || other.production == _this.production));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Environments;
  return Object.hash(runtimeType,_this.demo,_this.development,_this.staging,_this.production);
}

@override
String toString() {
  final _this = this as Environments;
  return 'Environments(demo: ${_this.demo}, development: ${_this.development}, staging: ${_this.staging}, production: ${_this.production})';
}


}

/// @nodoc
abstract mixin class $EnvironmentsCopyWith<$Res>  {
  factory $EnvironmentsCopyWith(Environments value, $Res Function(Environments) _then) = _$EnvironmentsCopyWithImpl;
@useResult
$Res call({
 EnvironmentConfig demo, EnvironmentConfig? development, EnvironmentConfig? staging, EnvironmentConfig? production
});


$EnvironmentConfigCopyWith<$Res> get demo;$EnvironmentConfigCopyWith<$Res>? get development;$EnvironmentConfigCopyWith<$Res>? get staging;$EnvironmentConfigCopyWith<$Res>? get production;

}
/// @nodoc
class _$EnvironmentsCopyWithImpl<$Res>
    implements $EnvironmentsCopyWith<$Res> {
  _$EnvironmentsCopyWithImpl(this._self, this._then);

  final Environments _self;
  final $Res Function(Environments) _then;

/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? demo = null,Object? development = freezed,Object? staging = freezed,Object? production = freezed,}) {
  return _then(Environments(
demo: null == demo ? _self.demo : demo // ignore: cast_nullable_to_non_nullable
as EnvironmentConfig,development: freezed == development ? _self.development : development // ignore: cast_nullable_to_non_nullable
as EnvironmentConfig?,staging: freezed == staging ? _self.staging : staging // ignore: cast_nullable_to_non_nullable
as EnvironmentConfig?,production: freezed == production ? _self.production : production // ignore: cast_nullable_to_non_nullable
as EnvironmentConfig?,
  ));
}
/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnvironmentConfigCopyWith<$Res> get demo {
  
  return $EnvironmentConfigCopyWith<$Res>(_self.demo, (value) {
    return _then(_self.copyWith(demo: value));
  });
}/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnvironmentConfigCopyWith<$Res>? get development {
    if (_self.development == null) {
    return null;
  }

  return $EnvironmentConfigCopyWith<$Res>(_self.development!, (value) {
    return _then(_self.copyWith(development: value));
  });
}/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnvironmentConfigCopyWith<$Res>? get staging {
    if (_self.staging == null) {
    return null;
  }

  return $EnvironmentConfigCopyWith<$Res>(_self.staging!, (value) {
    return _then(_self.copyWith(staging: value));
  });
}/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnvironmentConfigCopyWith<$Res>? get production {
    if (_self.production == null) {
    return null;
  }

  return $EnvironmentConfigCopyWith<$Res>(_self.production!, (value) {
    return _then(_self.copyWith(production: value));
  });
}
}


/// Adds pattern-matching-related methods to [Environments].
extension EnvironmentsPatterns on Environments {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Environments value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Environments() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Environments value)  $default,){
final _that = this;
switch (_that) {
case _Environments():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Environments value)?  $default,){
final _that = this;
switch (_that) {
case _Environments() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EnvironmentConfig demo,  EnvironmentConfig? development,  EnvironmentConfig? staging,  EnvironmentConfig? production)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Environments() when $default != null:
return $default(_that.demo,_that.development,_that.staging,_that.production);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EnvironmentConfig demo,  EnvironmentConfig? development,  EnvironmentConfig? staging,  EnvironmentConfig? production)  $default,) {final _that = this;
switch (_that) {
case _Environments():
return $default(_that.demo,_that.development,_that.staging,_that.production);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EnvironmentConfig demo,  EnvironmentConfig? development,  EnvironmentConfig? staging,  EnvironmentConfig? production)?  $default,) {final _that = this;
switch (_that) {
case _Environments() when $default != null:
return $default(_that.demo,_that.development,_that.staging,_that.production);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Environments implements Environments {
  const _Environments({required this.demo, this.development, this.staging, this.production});
  factory _Environments.fromJson(Map<String, dynamic> json) => _$EnvironmentsFromJson(json);

@override final  EnvironmentConfig demo;
@override final  EnvironmentConfig? development;
@override final  EnvironmentConfig? staging;
@override final  EnvironmentConfig? production;

/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnvironmentsCopyWith<_Environments> get copyWith => __$EnvironmentsCopyWithImpl<_Environments>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnvironmentsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Environments&&(identical(other.demo, demo) || other.demo == demo)&&(identical(other.development, development) || other.development == development)&&(identical(other.staging, staging) || other.staging == staging)&&(identical(other.production, production) || other.production == production));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,demo,development,staging,production);
}

@override
String toString() {
    return 'Environments(demo: $demo, development: $development, staging: $staging, production: $production)';
}


}

/// @nodoc
abstract mixin class _$EnvironmentsCopyWith<$Res> implements $EnvironmentsCopyWith<$Res> {
  factory _$EnvironmentsCopyWith(_Environments value, $Res Function(_Environments) _then) = __$EnvironmentsCopyWithImpl;
@override @useResult
$Res call({
 EnvironmentConfig demo, EnvironmentConfig? development, EnvironmentConfig? staging, EnvironmentConfig? production
});


@override $EnvironmentConfigCopyWith<$Res> get demo;@override $EnvironmentConfigCopyWith<$Res>? get development;@override $EnvironmentConfigCopyWith<$Res>? get staging;@override $EnvironmentConfigCopyWith<$Res>? get production;

}
/// @nodoc
class __$EnvironmentsCopyWithImpl<$Res>
    implements _$EnvironmentsCopyWith<$Res> {
  __$EnvironmentsCopyWithImpl(this._self, this._then);

  final _Environments _self;
  final $Res Function(_Environments) _then;

/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? demo = null,Object? development = freezed,Object? staging = freezed,Object? production = freezed,}) {
  return _then(_Environments(
demo: null == demo ? _self.demo : demo // ignore: cast_nullable_to_non_nullable
as EnvironmentConfig,development: freezed == development ? _self.development : development // ignore: cast_nullable_to_non_nullable
as EnvironmentConfig?,staging: freezed == staging ? _self.staging : staging // ignore: cast_nullable_to_non_nullable
as EnvironmentConfig?,production: freezed == production ? _self.production : production // ignore: cast_nullable_to_non_nullable
as EnvironmentConfig?,
  ));
}

/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnvironmentConfigCopyWith<$Res> get demo {
  
  return $EnvironmentConfigCopyWith<$Res>(_self.demo, (value) {
    return _then(_self.copyWith(demo: value));
  });
}/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnvironmentConfigCopyWith<$Res>? get development {
    if (_self.development == null) {
    return null;
  }

  return $EnvironmentConfigCopyWith<$Res>(_self.development!, (value) {
    return _then(_self.copyWith(development: value));
  });
}/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnvironmentConfigCopyWith<$Res>? get staging {
    if (_self.staging == null) {
    return null;
  }

  return $EnvironmentConfigCopyWith<$Res>(_self.staging!, (value) {
    return _then(_self.copyWith(staging: value));
  });
}/// Create a copy of Environments
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnvironmentConfigCopyWith<$Res>? get production {
    if (_self.production == null) {
    return null;
  }

  return $EnvironmentConfigCopyWith<$Res>(_self.production!, (value) {
    return _then(_self.copyWith(production: value));
  });
}
}


/// @nodoc
mixin _$EnvironmentConfig {

 DataSourceMode get dataSource; String? get apiBaseUrl; Map<ApiModule, DataSourceMode>? get dataSourceOverrides;
/// Create a copy of EnvironmentConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnvironmentConfigCopyWith<EnvironmentConfig> get copyWith => _$EnvironmentConfigCopyWithImpl<EnvironmentConfig>(this as EnvironmentConfig, _$identity);

  /// Serializes this EnvironmentConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EnvironmentConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnvironmentConfig&&(identical(other.dataSource, _this.dataSource) || other.dataSource == _this.dataSource)&&(identical(other.apiBaseUrl, _this.apiBaseUrl) || other.apiBaseUrl == _this.apiBaseUrl)&&const DeepCollectionEquality().equals(other.dataSourceOverrides, _this.dataSourceOverrides));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EnvironmentConfig;
  return Object.hash(runtimeType,_this.dataSource,_this.apiBaseUrl,const DeepCollectionEquality().hash(_this.dataSourceOverrides));
}

@override
String toString() {
  final _this = this as EnvironmentConfig;
  return 'EnvironmentConfig(dataSource: ${_this.dataSource}, apiBaseUrl: ${_this.apiBaseUrl}, dataSourceOverrides: ${_this.dataSourceOverrides})';
}


}

/// @nodoc
abstract mixin class $EnvironmentConfigCopyWith<$Res>  {
  factory $EnvironmentConfigCopyWith(EnvironmentConfig value, $Res Function(EnvironmentConfig) _then) = _$EnvironmentConfigCopyWithImpl;
@useResult
$Res call({
 DataSourceMode dataSource, String? apiBaseUrl, Map<ApiModule, DataSourceMode>? dataSourceOverrides
});




}
/// @nodoc
class _$EnvironmentConfigCopyWithImpl<$Res>
    implements $EnvironmentConfigCopyWith<$Res> {
  _$EnvironmentConfigCopyWithImpl(this._self, this._then);

  final EnvironmentConfig _self;
  final $Res Function(EnvironmentConfig) _then;

/// Create a copy of EnvironmentConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dataSource = null,Object? apiBaseUrl = freezed,Object? dataSourceOverrides = freezed,}) {
  return _then(EnvironmentConfig(
dataSource: null == dataSource ? _self.dataSource : dataSource // ignore: cast_nullable_to_non_nullable
as DataSourceMode,apiBaseUrl: freezed == apiBaseUrl ? _self.apiBaseUrl : apiBaseUrl // ignore: cast_nullable_to_non_nullable
as String?,dataSourceOverrides: freezed == dataSourceOverrides ? _self.dataSourceOverrides : dataSourceOverrides // ignore: cast_nullable_to_non_nullable
as Map<ApiModule, DataSourceMode>?,
  ));
}

}


/// Adds pattern-matching-related methods to [EnvironmentConfig].
extension EnvironmentConfigPatterns on EnvironmentConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnvironmentConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnvironmentConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnvironmentConfig value)  $default,){
final _that = this;
switch (_that) {
case _EnvironmentConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnvironmentConfig value)?  $default,){
final _that = this;
switch (_that) {
case _EnvironmentConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DataSourceMode dataSource,  String? apiBaseUrl,  Map<ApiModule, DataSourceMode>? dataSourceOverrides)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnvironmentConfig() when $default != null:
return $default(_that.dataSource,_that.apiBaseUrl,_that.dataSourceOverrides);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DataSourceMode dataSource,  String? apiBaseUrl,  Map<ApiModule, DataSourceMode>? dataSourceOverrides)  $default,) {final _that = this;
switch (_that) {
case _EnvironmentConfig():
return $default(_that.dataSource,_that.apiBaseUrl,_that.dataSourceOverrides);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DataSourceMode dataSource,  String? apiBaseUrl,  Map<ApiModule, DataSourceMode>? dataSourceOverrides)?  $default,) {final _that = this;
switch (_that) {
case _EnvironmentConfig() when $default != null:
return $default(_that.dataSource,_that.apiBaseUrl,_that.dataSourceOverrides);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnvironmentConfig implements EnvironmentConfig {
  const _EnvironmentConfig({required this.dataSource, this.apiBaseUrl,  Map<ApiModule, DataSourceMode>? dataSourceOverrides}): _dataSourceOverrides = dataSourceOverrides;
  factory _EnvironmentConfig.fromJson(Map<String, dynamic> json) => _$EnvironmentConfigFromJson(json);

@override final  DataSourceMode dataSource;
@override final  String? apiBaseUrl;
 final  Map<ApiModule, DataSourceMode>? _dataSourceOverrides;
@override Map<ApiModule, DataSourceMode>? get dataSourceOverrides {
  final value = _dataSourceOverrides;
  if (value == null) return null;
  if (_dataSourceOverrides is EqualUnmodifiableMapView) return _dataSourceOverrides;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of EnvironmentConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnvironmentConfigCopyWith<_EnvironmentConfig> get copyWith => __$EnvironmentConfigCopyWithImpl<_EnvironmentConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnvironmentConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnvironmentConfig&&(identical(other.dataSource, dataSource) || other.dataSource == dataSource)&&(identical(other.apiBaseUrl, apiBaseUrl) || other.apiBaseUrl == apiBaseUrl)&&const DeepCollectionEquality().equals(other.dataSourceOverrides, _dataSourceOverrides));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dataSource,apiBaseUrl,const DeepCollectionEquality().hash(_dataSourceOverrides));
}

@override
String toString() {
    return 'EnvironmentConfig(dataSource: $dataSource, apiBaseUrl: $apiBaseUrl, dataSourceOverrides: $dataSourceOverrides)';
}


}

/// @nodoc
abstract mixin class _$EnvironmentConfigCopyWith<$Res> implements $EnvironmentConfigCopyWith<$Res> {
  factory _$EnvironmentConfigCopyWith(_EnvironmentConfig value, $Res Function(_EnvironmentConfig) _then) = __$EnvironmentConfigCopyWithImpl;
@override @useResult
$Res call({
 DataSourceMode dataSource, String? apiBaseUrl, Map<ApiModule, DataSourceMode>? dataSourceOverrides
});




}
/// @nodoc
class __$EnvironmentConfigCopyWithImpl<$Res>
    implements _$EnvironmentConfigCopyWith<$Res> {
  __$EnvironmentConfigCopyWithImpl(this._self, this._then);

  final _EnvironmentConfig _self;
  final $Res Function(_EnvironmentConfig) _then;

/// Create a copy of EnvironmentConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dataSource = null,Object? apiBaseUrl = freezed,Object? dataSourceOverrides = freezed,}) {
  return _then(_EnvironmentConfig(
dataSource: null == dataSource ? _self.dataSource : dataSource // ignore: cast_nullable_to_non_nullable
as DataSourceMode,apiBaseUrl: freezed == apiBaseUrl ? _self.apiBaseUrl : apiBaseUrl // ignore: cast_nullable_to_non_nullable
as String?,dataSourceOverrides: freezed == dataSourceOverrides ? _self._dataSourceOverrides : dataSourceOverrides // ignore: cast_nullable_to_non_nullable
as Map<ApiModule, DataSourceMode>?,
  ));
}


}

// dart format on
