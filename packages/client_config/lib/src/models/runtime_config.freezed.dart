// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'runtime_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RuntimeConfig {

 String get schemaVersion; EnvironmentName get environment; ClientInfo get client; RuntimeSection get runtime;
/// Create a copy of RuntimeConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeConfigCopyWith<RuntimeConfig> get copyWith => _$RuntimeConfigCopyWithImpl<RuntimeConfig>(this as RuntimeConfig, _$identity);

  /// Serializes this RuntimeConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeConfig&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.environment, _this.environment) || other.environment == _this.environment)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.runtime, _this.runtime) || other.runtime == _this.runtime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeConfig;
  return Object.hash(runtimeType,_this.schemaVersion,_this.environment,_this.client,_this.runtime);
}

@override
String toString() {
  final _this = this as RuntimeConfig;
  return 'RuntimeConfig(schemaVersion: ${_this.schemaVersion}, environment: ${_this.environment}, client: ${_this.client}, runtime: ${_this.runtime})';
}


}

/// @nodoc
abstract mixin class $RuntimeConfigCopyWith<$Res>  {
  factory $RuntimeConfigCopyWith(RuntimeConfig value, $Res Function(RuntimeConfig) _then) = _$RuntimeConfigCopyWithImpl;
@useResult
$Res call({
 String schemaVersion, EnvironmentName environment, ClientInfo client, RuntimeSection runtime
});


$ClientInfoCopyWith<$Res> get client;$RuntimeSectionCopyWith<$Res> get runtime;

}
/// @nodoc
class _$RuntimeConfigCopyWithImpl<$Res>
    implements $RuntimeConfigCopyWith<$Res> {
  _$RuntimeConfigCopyWithImpl(this._self, this._then);

  final RuntimeConfig _self;
  final $Res Function(RuntimeConfig) _then;

/// Create a copy of RuntimeConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? environment = null,Object? client = null,Object? runtime = null,}) {
  return _then(RuntimeConfig(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as String,environment: null == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as EnvironmentName,client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientInfo,runtime: null == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as RuntimeSection,
  ));
}
/// Create a copy of RuntimeConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientInfoCopyWith<$Res> get client {
  
  return $ClientInfoCopyWith<$Res>(_self.client, (value) {
    return _then(_self.copyWith(client: value));
  });
}/// Create a copy of RuntimeConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeSectionCopyWith<$Res> get runtime {
  
  return $RuntimeSectionCopyWith<$Res>(_self.runtime, (value) {
    return _then(_self.copyWith(runtime: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuntimeConfig].
extension RuntimeConfigPatterns on RuntimeConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeConfig value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeConfig value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String schemaVersion,  EnvironmentName environment,  ClientInfo client,  RuntimeSection runtime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeConfig() when $default != null:
return $default(_that.schemaVersion,_that.environment,_that.client,_that.runtime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String schemaVersion,  EnvironmentName environment,  ClientInfo client,  RuntimeSection runtime)  $default,) {final _that = this;
switch (_that) {
case _RuntimeConfig():
return $default(_that.schemaVersion,_that.environment,_that.client,_that.runtime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String schemaVersion,  EnvironmentName environment,  ClientInfo client,  RuntimeSection runtime)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeConfig() when $default != null:
return $default(_that.schemaVersion,_that.environment,_that.client,_that.runtime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeConfig implements RuntimeConfig {
  const _RuntimeConfig({required this.schemaVersion, required this.environment, required this.client, required this.runtime});
  factory _RuntimeConfig.fromJson(Map<String, dynamic> json) => _$RuntimeConfigFromJson(json);

@override final  String schemaVersion;
@override final  EnvironmentName environment;
@override final  ClientInfo client;
@override final  RuntimeSection runtime;

/// Create a copy of RuntimeConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeConfigCopyWith<_RuntimeConfig> get copyWith => __$RuntimeConfigCopyWithImpl<_RuntimeConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeConfig&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.environment, environment) || other.environment == environment)&&(identical(other.client, client) || other.client == client)&&(identical(other.runtime, runtime) || other.runtime == runtime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,environment,client,runtime);
}

@override
String toString() {
    return 'RuntimeConfig(schemaVersion: $schemaVersion, environment: $environment, client: $client, runtime: $runtime)';
}


}

/// @nodoc
abstract mixin class _$RuntimeConfigCopyWith<$Res> implements $RuntimeConfigCopyWith<$Res> {
  factory _$RuntimeConfigCopyWith(_RuntimeConfig value, $Res Function(_RuntimeConfig) _then) = __$RuntimeConfigCopyWithImpl;
@override @useResult
$Res call({
 String schemaVersion, EnvironmentName environment, ClientInfo client, RuntimeSection runtime
});


@override $ClientInfoCopyWith<$Res> get client;@override $RuntimeSectionCopyWith<$Res> get runtime;

}
/// @nodoc
class __$RuntimeConfigCopyWithImpl<$Res>
    implements _$RuntimeConfigCopyWith<$Res> {
  __$RuntimeConfigCopyWithImpl(this._self, this._then);

  final _RuntimeConfig _self;
  final $Res Function(_RuntimeConfig) _then;

/// Create a copy of RuntimeConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? environment = null,Object? client = null,Object? runtime = null,}) {
  return _then(_RuntimeConfig(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as String,environment: null == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as EnvironmentName,client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as ClientInfo,runtime: null == runtime ? _self.runtime : runtime // ignore: cast_nullable_to_non_nullable
as RuntimeSection,
  ));
}

/// Create a copy of RuntimeConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClientInfoCopyWith<$Res> get client {
  
  return $ClientInfoCopyWith<$Res>(_self.client, (value) {
    return _then(_self.copyWith(client: value));
  });
}/// Create a copy of RuntimeConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeSectionCopyWith<$Res> get runtime {
  
  return $RuntimeSectionCopyWith<$Res>(_self.runtime, (value) {
    return _then(_self.copyWith(runtime: value));
  });
}
}


/// @nodoc
mixin _$RuntimeSection {

 ApiSettings get api; RuntimeBranding get branding; LocalizationConfig get localization; RuntimeAuth get auth; RuntimeFeatures get features; NavigationConfig get navigation; RuntimeWorkflows get workflows; LegalLinks get links;
/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeSectionCopyWith<RuntimeSection> get copyWith => _$RuntimeSectionCopyWithImpl<RuntimeSection>(this as RuntimeSection, _$identity);

  /// Serializes this RuntimeSection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeSection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeSection&&(identical(other.api, _this.api) || other.api == _this.api)&&(identical(other.branding, _this.branding) || other.branding == _this.branding)&&(identical(other.localization, _this.localization) || other.localization == _this.localization)&&(identical(other.auth, _this.auth) || other.auth == _this.auth)&&(identical(other.features, _this.features) || other.features == _this.features)&&(identical(other.navigation, _this.navigation) || other.navigation == _this.navigation)&&(identical(other.workflows, _this.workflows) || other.workflows == _this.workflows)&&(identical(other.links, _this.links) || other.links == _this.links));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeSection;
  return Object.hash(runtimeType,_this.api,_this.branding,_this.localization,_this.auth,_this.features,_this.navigation,_this.workflows,_this.links);
}

@override
String toString() {
  final _this = this as RuntimeSection;
  return 'RuntimeSection(api: ${_this.api}, branding: ${_this.branding}, localization: ${_this.localization}, auth: ${_this.auth}, features: ${_this.features}, navigation: ${_this.navigation}, workflows: ${_this.workflows}, links: ${_this.links})';
}


}

/// @nodoc
abstract mixin class $RuntimeSectionCopyWith<$Res>  {
  factory $RuntimeSectionCopyWith(RuntimeSection value, $Res Function(RuntimeSection) _then) = _$RuntimeSectionCopyWithImpl;
@useResult
$Res call({
 ApiSettings api, RuntimeBranding branding, LocalizationConfig localization, RuntimeAuth auth, RuntimeFeatures features, NavigationConfig navigation, RuntimeWorkflows workflows, LegalLinks links
});


$ApiSettingsCopyWith<$Res> get api;$RuntimeBrandingCopyWith<$Res> get branding;$LocalizationConfigCopyWith<$Res> get localization;$RuntimeAuthCopyWith<$Res> get auth;$RuntimeFeaturesCopyWith<$Res> get features;$NavigationConfigCopyWith<$Res> get navigation;$RuntimeWorkflowsCopyWith<$Res> get workflows;$LegalLinksCopyWith<$Res> get links;

}
/// @nodoc
class _$RuntimeSectionCopyWithImpl<$Res>
    implements $RuntimeSectionCopyWith<$Res> {
  _$RuntimeSectionCopyWithImpl(this._self, this._then);

  final RuntimeSection _self;
  final $Res Function(RuntimeSection) _then;

/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? api = null,Object? branding = null,Object? localization = null,Object? auth = null,Object? features = null,Object? navigation = null,Object? workflows = null,Object? links = null,}) {
  return _then(RuntimeSection(
api: null == api ? _self.api : api // ignore: cast_nullable_to_non_nullable
as ApiSettings,branding: null == branding ? _self.branding : branding // ignore: cast_nullable_to_non_nullable
as RuntimeBranding,localization: null == localization ? _self.localization : localization // ignore: cast_nullable_to_non_nullable
as LocalizationConfig,auth: null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as RuntimeAuth,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as RuntimeFeatures,navigation: null == navigation ? _self.navigation : navigation // ignore: cast_nullable_to_non_nullable
as NavigationConfig,workflows: null == workflows ? _self.workflows : workflows // ignore: cast_nullable_to_non_nullable
as RuntimeWorkflows,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as LegalLinks,
  ));
}
/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiSettingsCopyWith<$Res> get api {
  
  return $ApiSettingsCopyWith<$Res>(_self.api, (value) {
    return _then(_self.copyWith(api: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeBrandingCopyWith<$Res> get branding {
  
  return $RuntimeBrandingCopyWith<$Res>(_self.branding, (value) {
    return _then(_self.copyWith(branding: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizationConfigCopyWith<$Res> get localization {
  
  return $LocalizationConfigCopyWith<$Res>(_self.localization, (value) {
    return _then(_self.copyWith(localization: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeAuthCopyWith<$Res> get auth {
  
  return $RuntimeAuthCopyWith<$Res>(_self.auth, (value) {
    return _then(_self.copyWith(auth: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeFeaturesCopyWith<$Res> get features {
  
  return $RuntimeFeaturesCopyWith<$Res>(_self.features, (value) {
    return _then(_self.copyWith(features: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NavigationConfigCopyWith<$Res> get navigation {
  
  return $NavigationConfigCopyWith<$Res>(_self.navigation, (value) {
    return _then(_self.copyWith(navigation: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeWorkflowsCopyWith<$Res> get workflows {
  
  return $RuntimeWorkflowsCopyWith<$Res>(_self.workflows, (value) {
    return _then(_self.copyWith(workflows: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LegalLinksCopyWith<$Res> get links {
  
  return $LegalLinksCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuntimeSection].
extension RuntimeSectionPatterns on RuntimeSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeSection value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeSection value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApiSettings api,  RuntimeBranding branding,  LocalizationConfig localization,  RuntimeAuth auth,  RuntimeFeatures features,  NavigationConfig navigation,  RuntimeWorkflows workflows,  LegalLinks links)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeSection() when $default != null:
return $default(_that.api,_that.branding,_that.localization,_that.auth,_that.features,_that.navigation,_that.workflows,_that.links);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApiSettings api,  RuntimeBranding branding,  LocalizationConfig localization,  RuntimeAuth auth,  RuntimeFeatures features,  NavigationConfig navigation,  RuntimeWorkflows workflows,  LegalLinks links)  $default,) {final _that = this;
switch (_that) {
case _RuntimeSection():
return $default(_that.api,_that.branding,_that.localization,_that.auth,_that.features,_that.navigation,_that.workflows,_that.links);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApiSettings api,  RuntimeBranding branding,  LocalizationConfig localization,  RuntimeAuth auth,  RuntimeFeatures features,  NavigationConfig navigation,  RuntimeWorkflows workflows,  LegalLinks links)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeSection() when $default != null:
return $default(_that.api,_that.branding,_that.localization,_that.auth,_that.features,_that.navigation,_that.workflows,_that.links);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeSection implements RuntimeSection {
  const _RuntimeSection({required this.api, required this.branding, required this.localization, required this.auth, required this.features, required this.navigation, required this.workflows, required this.links});
  factory _RuntimeSection.fromJson(Map<String, dynamic> json) => _$RuntimeSectionFromJson(json);

@override final  ApiSettings api;
@override final  RuntimeBranding branding;
@override final  LocalizationConfig localization;
@override final  RuntimeAuth auth;
@override final  RuntimeFeatures features;
@override final  NavigationConfig navigation;
@override final  RuntimeWorkflows workflows;
@override final  LegalLinks links;

/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeSectionCopyWith<_RuntimeSection> get copyWith => __$RuntimeSectionCopyWithImpl<_RuntimeSection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeSectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeSection&&(identical(other.api, api) || other.api == api)&&(identical(other.branding, branding) || other.branding == branding)&&(identical(other.localization, localization) || other.localization == localization)&&(identical(other.auth, auth) || other.auth == auth)&&(identical(other.features, features) || other.features == features)&&(identical(other.navigation, navigation) || other.navigation == navigation)&&(identical(other.workflows, workflows) || other.workflows == workflows)&&(identical(other.links, links) || other.links == links));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,api,branding,localization,auth,features,navigation,workflows,links);
}

@override
String toString() {
    return 'RuntimeSection(api: $api, branding: $branding, localization: $localization, auth: $auth, features: $features, navigation: $navigation, workflows: $workflows, links: $links)';
}


}

/// @nodoc
abstract mixin class _$RuntimeSectionCopyWith<$Res> implements $RuntimeSectionCopyWith<$Res> {
  factory _$RuntimeSectionCopyWith(_RuntimeSection value, $Res Function(_RuntimeSection) _then) = __$RuntimeSectionCopyWithImpl;
@override @useResult
$Res call({
 ApiSettings api, RuntimeBranding branding, LocalizationConfig localization, RuntimeAuth auth, RuntimeFeatures features, NavigationConfig navigation, RuntimeWorkflows workflows, LegalLinks links
});


@override $ApiSettingsCopyWith<$Res> get api;@override $RuntimeBrandingCopyWith<$Res> get branding;@override $LocalizationConfigCopyWith<$Res> get localization;@override $RuntimeAuthCopyWith<$Res> get auth;@override $RuntimeFeaturesCopyWith<$Res> get features;@override $NavigationConfigCopyWith<$Res> get navigation;@override $RuntimeWorkflowsCopyWith<$Res> get workflows;@override $LegalLinksCopyWith<$Res> get links;

}
/// @nodoc
class __$RuntimeSectionCopyWithImpl<$Res>
    implements _$RuntimeSectionCopyWith<$Res> {
  __$RuntimeSectionCopyWithImpl(this._self, this._then);

  final _RuntimeSection _self;
  final $Res Function(_RuntimeSection) _then;

/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? api = null,Object? branding = null,Object? localization = null,Object? auth = null,Object? features = null,Object? navigation = null,Object? workflows = null,Object? links = null,}) {
  return _then(_RuntimeSection(
api: null == api ? _self.api : api // ignore: cast_nullable_to_non_nullable
as ApiSettings,branding: null == branding ? _self.branding : branding // ignore: cast_nullable_to_non_nullable
as RuntimeBranding,localization: null == localization ? _self.localization : localization // ignore: cast_nullable_to_non_nullable
as LocalizationConfig,auth: null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as RuntimeAuth,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as RuntimeFeatures,navigation: null == navigation ? _self.navigation : navigation // ignore: cast_nullable_to_non_nullable
as NavigationConfig,workflows: null == workflows ? _self.workflows : workflows // ignore: cast_nullable_to_non_nullable
as RuntimeWorkflows,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as LegalLinks,
  ));
}

/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ApiSettingsCopyWith<$Res> get api {
  
  return $ApiSettingsCopyWith<$Res>(_self.api, (value) {
    return _then(_self.copyWith(api: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeBrandingCopyWith<$Res> get branding {
  
  return $RuntimeBrandingCopyWith<$Res>(_self.branding, (value) {
    return _then(_self.copyWith(branding: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizationConfigCopyWith<$Res> get localization {
  
  return $LocalizationConfigCopyWith<$Res>(_self.localization, (value) {
    return _then(_self.copyWith(localization: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeAuthCopyWith<$Res> get auth {
  
  return $RuntimeAuthCopyWith<$Res>(_self.auth, (value) {
    return _then(_self.copyWith(auth: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeFeaturesCopyWith<$Res> get features {
  
  return $RuntimeFeaturesCopyWith<$Res>(_self.features, (value) {
    return _then(_self.copyWith(features: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NavigationConfigCopyWith<$Res> get navigation {
  
  return $NavigationConfigCopyWith<$Res>(_self.navigation, (value) {
    return _then(_self.copyWith(navigation: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeWorkflowsCopyWith<$Res> get workflows {
  
  return $RuntimeWorkflowsCopyWith<$Res>(_self.workflows, (value) {
    return _then(_self.copyWith(workflows: value));
  });
}/// Create a copy of RuntimeSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LegalLinksCopyWith<$Res> get links {
  
  return $LegalLinksCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}
}


/// @nodoc
mixin _$ApiSettings {

 DataSourceMode get dataSource;/// Present exactly when at least one module uses the API.
 String? get baseUrl;/// The overrides as declared, in [ApiModule] order; empty when none.
 Map<ApiModule, DataSourceMode> get dataSourceOverrides;
/// Create a copy of ApiSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiSettingsCopyWith<ApiSettings> get copyWith => _$ApiSettingsCopyWithImpl<ApiSettings>(this as ApiSettings, _$identity);

  /// Serializes this ApiSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ApiSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiSettings&&(identical(other.dataSource, _this.dataSource) || other.dataSource == _this.dataSource)&&(identical(other.baseUrl, _this.baseUrl) || other.baseUrl == _this.baseUrl)&&const DeepCollectionEquality().equals(other.dataSourceOverrides, _this.dataSourceOverrides));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ApiSettings;
  return Object.hash(runtimeType,_this.dataSource,_this.baseUrl,const DeepCollectionEquality().hash(_this.dataSourceOverrides));
}

@override
String toString() {
  final _this = this as ApiSettings;
  return 'ApiSettings(dataSource: ${_this.dataSource}, baseUrl: ${_this.baseUrl}, dataSourceOverrides: ${_this.dataSourceOverrides})';
}


}

/// @nodoc
abstract mixin class $ApiSettingsCopyWith<$Res>  {
  factory $ApiSettingsCopyWith(ApiSettings value, $Res Function(ApiSettings) _then) = _$ApiSettingsCopyWithImpl;
@useResult
$Res call({
 DataSourceMode dataSource, String? baseUrl, Map<ApiModule, DataSourceMode> dataSourceOverrides
});




}
/// @nodoc
class _$ApiSettingsCopyWithImpl<$Res>
    implements $ApiSettingsCopyWith<$Res> {
  _$ApiSettingsCopyWithImpl(this._self, this._then);

  final ApiSettings _self;
  final $Res Function(ApiSettings) _then;

/// Create a copy of ApiSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dataSource = null,Object? baseUrl = freezed,Object? dataSourceOverrides = null,}) {
  return _then(ApiSettings(
dataSource: null == dataSource ? _self.dataSource : dataSource // ignore: cast_nullable_to_non_nullable
as DataSourceMode,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,dataSourceOverrides: null == dataSourceOverrides ? _self.dataSourceOverrides : dataSourceOverrides // ignore: cast_nullable_to_non_nullable
as Map<ApiModule, DataSourceMode>,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiSettings].
extension ApiSettingsPatterns on ApiSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiSettings value)  $default,){
final _that = this;
switch (_that) {
case _ApiSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiSettings value)?  $default,){
final _that = this;
switch (_that) {
case _ApiSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DataSourceMode dataSource,  String? baseUrl,  Map<ApiModule, DataSourceMode> dataSourceOverrides)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiSettings() when $default != null:
return $default(_that.dataSource,_that.baseUrl,_that.dataSourceOverrides);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DataSourceMode dataSource,  String? baseUrl,  Map<ApiModule, DataSourceMode> dataSourceOverrides)  $default,) {final _that = this;
switch (_that) {
case _ApiSettings():
return $default(_that.dataSource,_that.baseUrl,_that.dataSourceOverrides);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DataSourceMode dataSource,  String? baseUrl,  Map<ApiModule, DataSourceMode> dataSourceOverrides)?  $default,) {final _that = this;
switch (_that) {
case _ApiSettings() when $default != null:
return $default(_that.dataSource,_that.baseUrl,_that.dataSourceOverrides);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiSettings extends ApiSettings {
  const _ApiSettings({required this.dataSource, this.baseUrl, required  Map<ApiModule, DataSourceMode> dataSourceOverrides}): _dataSourceOverrides = dataSourceOverrides,super._();
  factory _ApiSettings.fromJson(Map<String, dynamic> json) => _$ApiSettingsFromJson(json);

@override final  DataSourceMode dataSource;
/// Present exactly when at least one module uses the API.
@override final  String? baseUrl;
/// The overrides as declared, in [ApiModule] order; empty when none.
 final  Map<ApiModule, DataSourceMode> _dataSourceOverrides;
/// The overrides as declared, in [ApiModule] order; empty when none.
@override Map<ApiModule, DataSourceMode> get dataSourceOverrides {
  if (_dataSourceOverrides is EqualUnmodifiableMapView) return _dataSourceOverrides;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dataSourceOverrides);
}


/// Create a copy of ApiSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiSettingsCopyWith<_ApiSettings> get copyWith => __$ApiSettingsCopyWithImpl<_ApiSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiSettings&&(identical(other.dataSource, dataSource) || other.dataSource == dataSource)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&const DeepCollectionEquality().equals(other.dataSourceOverrides, _dataSourceOverrides));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dataSource,baseUrl,const DeepCollectionEquality().hash(_dataSourceOverrides));
}

@override
String toString() {
    return 'ApiSettings(dataSource: $dataSource, baseUrl: $baseUrl, dataSourceOverrides: $dataSourceOverrides)';
}


}

/// @nodoc
abstract mixin class _$ApiSettingsCopyWith<$Res> implements $ApiSettingsCopyWith<$Res> {
  factory _$ApiSettingsCopyWith(_ApiSettings value, $Res Function(_ApiSettings) _then) = __$ApiSettingsCopyWithImpl;
@override @useResult
$Res call({
 DataSourceMode dataSource, String? baseUrl, Map<ApiModule, DataSourceMode> dataSourceOverrides
});




}
/// @nodoc
class __$ApiSettingsCopyWithImpl<$Res>
    implements _$ApiSettingsCopyWith<$Res> {
  __$ApiSettingsCopyWithImpl(this._self, this._then);

  final _ApiSettings _self;
  final $Res Function(_ApiSettings) _then;

/// Create a copy of ApiSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dataSource = null,Object? baseUrl = freezed,Object? dataSourceOverrides = null,}) {
  return _then(_ApiSettings(
dataSource: null == dataSource ? _self.dataSource : dataSource // ignore: cast_nullable_to_non_nullable
as DataSourceMode,baseUrl: freezed == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String?,dataSourceOverrides: null == dataSourceOverrides ? _self._dataSourceOverrides : dataSourceOverrides // ignore: cast_nullable_to_non_nullable
as Map<ApiModule, DataSourceMode>,
  ));
}


}


/// @nodoc
mixin _$RuntimeBranding {

/// As declared: missing roles are derived by the design system (D7).
 BrandColors get colors; RuntimeLogo get logo; RuntimeTypography get typography; RuntimeShape get shape;
/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeBrandingCopyWith<RuntimeBranding> get copyWith => _$RuntimeBrandingCopyWithImpl<RuntimeBranding>(this as RuntimeBranding, _$identity);

  /// Serializes this RuntimeBranding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeBranding;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeBranding&&(identical(other.colors, _this.colors) || other.colors == _this.colors)&&(identical(other.logo, _this.logo) || other.logo == _this.logo)&&(identical(other.typography, _this.typography) || other.typography == _this.typography)&&(identical(other.shape, _this.shape) || other.shape == _this.shape));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeBranding;
  return Object.hash(runtimeType,_this.colors,_this.logo,_this.typography,_this.shape);
}

@override
String toString() {
  final _this = this as RuntimeBranding;
  return 'RuntimeBranding(colors: ${_this.colors}, logo: ${_this.logo}, typography: ${_this.typography}, shape: ${_this.shape})';
}


}

/// @nodoc
abstract mixin class $RuntimeBrandingCopyWith<$Res>  {
  factory $RuntimeBrandingCopyWith(RuntimeBranding value, $Res Function(RuntimeBranding) _then) = _$RuntimeBrandingCopyWithImpl;
@useResult
$Res call({
 BrandColors colors, RuntimeLogo logo, RuntimeTypography typography, RuntimeShape shape
});


$BrandColorsCopyWith<$Res> get colors;$RuntimeLogoCopyWith<$Res> get logo;$RuntimeTypographyCopyWith<$Res> get typography;$RuntimeShapeCopyWith<$Res> get shape;

}
/// @nodoc
class _$RuntimeBrandingCopyWithImpl<$Res>
    implements $RuntimeBrandingCopyWith<$Res> {
  _$RuntimeBrandingCopyWithImpl(this._self, this._then);

  final RuntimeBranding _self;
  final $Res Function(RuntimeBranding) _then;

/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? colors = null,Object? logo = null,Object? typography = null,Object? shape = null,}) {
  return _then(RuntimeBranding(
colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as BrandColors,logo: null == logo ? _self.logo : logo // ignore: cast_nullable_to_non_nullable
as RuntimeLogo,typography: null == typography ? _self.typography : typography // ignore: cast_nullable_to_non_nullable
as RuntimeTypography,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as RuntimeShape,
  ));
}
/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandColorsCopyWith<$Res> get colors {
  
  return $BrandColorsCopyWith<$Res>(_self.colors, (value) {
    return _then(_self.copyWith(colors: value));
  });
}/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeLogoCopyWith<$Res> get logo {
  
  return $RuntimeLogoCopyWith<$Res>(_self.logo, (value) {
    return _then(_self.copyWith(logo: value));
  });
}/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeTypographyCopyWith<$Res> get typography {
  
  return $RuntimeTypographyCopyWith<$Res>(_self.typography, (value) {
    return _then(_self.copyWith(typography: value));
  });
}/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeShapeCopyWith<$Res> get shape {
  
  return $RuntimeShapeCopyWith<$Res>(_self.shape, (value) {
    return _then(_self.copyWith(shape: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuntimeBranding].
extension RuntimeBrandingPatterns on RuntimeBranding {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeBranding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeBranding() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeBranding value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeBranding():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeBranding value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeBranding() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BrandColors colors,  RuntimeLogo logo,  RuntimeTypography typography,  RuntimeShape shape)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeBranding() when $default != null:
return $default(_that.colors,_that.logo,_that.typography,_that.shape);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BrandColors colors,  RuntimeLogo logo,  RuntimeTypography typography,  RuntimeShape shape)  $default,) {final _that = this;
switch (_that) {
case _RuntimeBranding():
return $default(_that.colors,_that.logo,_that.typography,_that.shape);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BrandColors colors,  RuntimeLogo logo,  RuntimeTypography typography,  RuntimeShape shape)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeBranding() when $default != null:
return $default(_that.colors,_that.logo,_that.typography,_that.shape);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeBranding implements RuntimeBranding {
  const _RuntimeBranding({required this.colors, required this.logo, required this.typography, required this.shape});
  factory _RuntimeBranding.fromJson(Map<String, dynamic> json) => _$RuntimeBrandingFromJson(json);

/// As declared: missing roles are derived by the design system (D7).
@override final  BrandColors colors;
@override final  RuntimeLogo logo;
@override final  RuntimeTypography typography;
@override final  RuntimeShape shape;

/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeBrandingCopyWith<_RuntimeBranding> get copyWith => __$RuntimeBrandingCopyWithImpl<_RuntimeBranding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeBrandingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeBranding&&(identical(other.colors, colors) || other.colors == colors)&&(identical(other.logo, logo) || other.logo == logo)&&(identical(other.typography, typography) || other.typography == typography)&&(identical(other.shape, shape) || other.shape == shape));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,colors,logo,typography,shape);
}

@override
String toString() {
    return 'RuntimeBranding(colors: $colors, logo: $logo, typography: $typography, shape: $shape)';
}


}

/// @nodoc
abstract mixin class _$RuntimeBrandingCopyWith<$Res> implements $RuntimeBrandingCopyWith<$Res> {
  factory _$RuntimeBrandingCopyWith(_RuntimeBranding value, $Res Function(_RuntimeBranding) _then) = __$RuntimeBrandingCopyWithImpl;
@override @useResult
$Res call({
 BrandColors colors, RuntimeLogo logo, RuntimeTypography typography, RuntimeShape shape
});


@override $BrandColorsCopyWith<$Res> get colors;@override $RuntimeLogoCopyWith<$Res> get logo;@override $RuntimeTypographyCopyWith<$Res> get typography;@override $RuntimeShapeCopyWith<$Res> get shape;

}
/// @nodoc
class __$RuntimeBrandingCopyWithImpl<$Res>
    implements _$RuntimeBrandingCopyWith<$Res> {
  __$RuntimeBrandingCopyWithImpl(this._self, this._then);

  final _RuntimeBranding _self;
  final $Res Function(_RuntimeBranding) _then;

/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? colors = null,Object? logo = null,Object? typography = null,Object? shape = null,}) {
  return _then(_RuntimeBranding(
colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as BrandColors,logo: null == logo ? _self.logo : logo // ignore: cast_nullable_to_non_nullable
as RuntimeLogo,typography: null == typography ? _self.typography : typography // ignore: cast_nullable_to_non_nullable
as RuntimeTypography,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as RuntimeShape,
  ));
}

/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandColorsCopyWith<$Res> get colors {
  
  return $BrandColorsCopyWith<$Res>(_self.colors, (value) {
    return _then(_self.copyWith(colors: value));
  });
}/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeLogoCopyWith<$Res> get logo {
  
  return $RuntimeLogoCopyWith<$Res>(_self.logo, (value) {
    return _then(_self.copyWith(logo: value));
  });
}/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeTypographyCopyWith<$Res> get typography {
  
  return $RuntimeTypographyCopyWith<$Res>(_self.typography, (value) {
    return _then(_self.copyWith(typography: value));
  });
}/// Create a copy of RuntimeBranding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeShapeCopyWith<$Res> get shape {
  
  return $RuntimeShapeCopyWith<$Res>(_self.shape, (value) {
    return _then(_self.copyWith(shape: value));
  });
}
}


/// @nodoc
mixin _$RuntimeLogo {

 String get primary; String get onPrimary;
/// Create a copy of RuntimeLogo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeLogoCopyWith<RuntimeLogo> get copyWith => _$RuntimeLogoCopyWithImpl<RuntimeLogo>(this as RuntimeLogo, _$identity);

  /// Serializes this RuntimeLogo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeLogo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeLogo&&(identical(other.primary, _this.primary) || other.primary == _this.primary)&&(identical(other.onPrimary, _this.onPrimary) || other.onPrimary == _this.onPrimary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeLogo;
  return Object.hash(runtimeType,_this.primary,_this.onPrimary);
}

@override
String toString() {
  final _this = this as RuntimeLogo;
  return 'RuntimeLogo(primary: ${_this.primary}, onPrimary: ${_this.onPrimary})';
}


}

/// @nodoc
abstract mixin class $RuntimeLogoCopyWith<$Res>  {
  factory $RuntimeLogoCopyWith(RuntimeLogo value, $Res Function(RuntimeLogo) _then) = _$RuntimeLogoCopyWithImpl;
@useResult
$Res call({
 String primary, String onPrimary
});




}
/// @nodoc
class _$RuntimeLogoCopyWithImpl<$Res>
    implements $RuntimeLogoCopyWith<$Res> {
  _$RuntimeLogoCopyWithImpl(this._self, this._then);

  final RuntimeLogo _self;
  final $Res Function(RuntimeLogo) _then;

/// Create a copy of RuntimeLogo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? primary = null,Object? onPrimary = null,}) {
  return _then(RuntimeLogo(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as String,onPrimary: null == onPrimary ? _self.onPrimary : onPrimary // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RuntimeLogo].
extension RuntimeLogoPatterns on RuntimeLogo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeLogo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeLogo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeLogo value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeLogo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeLogo value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeLogo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String primary,  String onPrimary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeLogo() when $default != null:
return $default(_that.primary,_that.onPrimary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String primary,  String onPrimary)  $default,) {final _that = this;
switch (_that) {
case _RuntimeLogo():
return $default(_that.primary,_that.onPrimary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String primary,  String onPrimary)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeLogo() when $default != null:
return $default(_that.primary,_that.onPrimary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeLogo implements RuntimeLogo {
  const _RuntimeLogo({required this.primary, required this.onPrimary});
  factory _RuntimeLogo.fromJson(Map<String, dynamic> json) => _$RuntimeLogoFromJson(json);

@override final  String primary;
@override final  String onPrimary;

/// Create a copy of RuntimeLogo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeLogoCopyWith<_RuntimeLogo> get copyWith => __$RuntimeLogoCopyWithImpl<_RuntimeLogo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeLogoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeLogo&&(identical(other.primary, primary) || other.primary == primary)&&(identical(other.onPrimary, onPrimary) || other.onPrimary == onPrimary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,primary,onPrimary);
}

@override
String toString() {
    return 'RuntimeLogo(primary: $primary, onPrimary: $onPrimary)';
}


}

/// @nodoc
abstract mixin class _$RuntimeLogoCopyWith<$Res> implements $RuntimeLogoCopyWith<$Res> {
  factory _$RuntimeLogoCopyWith(_RuntimeLogo value, $Res Function(_RuntimeLogo) _then) = __$RuntimeLogoCopyWithImpl;
@override @useResult
$Res call({
 String primary, String onPrimary
});




}
/// @nodoc
class __$RuntimeLogoCopyWithImpl<$Res>
    implements _$RuntimeLogoCopyWith<$Res> {
  __$RuntimeLogoCopyWithImpl(this._self, this._then);

  final _RuntimeLogo _self;
  final $Res Function(_RuntimeLogo) _then;

/// Create a copy of RuntimeLogo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? primary = null,Object? onPrimary = null,}) {
  return _then(_RuntimeLogo(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as String,onPrimary: null == onPrimary ? _self.onPrimary : onPrimary // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RuntimeTypography {

/// Absent: the platform font is used.
 String? get fontFamily; List<BrandFont> get fonts; TypeScale get scale;
/// Create a copy of RuntimeTypography
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeTypographyCopyWith<RuntimeTypography> get copyWith => _$RuntimeTypographyCopyWithImpl<RuntimeTypography>(this as RuntimeTypography, _$identity);

  /// Serializes this RuntimeTypography to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeTypography;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeTypography&&(identical(other.fontFamily, _this.fontFamily) || other.fontFamily == _this.fontFamily)&&const DeepCollectionEquality().equals(other.fonts, _this.fonts)&&(identical(other.scale, _this.scale) || other.scale == _this.scale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeTypography;
  return Object.hash(runtimeType,_this.fontFamily,const DeepCollectionEquality().hash(_this.fonts),_this.scale);
}

@override
String toString() {
  final _this = this as RuntimeTypography;
  return 'RuntimeTypography(fontFamily: ${_this.fontFamily}, fonts: ${_this.fonts}, scale: ${_this.scale})';
}


}

/// @nodoc
abstract mixin class $RuntimeTypographyCopyWith<$Res>  {
  factory $RuntimeTypographyCopyWith(RuntimeTypography value, $Res Function(RuntimeTypography) _then) = _$RuntimeTypographyCopyWithImpl;
@useResult
$Res call({
 String? fontFamily, List<BrandFont> fonts, TypeScale scale
});




}
/// @nodoc
class _$RuntimeTypographyCopyWithImpl<$Res>
    implements $RuntimeTypographyCopyWith<$Res> {
  _$RuntimeTypographyCopyWithImpl(this._self, this._then);

  final RuntimeTypography _self;
  final $Res Function(RuntimeTypography) _then;

/// Create a copy of RuntimeTypography
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fontFamily = freezed,Object? fonts = null,Object? scale = null,}) {
  return _then(RuntimeTypography(
fontFamily: freezed == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as String?,fonts: null == fonts ? _self.fonts : fonts // ignore: cast_nullable_to_non_nullable
as List<BrandFont>,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as TypeScale,
  ));
}

}


/// Adds pattern-matching-related methods to [RuntimeTypography].
extension RuntimeTypographyPatterns on RuntimeTypography {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeTypography value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeTypography() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeTypography value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeTypography():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeTypography value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeTypography() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? fontFamily,  List<BrandFont> fonts,  TypeScale scale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeTypography() when $default != null:
return $default(_that.fontFamily,_that.fonts,_that.scale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? fontFamily,  List<BrandFont> fonts,  TypeScale scale)  $default,) {final _that = this;
switch (_that) {
case _RuntimeTypography():
return $default(_that.fontFamily,_that.fonts,_that.scale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? fontFamily,  List<BrandFont> fonts,  TypeScale scale)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeTypography() when $default != null:
return $default(_that.fontFamily,_that.fonts,_that.scale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeTypography implements RuntimeTypography {
  const _RuntimeTypography({this.fontFamily, required  List<BrandFont> fonts, required this.scale}): _fonts = fonts;
  factory _RuntimeTypography.fromJson(Map<String, dynamic> json) => _$RuntimeTypographyFromJson(json);

/// Absent: the platform font is used.
@override final  String? fontFamily;
 final  List<BrandFont> _fonts;
@override List<BrandFont> get fonts {
  if (_fonts is EqualUnmodifiableListView) return _fonts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fonts);
}

@override final  TypeScale scale;

/// Create a copy of RuntimeTypography
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeTypographyCopyWith<_RuntimeTypography> get copyWith => __$RuntimeTypographyCopyWithImpl<_RuntimeTypography>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeTypographyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeTypography&&(identical(other.fontFamily, fontFamily) || other.fontFamily == fontFamily)&&const DeepCollectionEquality().equals(other.fonts, _fonts)&&(identical(other.scale, scale) || other.scale == scale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fontFamily,const DeepCollectionEquality().hash(_fonts),scale);
}

@override
String toString() {
    return 'RuntimeTypography(fontFamily: $fontFamily, fonts: $fonts, scale: $scale)';
}


}

/// @nodoc
abstract mixin class _$RuntimeTypographyCopyWith<$Res> implements $RuntimeTypographyCopyWith<$Res> {
  factory _$RuntimeTypographyCopyWith(_RuntimeTypography value, $Res Function(_RuntimeTypography) _then) = __$RuntimeTypographyCopyWithImpl;
@override @useResult
$Res call({
 String? fontFamily, List<BrandFont> fonts, TypeScale scale
});




}
/// @nodoc
class __$RuntimeTypographyCopyWithImpl<$Res>
    implements _$RuntimeTypographyCopyWith<$Res> {
  __$RuntimeTypographyCopyWithImpl(this._self, this._then);

  final _RuntimeTypography _self;
  final $Res Function(_RuntimeTypography) _then;

/// Create a copy of RuntimeTypography
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fontFamily = freezed,Object? fonts = null,Object? scale = null,}) {
  return _then(_RuntimeTypography(
fontFamily: freezed == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as String?,fonts: null == fonts ? _self._fonts : fonts // ignore: cast_nullable_to_non_nullable
as List<BrandFont>,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as TypeScale,
  ));
}


}


/// @nodoc
mixin _$RuntimeShape {

 CornerRadius get cornerRadius;
/// Create a copy of RuntimeShape
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeShapeCopyWith<RuntimeShape> get copyWith => _$RuntimeShapeCopyWithImpl<RuntimeShape>(this as RuntimeShape, _$identity);

  /// Serializes this RuntimeShape to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeShape;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeShape&&(identical(other.cornerRadius, _this.cornerRadius) || other.cornerRadius == _this.cornerRadius));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeShape;
  return Object.hash(runtimeType,_this.cornerRadius);
}

@override
String toString() {
  final _this = this as RuntimeShape;
  return 'RuntimeShape(cornerRadius: ${_this.cornerRadius})';
}


}

/// @nodoc
abstract mixin class $RuntimeShapeCopyWith<$Res>  {
  factory $RuntimeShapeCopyWith(RuntimeShape value, $Res Function(RuntimeShape) _then) = _$RuntimeShapeCopyWithImpl;
@useResult
$Res call({
 CornerRadius cornerRadius
});




}
/// @nodoc
class _$RuntimeShapeCopyWithImpl<$Res>
    implements $RuntimeShapeCopyWith<$Res> {
  _$RuntimeShapeCopyWithImpl(this._self, this._then);

  final RuntimeShape _self;
  final $Res Function(RuntimeShape) _then;

/// Create a copy of RuntimeShape
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cornerRadius = null,}) {
  return _then(RuntimeShape(
cornerRadius: null == cornerRadius ? _self.cornerRadius : cornerRadius // ignore: cast_nullable_to_non_nullable
as CornerRadius,
  ));
}

}


/// Adds pattern-matching-related methods to [RuntimeShape].
extension RuntimeShapePatterns on RuntimeShape {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeShape value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeShape() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeShape value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeShape():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeShape value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeShape() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CornerRadius cornerRadius)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeShape() when $default != null:
return $default(_that.cornerRadius);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CornerRadius cornerRadius)  $default,) {final _that = this;
switch (_that) {
case _RuntimeShape():
return $default(_that.cornerRadius);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CornerRadius cornerRadius)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeShape() when $default != null:
return $default(_that.cornerRadius);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeShape implements RuntimeShape {
  const _RuntimeShape({required this.cornerRadius});
  factory _RuntimeShape.fromJson(Map<String, dynamic> json) => _$RuntimeShapeFromJson(json);

@override final  CornerRadius cornerRadius;

/// Create a copy of RuntimeShape
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeShapeCopyWith<_RuntimeShape> get copyWith => __$RuntimeShapeCopyWithImpl<_RuntimeShape>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeShapeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeShape&&(identical(other.cornerRadius, cornerRadius) || other.cornerRadius == cornerRadius));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cornerRadius);
}

@override
String toString() {
    return 'RuntimeShape(cornerRadius: $cornerRadius)';
}


}

/// @nodoc
abstract mixin class _$RuntimeShapeCopyWith<$Res> implements $RuntimeShapeCopyWith<$Res> {
  factory _$RuntimeShapeCopyWith(_RuntimeShape value, $Res Function(_RuntimeShape) _then) = __$RuntimeShapeCopyWithImpl;
@override @useResult
$Res call({
 CornerRadius cornerRadius
});




}
/// @nodoc
class __$RuntimeShapeCopyWithImpl<$Res>
    implements _$RuntimeShapeCopyWith<$Res> {
  __$RuntimeShapeCopyWithImpl(this._self, this._then);

  final _RuntimeShape _self;
  final $Res Function(_RuntimeShape) _then;

/// Create a copy of RuntimeShape
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cornerRadius = null,}) {
  return _then(_RuntimeShape(
cornerRadius: null == cornerRadius ? _self.cornerRadius : cornerRadius // ignore: cast_nullable_to_non_nullable
as CornerRadius,
  ));
}


}


/// @nodoc
mixin _$RuntimeAuth {

 List<Realm> get realms; bool get allowAnonymousBrowsing; RealmLabels? get realmLabels;
/// Create a copy of RuntimeAuth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeAuthCopyWith<RuntimeAuth> get copyWith => _$RuntimeAuthCopyWithImpl<RuntimeAuth>(this as RuntimeAuth, _$identity);

  /// Serializes this RuntimeAuth to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeAuth;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeAuth&&const DeepCollectionEquality().equals(other.realms, _this.realms)&&(identical(other.allowAnonymousBrowsing, _this.allowAnonymousBrowsing) || other.allowAnonymousBrowsing == _this.allowAnonymousBrowsing)&&(identical(other.realmLabels, _this.realmLabels) || other.realmLabels == _this.realmLabels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeAuth;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.realms),_this.allowAnonymousBrowsing,_this.realmLabels);
}

@override
String toString() {
  final _this = this as RuntimeAuth;
  return 'RuntimeAuth(realms: ${_this.realms}, allowAnonymousBrowsing: ${_this.allowAnonymousBrowsing}, realmLabels: ${_this.realmLabels})';
}


}

/// @nodoc
abstract mixin class $RuntimeAuthCopyWith<$Res>  {
  factory $RuntimeAuthCopyWith(RuntimeAuth value, $Res Function(RuntimeAuth) _then) = _$RuntimeAuthCopyWithImpl;
@useResult
$Res call({
 List<Realm> realms, bool allowAnonymousBrowsing, RealmLabels? realmLabels
});


$RealmLabelsCopyWith<$Res>? get realmLabels;

}
/// @nodoc
class _$RuntimeAuthCopyWithImpl<$Res>
    implements $RuntimeAuthCopyWith<$Res> {
  _$RuntimeAuthCopyWithImpl(this._self, this._then);

  final RuntimeAuth _self;
  final $Res Function(RuntimeAuth) _then;

/// Create a copy of RuntimeAuth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? realms = null,Object? allowAnonymousBrowsing = null,Object? realmLabels = freezed,}) {
  return _then(RuntimeAuth(
realms: null == realms ? _self.realms : realms // ignore: cast_nullable_to_non_nullable
as List<Realm>,allowAnonymousBrowsing: null == allowAnonymousBrowsing ? _self.allowAnonymousBrowsing : allowAnonymousBrowsing // ignore: cast_nullable_to_non_nullable
as bool,realmLabels: freezed == realmLabels ? _self.realmLabels : realmLabels // ignore: cast_nullable_to_non_nullable
as RealmLabels?,
  ));
}
/// Create a copy of RuntimeAuth
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RealmLabelsCopyWith<$Res>? get realmLabels {
    if (_self.realmLabels == null) {
    return null;
  }

  return $RealmLabelsCopyWith<$Res>(_self.realmLabels!, (value) {
    return _then(_self.copyWith(realmLabels: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuntimeAuth].
extension RuntimeAuthPatterns on RuntimeAuth {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeAuth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeAuth() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeAuth value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeAuth():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeAuth value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeAuth() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Realm> realms,  bool allowAnonymousBrowsing,  RealmLabels? realmLabels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeAuth() when $default != null:
return $default(_that.realms,_that.allowAnonymousBrowsing,_that.realmLabels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Realm> realms,  bool allowAnonymousBrowsing,  RealmLabels? realmLabels)  $default,) {final _that = this;
switch (_that) {
case _RuntimeAuth():
return $default(_that.realms,_that.allowAnonymousBrowsing,_that.realmLabels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Realm> realms,  bool allowAnonymousBrowsing,  RealmLabels? realmLabels)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeAuth() when $default != null:
return $default(_that.realms,_that.allowAnonymousBrowsing,_that.realmLabels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeAuth implements RuntimeAuth {
  const _RuntimeAuth({required  List<Realm> realms, required this.allowAnonymousBrowsing, this.realmLabels}): _realms = realms;
  factory _RuntimeAuth.fromJson(Map<String, dynamic> json) => _$RuntimeAuthFromJson(json);

 final  List<Realm> _realms;
@override List<Realm> get realms {
  if (_realms is EqualUnmodifiableListView) return _realms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_realms);
}

@override final  bool allowAnonymousBrowsing;
@override final  RealmLabels? realmLabels;

/// Create a copy of RuntimeAuth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeAuthCopyWith<_RuntimeAuth> get copyWith => __$RuntimeAuthCopyWithImpl<_RuntimeAuth>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeAuthToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeAuth&&const DeepCollectionEquality().equals(other.realms, _realms)&&(identical(other.allowAnonymousBrowsing, allowAnonymousBrowsing) || other.allowAnonymousBrowsing == allowAnonymousBrowsing)&&(identical(other.realmLabels, realmLabels) || other.realmLabels == realmLabels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_realms),allowAnonymousBrowsing,realmLabels);
}

@override
String toString() {
    return 'RuntimeAuth(realms: $realms, allowAnonymousBrowsing: $allowAnonymousBrowsing, realmLabels: $realmLabels)';
}


}

/// @nodoc
abstract mixin class _$RuntimeAuthCopyWith<$Res> implements $RuntimeAuthCopyWith<$Res> {
  factory _$RuntimeAuthCopyWith(_RuntimeAuth value, $Res Function(_RuntimeAuth) _then) = __$RuntimeAuthCopyWithImpl;
@override @useResult
$Res call({
 List<Realm> realms, bool allowAnonymousBrowsing, RealmLabels? realmLabels
});


@override $RealmLabelsCopyWith<$Res>? get realmLabels;

}
/// @nodoc
class __$RuntimeAuthCopyWithImpl<$Res>
    implements _$RuntimeAuthCopyWith<$Res> {
  __$RuntimeAuthCopyWithImpl(this._self, this._then);

  final _RuntimeAuth _self;
  final $Res Function(_RuntimeAuth) _then;

/// Create a copy of RuntimeAuth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? realms = null,Object? allowAnonymousBrowsing = null,Object? realmLabels = freezed,}) {
  return _then(_RuntimeAuth(
realms: null == realms ? _self._realms : realms // ignore: cast_nullable_to_non_nullable
as List<Realm>,allowAnonymousBrowsing: null == allowAnonymousBrowsing ? _self.allowAnonymousBrowsing : allowAnonymousBrowsing // ignore: cast_nullable_to_non_nullable
as bool,realmLabels: freezed == realmLabels ? _self.realmLabels : realmLabels // ignore: cast_nullable_to_non_nullable
as RealmLabels?,
  ));
}

/// Create a copy of RuntimeAuth
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RealmLabelsCopyWith<$Res>? get realmLabels {
    if (_self.realmLabels == null) {
    return null;
  }

  return $RealmLabelsCopyWith<$Res>(_self.realmLabels!, (value) {
    return _then(_self.copyWith(realmLabels: value));
  });
}
}


/// @nodoc
mixin _$RuntimeFeatures {

 RuntimeSessionsFeature get sessions; RuntimeToggleFeature get speakers; RuntimeToggleFeature get registration; RuntimeToggleFeature get community; RuntimeToggleFeature get membership; RuntimeCmeFeature get cme; RuntimeToggleFeature get certificates; RuntimeNotificationsFeature get notifications; RuntimeEventDirectoryFeature get eventDirectory; RuntimeToggleFeature get myEvents;
/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeFeaturesCopyWith<RuntimeFeatures> get copyWith => _$RuntimeFeaturesCopyWithImpl<RuntimeFeatures>(this as RuntimeFeatures, _$identity);

  /// Serializes this RuntimeFeatures to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeFeatures;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeFeatures&&(identical(other.sessions, _this.sessions) || other.sessions == _this.sessions)&&(identical(other.speakers, _this.speakers) || other.speakers == _this.speakers)&&(identical(other.registration, _this.registration) || other.registration == _this.registration)&&(identical(other.community, _this.community) || other.community == _this.community)&&(identical(other.membership, _this.membership) || other.membership == _this.membership)&&(identical(other.cme, _this.cme) || other.cme == _this.cme)&&(identical(other.certificates, _this.certificates) || other.certificates == _this.certificates)&&(identical(other.notifications, _this.notifications) || other.notifications == _this.notifications)&&(identical(other.eventDirectory, _this.eventDirectory) || other.eventDirectory == _this.eventDirectory)&&(identical(other.myEvents, _this.myEvents) || other.myEvents == _this.myEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeFeatures;
  return Object.hash(runtimeType,_this.sessions,_this.speakers,_this.registration,_this.community,_this.membership,_this.cme,_this.certificates,_this.notifications,_this.eventDirectory,_this.myEvents);
}

@override
String toString() {
  final _this = this as RuntimeFeatures;
  return 'RuntimeFeatures(sessions: ${_this.sessions}, speakers: ${_this.speakers}, registration: ${_this.registration}, community: ${_this.community}, membership: ${_this.membership}, cme: ${_this.cme}, certificates: ${_this.certificates}, notifications: ${_this.notifications}, eventDirectory: ${_this.eventDirectory}, myEvents: ${_this.myEvents})';
}


}

/// @nodoc
abstract mixin class $RuntimeFeaturesCopyWith<$Res>  {
  factory $RuntimeFeaturesCopyWith(RuntimeFeatures value, $Res Function(RuntimeFeatures) _then) = _$RuntimeFeaturesCopyWithImpl;
@useResult
$Res call({
 RuntimeSessionsFeature sessions, RuntimeToggleFeature speakers, RuntimeToggleFeature registration, RuntimeToggleFeature community, RuntimeToggleFeature membership, RuntimeCmeFeature cme, RuntimeToggleFeature certificates, RuntimeNotificationsFeature notifications, RuntimeEventDirectoryFeature eventDirectory, RuntimeToggleFeature myEvents
});


$RuntimeSessionsFeatureCopyWith<$Res> get sessions;$RuntimeToggleFeatureCopyWith<$Res> get speakers;$RuntimeToggleFeatureCopyWith<$Res> get registration;$RuntimeToggleFeatureCopyWith<$Res> get community;$RuntimeToggleFeatureCopyWith<$Res> get membership;$RuntimeCmeFeatureCopyWith<$Res> get cme;$RuntimeToggleFeatureCopyWith<$Res> get certificates;$RuntimeNotificationsFeatureCopyWith<$Res> get notifications;$RuntimeEventDirectoryFeatureCopyWith<$Res> get eventDirectory;$RuntimeToggleFeatureCopyWith<$Res> get myEvents;

}
/// @nodoc
class _$RuntimeFeaturesCopyWithImpl<$Res>
    implements $RuntimeFeaturesCopyWith<$Res> {
  _$RuntimeFeaturesCopyWithImpl(this._self, this._then);

  final RuntimeFeatures _self;
  final $Res Function(RuntimeFeatures) _then;

/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessions = null,Object? speakers = null,Object? registration = null,Object? community = null,Object? membership = null,Object? cme = null,Object? certificates = null,Object? notifications = null,Object? eventDirectory = null,Object? myEvents = null,}) {
  return _then(RuntimeFeatures(
sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as RuntimeSessionsFeature,speakers: null == speakers ? _self.speakers : speakers // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,registration: null == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,community: null == community ? _self.community : community // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,membership: null == membership ? _self.membership : membership // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,cme: null == cme ? _self.cme : cme // ignore: cast_nullable_to_non_nullable
as RuntimeCmeFeature,certificates: null == certificates ? _self.certificates : certificates // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,notifications: null == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as RuntimeNotificationsFeature,eventDirectory: null == eventDirectory ? _self.eventDirectory : eventDirectory // ignore: cast_nullable_to_non_nullable
as RuntimeEventDirectoryFeature,myEvents: null == myEvents ? _self.myEvents : myEvents // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,
  ));
}
/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeSessionsFeatureCopyWith<$Res> get sessions {
  
  return $RuntimeSessionsFeatureCopyWith<$Res>(_self.sessions, (value) {
    return _then(_self.copyWith(sessions: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get speakers {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.speakers, (value) {
    return _then(_self.copyWith(speakers: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get registration {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.registration, (value) {
    return _then(_self.copyWith(registration: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get community {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.community, (value) {
    return _then(_self.copyWith(community: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get membership {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.membership, (value) {
    return _then(_self.copyWith(membership: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeCmeFeatureCopyWith<$Res> get cme {
  
  return $RuntimeCmeFeatureCopyWith<$Res>(_self.cme, (value) {
    return _then(_self.copyWith(cme: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get certificates {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.certificates, (value) {
    return _then(_self.copyWith(certificates: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeNotificationsFeatureCopyWith<$Res> get notifications {
  
  return $RuntimeNotificationsFeatureCopyWith<$Res>(_self.notifications, (value) {
    return _then(_self.copyWith(notifications: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeEventDirectoryFeatureCopyWith<$Res> get eventDirectory {
  
  return $RuntimeEventDirectoryFeatureCopyWith<$Res>(_self.eventDirectory, (value) {
    return _then(_self.copyWith(eventDirectory: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get myEvents {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.myEvents, (value) {
    return _then(_self.copyWith(myEvents: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuntimeFeatures].
extension RuntimeFeaturesPatterns on RuntimeFeatures {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeFeatures value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeFeatures() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeFeatures value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeFeatures():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeFeatures value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeFeatures() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RuntimeSessionsFeature sessions,  RuntimeToggleFeature speakers,  RuntimeToggleFeature registration,  RuntimeToggleFeature community,  RuntimeToggleFeature membership,  RuntimeCmeFeature cme,  RuntimeToggleFeature certificates,  RuntimeNotificationsFeature notifications,  RuntimeEventDirectoryFeature eventDirectory,  RuntimeToggleFeature myEvents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeFeatures() when $default != null:
return $default(_that.sessions,_that.speakers,_that.registration,_that.community,_that.membership,_that.cme,_that.certificates,_that.notifications,_that.eventDirectory,_that.myEvents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RuntimeSessionsFeature sessions,  RuntimeToggleFeature speakers,  RuntimeToggleFeature registration,  RuntimeToggleFeature community,  RuntimeToggleFeature membership,  RuntimeCmeFeature cme,  RuntimeToggleFeature certificates,  RuntimeNotificationsFeature notifications,  RuntimeEventDirectoryFeature eventDirectory,  RuntimeToggleFeature myEvents)  $default,) {final _that = this;
switch (_that) {
case _RuntimeFeatures():
return $default(_that.sessions,_that.speakers,_that.registration,_that.community,_that.membership,_that.cme,_that.certificates,_that.notifications,_that.eventDirectory,_that.myEvents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RuntimeSessionsFeature sessions,  RuntimeToggleFeature speakers,  RuntimeToggleFeature registration,  RuntimeToggleFeature community,  RuntimeToggleFeature membership,  RuntimeCmeFeature cme,  RuntimeToggleFeature certificates,  RuntimeNotificationsFeature notifications,  RuntimeEventDirectoryFeature eventDirectory,  RuntimeToggleFeature myEvents)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeFeatures() when $default != null:
return $default(_that.sessions,_that.speakers,_that.registration,_that.community,_that.membership,_that.cme,_that.certificates,_that.notifications,_that.eventDirectory,_that.myEvents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeFeatures extends RuntimeFeatures {
  const _RuntimeFeatures({required this.sessions, required this.speakers, required this.registration, required this.community, required this.membership, required this.cme, required this.certificates, required this.notifications, required this.eventDirectory, required this.myEvents}): super._();
  factory _RuntimeFeatures.fromJson(Map<String, dynamic> json) => _$RuntimeFeaturesFromJson(json);

@override final  RuntimeSessionsFeature sessions;
@override final  RuntimeToggleFeature speakers;
@override final  RuntimeToggleFeature registration;
@override final  RuntimeToggleFeature community;
@override final  RuntimeToggleFeature membership;
@override final  RuntimeCmeFeature cme;
@override final  RuntimeToggleFeature certificates;
@override final  RuntimeNotificationsFeature notifications;
@override final  RuntimeEventDirectoryFeature eventDirectory;
@override final  RuntimeToggleFeature myEvents;

/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeFeaturesCopyWith<_RuntimeFeatures> get copyWith => __$RuntimeFeaturesCopyWithImpl<_RuntimeFeatures>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeFeaturesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeFeatures&&(identical(other.sessions, sessions) || other.sessions == sessions)&&(identical(other.speakers, speakers) || other.speakers == speakers)&&(identical(other.registration, registration) || other.registration == registration)&&(identical(other.community, community) || other.community == community)&&(identical(other.membership, membership) || other.membership == membership)&&(identical(other.cme, cme) || other.cme == cme)&&(identical(other.certificates, certificates) || other.certificates == certificates)&&(identical(other.notifications, notifications) || other.notifications == notifications)&&(identical(other.eventDirectory, eventDirectory) || other.eventDirectory == eventDirectory)&&(identical(other.myEvents, myEvents) || other.myEvents == myEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sessions,speakers,registration,community,membership,cme,certificates,notifications,eventDirectory,myEvents);
}

@override
String toString() {
    return 'RuntimeFeatures(sessions: $sessions, speakers: $speakers, registration: $registration, community: $community, membership: $membership, cme: $cme, certificates: $certificates, notifications: $notifications, eventDirectory: $eventDirectory, myEvents: $myEvents)';
}


}

/// @nodoc
abstract mixin class _$RuntimeFeaturesCopyWith<$Res> implements $RuntimeFeaturesCopyWith<$Res> {
  factory _$RuntimeFeaturesCopyWith(_RuntimeFeatures value, $Res Function(_RuntimeFeatures) _then) = __$RuntimeFeaturesCopyWithImpl;
@override @useResult
$Res call({
 RuntimeSessionsFeature sessions, RuntimeToggleFeature speakers, RuntimeToggleFeature registration, RuntimeToggleFeature community, RuntimeToggleFeature membership, RuntimeCmeFeature cme, RuntimeToggleFeature certificates, RuntimeNotificationsFeature notifications, RuntimeEventDirectoryFeature eventDirectory, RuntimeToggleFeature myEvents
});


@override $RuntimeSessionsFeatureCopyWith<$Res> get sessions;@override $RuntimeToggleFeatureCopyWith<$Res> get speakers;@override $RuntimeToggleFeatureCopyWith<$Res> get registration;@override $RuntimeToggleFeatureCopyWith<$Res> get community;@override $RuntimeToggleFeatureCopyWith<$Res> get membership;@override $RuntimeCmeFeatureCopyWith<$Res> get cme;@override $RuntimeToggleFeatureCopyWith<$Res> get certificates;@override $RuntimeNotificationsFeatureCopyWith<$Res> get notifications;@override $RuntimeEventDirectoryFeatureCopyWith<$Res> get eventDirectory;@override $RuntimeToggleFeatureCopyWith<$Res> get myEvents;

}
/// @nodoc
class __$RuntimeFeaturesCopyWithImpl<$Res>
    implements _$RuntimeFeaturesCopyWith<$Res> {
  __$RuntimeFeaturesCopyWithImpl(this._self, this._then);

  final _RuntimeFeatures _self;
  final $Res Function(_RuntimeFeatures) _then;

/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessions = null,Object? speakers = null,Object? registration = null,Object? community = null,Object? membership = null,Object? cme = null,Object? certificates = null,Object? notifications = null,Object? eventDirectory = null,Object? myEvents = null,}) {
  return _then(_RuntimeFeatures(
sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as RuntimeSessionsFeature,speakers: null == speakers ? _self.speakers : speakers // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,registration: null == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,community: null == community ? _self.community : community // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,membership: null == membership ? _self.membership : membership // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,cme: null == cme ? _self.cme : cme // ignore: cast_nullable_to_non_nullable
as RuntimeCmeFeature,certificates: null == certificates ? _self.certificates : certificates // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,notifications: null == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as RuntimeNotificationsFeature,eventDirectory: null == eventDirectory ? _self.eventDirectory : eventDirectory // ignore: cast_nullable_to_non_nullable
as RuntimeEventDirectoryFeature,myEvents: null == myEvents ? _self.myEvents : myEvents // ignore: cast_nullable_to_non_nullable
as RuntimeToggleFeature,
  ));
}

/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeSessionsFeatureCopyWith<$Res> get sessions {
  
  return $RuntimeSessionsFeatureCopyWith<$Res>(_self.sessions, (value) {
    return _then(_self.copyWith(sessions: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get speakers {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.speakers, (value) {
    return _then(_self.copyWith(speakers: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get registration {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.registration, (value) {
    return _then(_self.copyWith(registration: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get community {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.community, (value) {
    return _then(_self.copyWith(community: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get membership {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.membership, (value) {
    return _then(_self.copyWith(membership: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeCmeFeatureCopyWith<$Res> get cme {
  
  return $RuntimeCmeFeatureCopyWith<$Res>(_self.cme, (value) {
    return _then(_self.copyWith(cme: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get certificates {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.certificates, (value) {
    return _then(_self.copyWith(certificates: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeNotificationsFeatureCopyWith<$Res> get notifications {
  
  return $RuntimeNotificationsFeatureCopyWith<$Res>(_self.notifications, (value) {
    return _then(_self.copyWith(notifications: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeEventDirectoryFeatureCopyWith<$Res> get eventDirectory {
  
  return $RuntimeEventDirectoryFeatureCopyWith<$Res>(_self.eventDirectory, (value) {
    return _then(_self.copyWith(eventDirectory: value));
  });
}/// Create a copy of RuntimeFeatures
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<$Res> get myEvents {
  
  return $RuntimeToggleFeatureCopyWith<$Res>(_self.myEvents, (value) {
    return _then(_self.copyWith(myEvents: value));
  });
}
}


/// @nodoc
mixin _$RuntimeToggleFeature {

 bool get enabled;
/// Create a copy of RuntimeToggleFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeToggleFeatureCopyWith<RuntimeToggleFeature> get copyWith => _$RuntimeToggleFeatureCopyWithImpl<RuntimeToggleFeature>(this as RuntimeToggleFeature, _$identity);

  /// Serializes this RuntimeToggleFeature to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeToggleFeature;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeToggleFeature&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeToggleFeature;
  return Object.hash(runtimeType,_this.enabled);
}

@override
String toString() {
  final _this = this as RuntimeToggleFeature;
  return 'RuntimeToggleFeature(enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $RuntimeToggleFeatureCopyWith<$Res>  {
  factory $RuntimeToggleFeatureCopyWith(RuntimeToggleFeature value, $Res Function(RuntimeToggleFeature) _then) = _$RuntimeToggleFeatureCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$RuntimeToggleFeatureCopyWithImpl<$Res>
    implements $RuntimeToggleFeatureCopyWith<$Res> {
  _$RuntimeToggleFeatureCopyWithImpl(this._self, this._then);

  final RuntimeToggleFeature _self;
  final $Res Function(RuntimeToggleFeature) _then;

/// Create a copy of RuntimeToggleFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,}) {
  return _then(RuntimeToggleFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RuntimeToggleFeature].
extension RuntimeToggleFeaturePatterns on RuntimeToggleFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeToggleFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeToggleFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeToggleFeature value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeToggleFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeToggleFeature value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeToggleFeature() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeToggleFeature() when $default != null:
return $default(_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled)  $default,) {final _that = this;
switch (_that) {
case _RuntimeToggleFeature():
return $default(_that.enabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeToggleFeature() when $default != null:
return $default(_that.enabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeToggleFeature implements RuntimeToggleFeature {
  const _RuntimeToggleFeature({required this.enabled});
  factory _RuntimeToggleFeature.fromJson(Map<String, dynamic> json) => _$RuntimeToggleFeatureFromJson(json);

@override final  bool enabled;

/// Create a copy of RuntimeToggleFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeToggleFeatureCopyWith<_RuntimeToggleFeature> get copyWith => __$RuntimeToggleFeatureCopyWithImpl<_RuntimeToggleFeature>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeToggleFeatureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeToggleFeature&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'RuntimeToggleFeature(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$RuntimeToggleFeatureCopyWith<$Res> implements $RuntimeToggleFeatureCopyWith<$Res> {
  factory _$RuntimeToggleFeatureCopyWith(_RuntimeToggleFeature value, $Res Function(_RuntimeToggleFeature) _then) = __$RuntimeToggleFeatureCopyWithImpl;
@override @useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class __$RuntimeToggleFeatureCopyWithImpl<$Res>
    implements _$RuntimeToggleFeatureCopyWith<$Res> {
  __$RuntimeToggleFeatureCopyWithImpl(this._self, this._then);

  final _RuntimeToggleFeature _self;
  final $Res Function(_RuntimeToggleFeature) _then;

/// Create a copy of RuntimeToggleFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(_RuntimeToggleFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$RuntimeSessionsFeature {

 bool get enabled; RuntimeSessionsOptions get options;
/// Create a copy of RuntimeSessionsFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeSessionsFeatureCopyWith<RuntimeSessionsFeature> get copyWith => _$RuntimeSessionsFeatureCopyWithImpl<RuntimeSessionsFeature>(this as RuntimeSessionsFeature, _$identity);

  /// Serializes this RuntimeSessionsFeature to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeSessionsFeature;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeSessionsFeature&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.options, _this.options) || other.options == _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeSessionsFeature;
  return Object.hash(runtimeType,_this.enabled,_this.options);
}

@override
String toString() {
  final _this = this as RuntimeSessionsFeature;
  return 'RuntimeSessionsFeature(enabled: ${_this.enabled}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $RuntimeSessionsFeatureCopyWith<$Res>  {
  factory $RuntimeSessionsFeatureCopyWith(RuntimeSessionsFeature value, $Res Function(RuntimeSessionsFeature) _then) = _$RuntimeSessionsFeatureCopyWithImpl;
@useResult
$Res call({
 bool enabled, RuntimeSessionsOptions options
});


$RuntimeSessionsOptionsCopyWith<$Res> get options;

}
/// @nodoc
class _$RuntimeSessionsFeatureCopyWithImpl<$Res>
    implements $RuntimeSessionsFeatureCopyWith<$Res> {
  _$RuntimeSessionsFeatureCopyWithImpl(this._self, this._then);

  final RuntimeSessionsFeature _self;
  final $Res Function(RuntimeSessionsFeature) _then;

/// Create a copy of RuntimeSessionsFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? options = null,}) {
  return _then(RuntimeSessionsFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as RuntimeSessionsOptions,
  ));
}
/// Create a copy of RuntimeSessionsFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeSessionsOptionsCopyWith<$Res> get options {
  
  return $RuntimeSessionsOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuntimeSessionsFeature].
extension RuntimeSessionsFeaturePatterns on RuntimeSessionsFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeSessionsFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeSessionsFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeSessionsFeature value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeSessionsFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeSessionsFeature value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeSessionsFeature() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  RuntimeSessionsOptions options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeSessionsFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  RuntimeSessionsOptions options)  $default,) {final _that = this;
switch (_that) {
case _RuntimeSessionsFeature():
return $default(_that.enabled,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  RuntimeSessionsOptions options)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeSessionsFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeSessionsFeature implements RuntimeSessionsFeature {
  const _RuntimeSessionsFeature({required this.enabled, required this.options});
  factory _RuntimeSessionsFeature.fromJson(Map<String, dynamic> json) => _$RuntimeSessionsFeatureFromJson(json);

@override final  bool enabled;
@override final  RuntimeSessionsOptions options;

/// Create a copy of RuntimeSessionsFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeSessionsFeatureCopyWith<_RuntimeSessionsFeature> get copyWith => __$RuntimeSessionsFeatureCopyWithImpl<_RuntimeSessionsFeature>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeSessionsFeatureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeSessionsFeature&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.options, options) || other.options == options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,options);
}

@override
String toString() {
    return 'RuntimeSessionsFeature(enabled: $enabled, options: $options)';
}


}

/// @nodoc
abstract mixin class _$RuntimeSessionsFeatureCopyWith<$Res> implements $RuntimeSessionsFeatureCopyWith<$Res> {
  factory _$RuntimeSessionsFeatureCopyWith(_RuntimeSessionsFeature value, $Res Function(_RuntimeSessionsFeature) _then) = __$RuntimeSessionsFeatureCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, RuntimeSessionsOptions options
});


@override $RuntimeSessionsOptionsCopyWith<$Res> get options;

}
/// @nodoc
class __$RuntimeSessionsFeatureCopyWithImpl<$Res>
    implements _$RuntimeSessionsFeatureCopyWith<$Res> {
  __$RuntimeSessionsFeatureCopyWithImpl(this._self, this._then);

  final _RuntimeSessionsFeature _self;
  final $Res Function(_RuntimeSessionsFeature) _then;

/// Create a copy of RuntimeSessionsFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? options = null,}) {
  return _then(_RuntimeSessionsFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as RuntimeSessionsOptions,
  ));
}

/// Create a copy of RuntimeSessionsFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeSessionsOptionsCopyWith<$Res> get options {
  
  return $RuntimeSessionsOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// @nodoc
mixin _$RuntimeSessionsOptions {

 bool get showTracks; bool get personalSchedule;
/// Create a copy of RuntimeSessionsOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeSessionsOptionsCopyWith<RuntimeSessionsOptions> get copyWith => _$RuntimeSessionsOptionsCopyWithImpl<RuntimeSessionsOptions>(this as RuntimeSessionsOptions, _$identity);

  /// Serializes this RuntimeSessionsOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeSessionsOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeSessionsOptions&&(identical(other.showTracks, _this.showTracks) || other.showTracks == _this.showTracks)&&(identical(other.personalSchedule, _this.personalSchedule) || other.personalSchedule == _this.personalSchedule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeSessionsOptions;
  return Object.hash(runtimeType,_this.showTracks,_this.personalSchedule);
}

@override
String toString() {
  final _this = this as RuntimeSessionsOptions;
  return 'RuntimeSessionsOptions(showTracks: ${_this.showTracks}, personalSchedule: ${_this.personalSchedule})';
}


}

/// @nodoc
abstract mixin class $RuntimeSessionsOptionsCopyWith<$Res>  {
  factory $RuntimeSessionsOptionsCopyWith(RuntimeSessionsOptions value, $Res Function(RuntimeSessionsOptions) _then) = _$RuntimeSessionsOptionsCopyWithImpl;
@useResult
$Res call({
 bool showTracks, bool personalSchedule
});




}
/// @nodoc
class _$RuntimeSessionsOptionsCopyWithImpl<$Res>
    implements $RuntimeSessionsOptionsCopyWith<$Res> {
  _$RuntimeSessionsOptionsCopyWithImpl(this._self, this._then);

  final RuntimeSessionsOptions _self;
  final $Res Function(RuntimeSessionsOptions) _then;

/// Create a copy of RuntimeSessionsOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? showTracks = null,Object? personalSchedule = null,}) {
  return _then(RuntimeSessionsOptions(
showTracks: null == showTracks ? _self.showTracks : showTracks // ignore: cast_nullable_to_non_nullable
as bool,personalSchedule: null == personalSchedule ? _self.personalSchedule : personalSchedule // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RuntimeSessionsOptions].
extension RuntimeSessionsOptionsPatterns on RuntimeSessionsOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeSessionsOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeSessionsOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeSessionsOptions value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeSessionsOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeSessionsOptions value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeSessionsOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool showTracks,  bool personalSchedule)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeSessionsOptions() when $default != null:
return $default(_that.showTracks,_that.personalSchedule);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool showTracks,  bool personalSchedule)  $default,) {final _that = this;
switch (_that) {
case _RuntimeSessionsOptions():
return $default(_that.showTracks,_that.personalSchedule);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool showTracks,  bool personalSchedule)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeSessionsOptions() when $default != null:
return $default(_that.showTracks,_that.personalSchedule);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeSessionsOptions implements RuntimeSessionsOptions {
  const _RuntimeSessionsOptions({required this.showTracks, required this.personalSchedule});
  factory _RuntimeSessionsOptions.fromJson(Map<String, dynamic> json) => _$RuntimeSessionsOptionsFromJson(json);

@override final  bool showTracks;
@override final  bool personalSchedule;

/// Create a copy of RuntimeSessionsOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeSessionsOptionsCopyWith<_RuntimeSessionsOptions> get copyWith => __$RuntimeSessionsOptionsCopyWithImpl<_RuntimeSessionsOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeSessionsOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeSessionsOptions&&(identical(other.showTracks, showTracks) || other.showTracks == showTracks)&&(identical(other.personalSchedule, personalSchedule) || other.personalSchedule == personalSchedule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,showTracks,personalSchedule);
}

@override
String toString() {
    return 'RuntimeSessionsOptions(showTracks: $showTracks, personalSchedule: $personalSchedule)';
}


}

/// @nodoc
abstract mixin class _$RuntimeSessionsOptionsCopyWith<$Res> implements $RuntimeSessionsOptionsCopyWith<$Res> {
  factory _$RuntimeSessionsOptionsCopyWith(_RuntimeSessionsOptions value, $Res Function(_RuntimeSessionsOptions) _then) = __$RuntimeSessionsOptionsCopyWithImpl;
@override @useResult
$Res call({
 bool showTracks, bool personalSchedule
});




}
/// @nodoc
class __$RuntimeSessionsOptionsCopyWithImpl<$Res>
    implements _$RuntimeSessionsOptionsCopyWith<$Res> {
  __$RuntimeSessionsOptionsCopyWithImpl(this._self, this._then);

  final _RuntimeSessionsOptions _self;
  final $Res Function(_RuntimeSessionsOptions) _then;

/// Create a copy of RuntimeSessionsOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? showTracks = null,Object? personalSchedule = null,}) {
  return _then(_RuntimeSessionsOptions(
showTracks: null == showTracks ? _self.showTracks : showTracks // ignore: cast_nullable_to_non_nullable
as bool,personalSchedule: null == personalSchedule ? _self.personalSchedule : personalSchedule // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$RuntimeCmeFeature {

 bool get enabled; RuntimeCmeOptions get options;
/// Create a copy of RuntimeCmeFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeCmeFeatureCopyWith<RuntimeCmeFeature> get copyWith => _$RuntimeCmeFeatureCopyWithImpl<RuntimeCmeFeature>(this as RuntimeCmeFeature, _$identity);

  /// Serializes this RuntimeCmeFeature to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeCmeFeature;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeCmeFeature&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.options, _this.options) || other.options == _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeCmeFeature;
  return Object.hash(runtimeType,_this.enabled,_this.options);
}

@override
String toString() {
  final _this = this as RuntimeCmeFeature;
  return 'RuntimeCmeFeature(enabled: ${_this.enabled}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $RuntimeCmeFeatureCopyWith<$Res>  {
  factory $RuntimeCmeFeatureCopyWith(RuntimeCmeFeature value, $Res Function(RuntimeCmeFeature) _then) = _$RuntimeCmeFeatureCopyWithImpl;
@useResult
$Res call({
 bool enabled, RuntimeCmeOptions options
});


$RuntimeCmeOptionsCopyWith<$Res> get options;

}
/// @nodoc
class _$RuntimeCmeFeatureCopyWithImpl<$Res>
    implements $RuntimeCmeFeatureCopyWith<$Res> {
  _$RuntimeCmeFeatureCopyWithImpl(this._self, this._then);

  final RuntimeCmeFeature _self;
  final $Res Function(RuntimeCmeFeature) _then;

/// Create a copy of RuntimeCmeFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? options = null,}) {
  return _then(RuntimeCmeFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as RuntimeCmeOptions,
  ));
}
/// Create a copy of RuntimeCmeFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeCmeOptionsCopyWith<$Res> get options {
  
  return $RuntimeCmeOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuntimeCmeFeature].
extension RuntimeCmeFeaturePatterns on RuntimeCmeFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeCmeFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeCmeFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeCmeFeature value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeCmeFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeCmeFeature value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeCmeFeature() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  RuntimeCmeOptions options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeCmeFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  RuntimeCmeOptions options)  $default,) {final _that = this;
switch (_that) {
case _RuntimeCmeFeature():
return $default(_that.enabled,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  RuntimeCmeOptions options)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeCmeFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeCmeFeature implements RuntimeCmeFeature {
  const _RuntimeCmeFeature({required this.enabled, required this.options});
  factory _RuntimeCmeFeature.fromJson(Map<String, dynamic> json) => _$RuntimeCmeFeatureFromJson(json);

@override final  bool enabled;
@override final  RuntimeCmeOptions options;

/// Create a copy of RuntimeCmeFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeCmeFeatureCopyWith<_RuntimeCmeFeature> get copyWith => __$RuntimeCmeFeatureCopyWithImpl<_RuntimeCmeFeature>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeCmeFeatureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeCmeFeature&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.options, options) || other.options == options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,options);
}

@override
String toString() {
    return 'RuntimeCmeFeature(enabled: $enabled, options: $options)';
}


}

/// @nodoc
abstract mixin class _$RuntimeCmeFeatureCopyWith<$Res> implements $RuntimeCmeFeatureCopyWith<$Res> {
  factory _$RuntimeCmeFeatureCopyWith(_RuntimeCmeFeature value, $Res Function(_RuntimeCmeFeature) _then) = __$RuntimeCmeFeatureCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, RuntimeCmeOptions options
});


@override $RuntimeCmeOptionsCopyWith<$Res> get options;

}
/// @nodoc
class __$RuntimeCmeFeatureCopyWithImpl<$Res>
    implements _$RuntimeCmeFeatureCopyWith<$Res> {
  __$RuntimeCmeFeatureCopyWithImpl(this._self, this._then);

  final _RuntimeCmeFeature _self;
  final $Res Function(_RuntimeCmeFeature) _then;

/// Create a copy of RuntimeCmeFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? options = null,}) {
  return _then(_RuntimeCmeFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as RuntimeCmeOptions,
  ));
}

/// Create a copy of RuntimeCmeFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeCmeOptionsCopyWith<$Res> get options {
  
  return $RuntimeCmeOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// @nodoc
mixin _$RuntimeCmeOptions {

 bool get showTranscript;
/// Create a copy of RuntimeCmeOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeCmeOptionsCopyWith<RuntimeCmeOptions> get copyWith => _$RuntimeCmeOptionsCopyWithImpl<RuntimeCmeOptions>(this as RuntimeCmeOptions, _$identity);

  /// Serializes this RuntimeCmeOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeCmeOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeCmeOptions&&(identical(other.showTranscript, _this.showTranscript) || other.showTranscript == _this.showTranscript));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeCmeOptions;
  return Object.hash(runtimeType,_this.showTranscript);
}

@override
String toString() {
  final _this = this as RuntimeCmeOptions;
  return 'RuntimeCmeOptions(showTranscript: ${_this.showTranscript})';
}


}

/// @nodoc
abstract mixin class $RuntimeCmeOptionsCopyWith<$Res>  {
  factory $RuntimeCmeOptionsCopyWith(RuntimeCmeOptions value, $Res Function(RuntimeCmeOptions) _then) = _$RuntimeCmeOptionsCopyWithImpl;
@useResult
$Res call({
 bool showTranscript
});




}
/// @nodoc
class _$RuntimeCmeOptionsCopyWithImpl<$Res>
    implements $RuntimeCmeOptionsCopyWith<$Res> {
  _$RuntimeCmeOptionsCopyWithImpl(this._self, this._then);

  final RuntimeCmeOptions _self;
  final $Res Function(RuntimeCmeOptions) _then;

/// Create a copy of RuntimeCmeOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? showTranscript = null,}) {
  return _then(RuntimeCmeOptions(
showTranscript: null == showTranscript ? _self.showTranscript : showTranscript // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RuntimeCmeOptions].
extension RuntimeCmeOptionsPatterns on RuntimeCmeOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeCmeOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeCmeOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeCmeOptions value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeCmeOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeCmeOptions value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeCmeOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool showTranscript)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeCmeOptions() when $default != null:
return $default(_that.showTranscript);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool showTranscript)  $default,) {final _that = this;
switch (_that) {
case _RuntimeCmeOptions():
return $default(_that.showTranscript);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool showTranscript)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeCmeOptions() when $default != null:
return $default(_that.showTranscript);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeCmeOptions implements RuntimeCmeOptions {
  const _RuntimeCmeOptions({required this.showTranscript});
  factory _RuntimeCmeOptions.fromJson(Map<String, dynamic> json) => _$RuntimeCmeOptionsFromJson(json);

@override final  bool showTranscript;

/// Create a copy of RuntimeCmeOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeCmeOptionsCopyWith<_RuntimeCmeOptions> get copyWith => __$RuntimeCmeOptionsCopyWithImpl<_RuntimeCmeOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeCmeOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeCmeOptions&&(identical(other.showTranscript, showTranscript) || other.showTranscript == showTranscript));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,showTranscript);
}

@override
String toString() {
    return 'RuntimeCmeOptions(showTranscript: $showTranscript)';
}


}

/// @nodoc
abstract mixin class _$RuntimeCmeOptionsCopyWith<$Res> implements $RuntimeCmeOptionsCopyWith<$Res> {
  factory _$RuntimeCmeOptionsCopyWith(_RuntimeCmeOptions value, $Res Function(_RuntimeCmeOptions) _then) = __$RuntimeCmeOptionsCopyWithImpl;
@override @useResult
$Res call({
 bool showTranscript
});




}
/// @nodoc
class __$RuntimeCmeOptionsCopyWithImpl<$Res>
    implements _$RuntimeCmeOptionsCopyWith<$Res> {
  __$RuntimeCmeOptionsCopyWithImpl(this._self, this._then);

  final _RuntimeCmeOptions _self;
  final $Res Function(_RuntimeCmeOptions) _then;

/// Create a copy of RuntimeCmeOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? showTranscript = null,}) {
  return _then(_RuntimeCmeOptions(
showTranscript: null == showTranscript ? _self.showTranscript : showTranscript // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$RuntimeNotificationsFeature {

 bool get enabled; RuntimeNotificationsOptions get options;
/// Create a copy of RuntimeNotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeNotificationsFeatureCopyWith<RuntimeNotificationsFeature> get copyWith => _$RuntimeNotificationsFeatureCopyWithImpl<RuntimeNotificationsFeature>(this as RuntimeNotificationsFeature, _$identity);

  /// Serializes this RuntimeNotificationsFeature to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeNotificationsFeature;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeNotificationsFeature&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.options, _this.options) || other.options == _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeNotificationsFeature;
  return Object.hash(runtimeType,_this.enabled,_this.options);
}

@override
String toString() {
  final _this = this as RuntimeNotificationsFeature;
  return 'RuntimeNotificationsFeature(enabled: ${_this.enabled}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $RuntimeNotificationsFeatureCopyWith<$Res>  {
  factory $RuntimeNotificationsFeatureCopyWith(RuntimeNotificationsFeature value, $Res Function(RuntimeNotificationsFeature) _then) = _$RuntimeNotificationsFeatureCopyWithImpl;
@useResult
$Res call({
 bool enabled, RuntimeNotificationsOptions options
});


$RuntimeNotificationsOptionsCopyWith<$Res> get options;

}
/// @nodoc
class _$RuntimeNotificationsFeatureCopyWithImpl<$Res>
    implements $RuntimeNotificationsFeatureCopyWith<$Res> {
  _$RuntimeNotificationsFeatureCopyWithImpl(this._self, this._then);

  final RuntimeNotificationsFeature _self;
  final $Res Function(RuntimeNotificationsFeature) _then;

/// Create a copy of RuntimeNotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? options = null,}) {
  return _then(RuntimeNotificationsFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as RuntimeNotificationsOptions,
  ));
}
/// Create a copy of RuntimeNotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeNotificationsOptionsCopyWith<$Res> get options {
  
  return $RuntimeNotificationsOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuntimeNotificationsFeature].
extension RuntimeNotificationsFeaturePatterns on RuntimeNotificationsFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeNotificationsFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeNotificationsFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeNotificationsFeature value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeNotificationsFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeNotificationsFeature value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeNotificationsFeature() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  RuntimeNotificationsOptions options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeNotificationsFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  RuntimeNotificationsOptions options)  $default,) {final _that = this;
switch (_that) {
case _RuntimeNotificationsFeature():
return $default(_that.enabled,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  RuntimeNotificationsOptions options)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeNotificationsFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeNotificationsFeature implements RuntimeNotificationsFeature {
  const _RuntimeNotificationsFeature({required this.enabled, required this.options});
  factory _RuntimeNotificationsFeature.fromJson(Map<String, dynamic> json) => _$RuntimeNotificationsFeatureFromJson(json);

@override final  bool enabled;
@override final  RuntimeNotificationsOptions options;

/// Create a copy of RuntimeNotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeNotificationsFeatureCopyWith<_RuntimeNotificationsFeature> get copyWith => __$RuntimeNotificationsFeatureCopyWithImpl<_RuntimeNotificationsFeature>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeNotificationsFeatureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeNotificationsFeature&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.options, options) || other.options == options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,options);
}

@override
String toString() {
    return 'RuntimeNotificationsFeature(enabled: $enabled, options: $options)';
}


}

/// @nodoc
abstract mixin class _$RuntimeNotificationsFeatureCopyWith<$Res> implements $RuntimeNotificationsFeatureCopyWith<$Res> {
  factory _$RuntimeNotificationsFeatureCopyWith(_RuntimeNotificationsFeature value, $Res Function(_RuntimeNotificationsFeature) _then) = __$RuntimeNotificationsFeatureCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, RuntimeNotificationsOptions options
});


@override $RuntimeNotificationsOptionsCopyWith<$Res> get options;

}
/// @nodoc
class __$RuntimeNotificationsFeatureCopyWithImpl<$Res>
    implements _$RuntimeNotificationsFeatureCopyWith<$Res> {
  __$RuntimeNotificationsFeatureCopyWithImpl(this._self, this._then);

  final _RuntimeNotificationsFeature _self;
  final $Res Function(_RuntimeNotificationsFeature) _then;

/// Create a copy of RuntimeNotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? options = null,}) {
  return _then(_RuntimeNotificationsFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as RuntimeNotificationsOptions,
  ));
}

/// Create a copy of RuntimeNotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeNotificationsOptionsCopyWith<$Res> get options {
  
  return $RuntimeNotificationsOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// @nodoc
mixin _$RuntimeNotificationsOptions {

 bool get inbox;
/// Create a copy of RuntimeNotificationsOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeNotificationsOptionsCopyWith<RuntimeNotificationsOptions> get copyWith => _$RuntimeNotificationsOptionsCopyWithImpl<RuntimeNotificationsOptions>(this as RuntimeNotificationsOptions, _$identity);

  /// Serializes this RuntimeNotificationsOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeNotificationsOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeNotificationsOptions&&(identical(other.inbox, _this.inbox) || other.inbox == _this.inbox));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeNotificationsOptions;
  return Object.hash(runtimeType,_this.inbox);
}

@override
String toString() {
  final _this = this as RuntimeNotificationsOptions;
  return 'RuntimeNotificationsOptions(inbox: ${_this.inbox})';
}


}

/// @nodoc
abstract mixin class $RuntimeNotificationsOptionsCopyWith<$Res>  {
  factory $RuntimeNotificationsOptionsCopyWith(RuntimeNotificationsOptions value, $Res Function(RuntimeNotificationsOptions) _then) = _$RuntimeNotificationsOptionsCopyWithImpl;
@useResult
$Res call({
 bool inbox
});




}
/// @nodoc
class _$RuntimeNotificationsOptionsCopyWithImpl<$Res>
    implements $RuntimeNotificationsOptionsCopyWith<$Res> {
  _$RuntimeNotificationsOptionsCopyWithImpl(this._self, this._then);

  final RuntimeNotificationsOptions _self;
  final $Res Function(RuntimeNotificationsOptions) _then;

/// Create a copy of RuntimeNotificationsOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inbox = null,}) {
  return _then(RuntimeNotificationsOptions(
inbox: null == inbox ? _self.inbox : inbox // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RuntimeNotificationsOptions].
extension RuntimeNotificationsOptionsPatterns on RuntimeNotificationsOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeNotificationsOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeNotificationsOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeNotificationsOptions value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeNotificationsOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeNotificationsOptions value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeNotificationsOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool inbox)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeNotificationsOptions() when $default != null:
return $default(_that.inbox);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool inbox)  $default,) {final _that = this;
switch (_that) {
case _RuntimeNotificationsOptions():
return $default(_that.inbox);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool inbox)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeNotificationsOptions() when $default != null:
return $default(_that.inbox);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeNotificationsOptions implements RuntimeNotificationsOptions {
  const _RuntimeNotificationsOptions({required this.inbox});
  factory _RuntimeNotificationsOptions.fromJson(Map<String, dynamic> json) => _$RuntimeNotificationsOptionsFromJson(json);

@override final  bool inbox;

/// Create a copy of RuntimeNotificationsOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeNotificationsOptionsCopyWith<_RuntimeNotificationsOptions> get copyWith => __$RuntimeNotificationsOptionsCopyWithImpl<_RuntimeNotificationsOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeNotificationsOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeNotificationsOptions&&(identical(other.inbox, inbox) || other.inbox == inbox));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inbox);
}

@override
String toString() {
    return 'RuntimeNotificationsOptions(inbox: $inbox)';
}


}

/// @nodoc
abstract mixin class _$RuntimeNotificationsOptionsCopyWith<$Res> implements $RuntimeNotificationsOptionsCopyWith<$Res> {
  factory _$RuntimeNotificationsOptionsCopyWith(_RuntimeNotificationsOptions value, $Res Function(_RuntimeNotificationsOptions) _then) = __$RuntimeNotificationsOptionsCopyWithImpl;
@override @useResult
$Res call({
 bool inbox
});




}
/// @nodoc
class __$RuntimeNotificationsOptionsCopyWithImpl<$Res>
    implements _$RuntimeNotificationsOptionsCopyWith<$Res> {
  __$RuntimeNotificationsOptionsCopyWithImpl(this._self, this._then);

  final _RuntimeNotificationsOptions _self;
  final $Res Function(_RuntimeNotificationsOptions) _then;

/// Create a copy of RuntimeNotificationsOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inbox = null,}) {
  return _then(_RuntimeNotificationsOptions(
inbox: null == inbox ? _self.inbox : inbox // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$RuntimeEventDirectoryFeature {

 bool get enabled; RuntimeEventDirectoryOptions get options;
/// Create a copy of RuntimeEventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeEventDirectoryFeatureCopyWith<RuntimeEventDirectoryFeature> get copyWith => _$RuntimeEventDirectoryFeatureCopyWithImpl<RuntimeEventDirectoryFeature>(this as RuntimeEventDirectoryFeature, _$identity);

  /// Serializes this RuntimeEventDirectoryFeature to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeEventDirectoryFeature;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeEventDirectoryFeature&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.options, _this.options) || other.options == _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeEventDirectoryFeature;
  return Object.hash(runtimeType,_this.enabled,_this.options);
}

@override
String toString() {
  final _this = this as RuntimeEventDirectoryFeature;
  return 'RuntimeEventDirectoryFeature(enabled: ${_this.enabled}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $RuntimeEventDirectoryFeatureCopyWith<$Res>  {
  factory $RuntimeEventDirectoryFeatureCopyWith(RuntimeEventDirectoryFeature value, $Res Function(RuntimeEventDirectoryFeature) _then) = _$RuntimeEventDirectoryFeatureCopyWithImpl;
@useResult
$Res call({
 bool enabled, RuntimeEventDirectoryOptions options
});


$RuntimeEventDirectoryOptionsCopyWith<$Res> get options;

}
/// @nodoc
class _$RuntimeEventDirectoryFeatureCopyWithImpl<$Res>
    implements $RuntimeEventDirectoryFeatureCopyWith<$Res> {
  _$RuntimeEventDirectoryFeatureCopyWithImpl(this._self, this._then);

  final RuntimeEventDirectoryFeature _self;
  final $Res Function(RuntimeEventDirectoryFeature) _then;

/// Create a copy of RuntimeEventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? options = null,}) {
  return _then(RuntimeEventDirectoryFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as RuntimeEventDirectoryOptions,
  ));
}
/// Create a copy of RuntimeEventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeEventDirectoryOptionsCopyWith<$Res> get options {
  
  return $RuntimeEventDirectoryOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuntimeEventDirectoryFeature].
extension RuntimeEventDirectoryFeaturePatterns on RuntimeEventDirectoryFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeEventDirectoryFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeEventDirectoryFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeEventDirectoryFeature value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeEventDirectoryFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeEventDirectoryFeature value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeEventDirectoryFeature() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  RuntimeEventDirectoryOptions options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeEventDirectoryFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  RuntimeEventDirectoryOptions options)  $default,) {final _that = this;
switch (_that) {
case _RuntimeEventDirectoryFeature():
return $default(_that.enabled,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  RuntimeEventDirectoryOptions options)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeEventDirectoryFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeEventDirectoryFeature implements RuntimeEventDirectoryFeature {
  const _RuntimeEventDirectoryFeature({required this.enabled, required this.options});
  factory _RuntimeEventDirectoryFeature.fromJson(Map<String, dynamic> json) => _$RuntimeEventDirectoryFeatureFromJson(json);

@override final  bool enabled;
@override final  RuntimeEventDirectoryOptions options;

/// Create a copy of RuntimeEventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeEventDirectoryFeatureCopyWith<_RuntimeEventDirectoryFeature> get copyWith => __$RuntimeEventDirectoryFeatureCopyWithImpl<_RuntimeEventDirectoryFeature>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeEventDirectoryFeatureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeEventDirectoryFeature&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.options, options) || other.options == options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,options);
}

@override
String toString() {
    return 'RuntimeEventDirectoryFeature(enabled: $enabled, options: $options)';
}


}

/// @nodoc
abstract mixin class _$RuntimeEventDirectoryFeatureCopyWith<$Res> implements $RuntimeEventDirectoryFeatureCopyWith<$Res> {
  factory _$RuntimeEventDirectoryFeatureCopyWith(_RuntimeEventDirectoryFeature value, $Res Function(_RuntimeEventDirectoryFeature) _then) = __$RuntimeEventDirectoryFeatureCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, RuntimeEventDirectoryOptions options
});


@override $RuntimeEventDirectoryOptionsCopyWith<$Res> get options;

}
/// @nodoc
class __$RuntimeEventDirectoryFeatureCopyWithImpl<$Res>
    implements _$RuntimeEventDirectoryFeatureCopyWith<$Res> {
  __$RuntimeEventDirectoryFeatureCopyWithImpl(this._self, this._then);

  final _RuntimeEventDirectoryFeature _self;
  final $Res Function(_RuntimeEventDirectoryFeature) _then;

/// Create a copy of RuntimeEventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? options = null,}) {
  return _then(_RuntimeEventDirectoryFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as RuntimeEventDirectoryOptions,
  ));
}

/// Create a copy of RuntimeEventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RuntimeEventDirectoryOptionsCopyWith<$Res> get options {
  
  return $RuntimeEventDirectoryOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// @nodoc
mixin _$RuntimeEventDirectoryOptions {

 bool get showPastEvents;
/// Create a copy of RuntimeEventDirectoryOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeEventDirectoryOptionsCopyWith<RuntimeEventDirectoryOptions> get copyWith => _$RuntimeEventDirectoryOptionsCopyWithImpl<RuntimeEventDirectoryOptions>(this as RuntimeEventDirectoryOptions, _$identity);

  /// Serializes this RuntimeEventDirectoryOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeEventDirectoryOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeEventDirectoryOptions&&(identical(other.showPastEvents, _this.showPastEvents) || other.showPastEvents == _this.showPastEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeEventDirectoryOptions;
  return Object.hash(runtimeType,_this.showPastEvents);
}

@override
String toString() {
  final _this = this as RuntimeEventDirectoryOptions;
  return 'RuntimeEventDirectoryOptions(showPastEvents: ${_this.showPastEvents})';
}


}

/// @nodoc
abstract mixin class $RuntimeEventDirectoryOptionsCopyWith<$Res>  {
  factory $RuntimeEventDirectoryOptionsCopyWith(RuntimeEventDirectoryOptions value, $Res Function(RuntimeEventDirectoryOptions) _then) = _$RuntimeEventDirectoryOptionsCopyWithImpl;
@useResult
$Res call({
 bool showPastEvents
});




}
/// @nodoc
class _$RuntimeEventDirectoryOptionsCopyWithImpl<$Res>
    implements $RuntimeEventDirectoryOptionsCopyWith<$Res> {
  _$RuntimeEventDirectoryOptionsCopyWithImpl(this._self, this._then);

  final RuntimeEventDirectoryOptions _self;
  final $Res Function(RuntimeEventDirectoryOptions) _then;

/// Create a copy of RuntimeEventDirectoryOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? showPastEvents = null,}) {
  return _then(RuntimeEventDirectoryOptions(
showPastEvents: null == showPastEvents ? _self.showPastEvents : showPastEvents // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RuntimeEventDirectoryOptions].
extension RuntimeEventDirectoryOptionsPatterns on RuntimeEventDirectoryOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeEventDirectoryOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeEventDirectoryOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeEventDirectoryOptions value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeEventDirectoryOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeEventDirectoryOptions value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeEventDirectoryOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool showPastEvents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeEventDirectoryOptions() when $default != null:
return $default(_that.showPastEvents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool showPastEvents)  $default,) {final _that = this;
switch (_that) {
case _RuntimeEventDirectoryOptions():
return $default(_that.showPastEvents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool showPastEvents)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeEventDirectoryOptions() when $default != null:
return $default(_that.showPastEvents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeEventDirectoryOptions implements RuntimeEventDirectoryOptions {
  const _RuntimeEventDirectoryOptions({required this.showPastEvents});
  factory _RuntimeEventDirectoryOptions.fromJson(Map<String, dynamic> json) => _$RuntimeEventDirectoryOptionsFromJson(json);

@override final  bool showPastEvents;

/// Create a copy of RuntimeEventDirectoryOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeEventDirectoryOptionsCopyWith<_RuntimeEventDirectoryOptions> get copyWith => __$RuntimeEventDirectoryOptionsCopyWithImpl<_RuntimeEventDirectoryOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeEventDirectoryOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeEventDirectoryOptions&&(identical(other.showPastEvents, showPastEvents) || other.showPastEvents == showPastEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,showPastEvents);
}

@override
String toString() {
    return 'RuntimeEventDirectoryOptions(showPastEvents: $showPastEvents)';
}


}

/// @nodoc
abstract mixin class _$RuntimeEventDirectoryOptionsCopyWith<$Res> implements $RuntimeEventDirectoryOptionsCopyWith<$Res> {
  factory _$RuntimeEventDirectoryOptionsCopyWith(_RuntimeEventDirectoryOptions value, $Res Function(_RuntimeEventDirectoryOptions) _then) = __$RuntimeEventDirectoryOptionsCopyWithImpl;
@override @useResult
$Res call({
 bool showPastEvents
});




}
/// @nodoc
class __$RuntimeEventDirectoryOptionsCopyWithImpl<$Res>
    implements _$RuntimeEventDirectoryOptionsCopyWith<$Res> {
  __$RuntimeEventDirectoryOptionsCopyWithImpl(this._self, this._then);

  final _RuntimeEventDirectoryOptions _self;
  final $Res Function(_RuntimeEventDirectoryOptions) _then;

/// Create a copy of RuntimeEventDirectoryOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? showPastEvents = null,}) {
  return _then(_RuntimeEventDirectoryOptions(
showPastEvents: null == showPastEvents ? _self.showPastEvents : showPastEvents // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$RuntimeWorkflows {

 WorkflowSelection get dashboard; WorkflowSelection? get registration; WorkflowSelection get eventDetails; List<WorkflowSelection> get custom;
/// Create a copy of RuntimeWorkflows
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeWorkflowsCopyWith<RuntimeWorkflows> get copyWith => _$RuntimeWorkflowsCopyWithImpl<RuntimeWorkflows>(this as RuntimeWorkflows, _$identity);

  /// Serializes this RuntimeWorkflows to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeWorkflows;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeWorkflows&&(identical(other.dashboard, _this.dashboard) || other.dashboard == _this.dashboard)&&(identical(other.registration, _this.registration) || other.registration == _this.registration)&&(identical(other.eventDetails, _this.eventDetails) || other.eventDetails == _this.eventDetails)&&const DeepCollectionEquality().equals(other.custom, _this.custom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeWorkflows;
  return Object.hash(runtimeType,_this.dashboard,_this.registration,_this.eventDetails,const DeepCollectionEquality().hash(_this.custom));
}

@override
String toString() {
  final _this = this as RuntimeWorkflows;
  return 'RuntimeWorkflows(dashboard: ${_this.dashboard}, registration: ${_this.registration}, eventDetails: ${_this.eventDetails}, custom: ${_this.custom})';
}


}

/// @nodoc
abstract mixin class $RuntimeWorkflowsCopyWith<$Res>  {
  factory $RuntimeWorkflowsCopyWith(RuntimeWorkflows value, $Res Function(RuntimeWorkflows) _then) = _$RuntimeWorkflowsCopyWithImpl;
@useResult
$Res call({
 WorkflowSelection dashboard, WorkflowSelection? registration, WorkflowSelection eventDetails, List<WorkflowSelection> custom
});


$WorkflowSelectionCopyWith<$Res> get dashboard;$WorkflowSelectionCopyWith<$Res>? get registration;$WorkflowSelectionCopyWith<$Res> get eventDetails;

}
/// @nodoc
class _$RuntimeWorkflowsCopyWithImpl<$Res>
    implements $RuntimeWorkflowsCopyWith<$Res> {
  _$RuntimeWorkflowsCopyWithImpl(this._self, this._then);

  final RuntimeWorkflows _self;
  final $Res Function(RuntimeWorkflows) _then;

/// Create a copy of RuntimeWorkflows
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dashboard = null,Object? registration = freezed,Object? eventDetails = null,Object? custom = null,}) {
  return _then(RuntimeWorkflows(
dashboard: null == dashboard ? _self.dashboard : dashboard // ignore: cast_nullable_to_non_nullable
as WorkflowSelection,registration: freezed == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as WorkflowSelection?,eventDetails: null == eventDetails ? _self.eventDetails : eventDetails // ignore: cast_nullable_to_non_nullable
as WorkflowSelection,custom: null == custom ? _self.custom : custom // ignore: cast_nullable_to_non_nullable
as List<WorkflowSelection>,
  ));
}
/// Create a copy of RuntimeWorkflows
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionCopyWith<$Res> get dashboard {
  
  return $WorkflowSelectionCopyWith<$Res>(_self.dashboard, (value) {
    return _then(_self.copyWith(dashboard: value));
  });
}/// Create a copy of RuntimeWorkflows
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionCopyWith<$Res>? get registration {
    if (_self.registration == null) {
    return null;
  }

  return $WorkflowSelectionCopyWith<$Res>(_self.registration!, (value) {
    return _then(_self.copyWith(registration: value));
  });
}/// Create a copy of RuntimeWorkflows
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionCopyWith<$Res> get eventDetails {
  
  return $WorkflowSelectionCopyWith<$Res>(_self.eventDetails, (value) {
    return _then(_self.copyWith(eventDetails: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuntimeWorkflows].
extension RuntimeWorkflowsPatterns on RuntimeWorkflows {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeWorkflows value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeWorkflows() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeWorkflows value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeWorkflows():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeWorkflows value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeWorkflows() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WorkflowSelection dashboard,  WorkflowSelection? registration,  WorkflowSelection eventDetails,  List<WorkflowSelection> custom)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeWorkflows() when $default != null:
return $default(_that.dashboard,_that.registration,_that.eventDetails,_that.custom);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WorkflowSelection dashboard,  WorkflowSelection? registration,  WorkflowSelection eventDetails,  List<WorkflowSelection> custom)  $default,) {final _that = this;
switch (_that) {
case _RuntimeWorkflows():
return $default(_that.dashboard,_that.registration,_that.eventDetails,_that.custom);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WorkflowSelection dashboard,  WorkflowSelection? registration,  WorkflowSelection eventDetails,  List<WorkflowSelection> custom)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeWorkflows() when $default != null:
return $default(_that.dashboard,_that.registration,_that.eventDetails,_that.custom);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeWorkflows implements RuntimeWorkflows {
  const _RuntimeWorkflows({required this.dashboard, this.registration, required this.eventDetails, required  List<WorkflowSelection> custom}): _custom = custom;
  factory _RuntimeWorkflows.fromJson(Map<String, dynamic> json) => _$RuntimeWorkflowsFromJson(json);

@override final  WorkflowSelection dashboard;
@override final  WorkflowSelection? registration;
@override final  WorkflowSelection eventDetails;
 final  List<WorkflowSelection> _custom;
@override List<WorkflowSelection> get custom {
  if (_custom is EqualUnmodifiableListView) return _custom;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_custom);
}


/// Create a copy of RuntimeWorkflows
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeWorkflowsCopyWith<_RuntimeWorkflows> get copyWith => __$RuntimeWorkflowsCopyWithImpl<_RuntimeWorkflows>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeWorkflowsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeWorkflows&&(identical(other.dashboard, dashboard) || other.dashboard == dashboard)&&(identical(other.registration, registration) || other.registration == registration)&&(identical(other.eventDetails, eventDetails) || other.eventDetails == eventDetails)&&const DeepCollectionEquality().equals(other.custom, _custom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dashboard,registration,eventDetails,const DeepCollectionEquality().hash(_custom));
}

@override
String toString() {
    return 'RuntimeWorkflows(dashboard: $dashboard, registration: $registration, eventDetails: $eventDetails, custom: $custom)';
}


}

/// @nodoc
abstract mixin class _$RuntimeWorkflowsCopyWith<$Res> implements $RuntimeWorkflowsCopyWith<$Res> {
  factory _$RuntimeWorkflowsCopyWith(_RuntimeWorkflows value, $Res Function(_RuntimeWorkflows) _then) = __$RuntimeWorkflowsCopyWithImpl;
@override @useResult
$Res call({
 WorkflowSelection dashboard, WorkflowSelection? registration, WorkflowSelection eventDetails, List<WorkflowSelection> custom
});


@override $WorkflowSelectionCopyWith<$Res> get dashboard;@override $WorkflowSelectionCopyWith<$Res>? get registration;@override $WorkflowSelectionCopyWith<$Res> get eventDetails;

}
/// @nodoc
class __$RuntimeWorkflowsCopyWithImpl<$Res>
    implements _$RuntimeWorkflowsCopyWith<$Res> {
  __$RuntimeWorkflowsCopyWithImpl(this._self, this._then);

  final _RuntimeWorkflows _self;
  final $Res Function(_RuntimeWorkflows) _then;

/// Create a copy of RuntimeWorkflows
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dashboard = null,Object? registration = freezed,Object? eventDetails = null,Object? custom = null,}) {
  return _then(_RuntimeWorkflows(
dashboard: null == dashboard ? _self.dashboard : dashboard // ignore: cast_nullable_to_non_nullable
as WorkflowSelection,registration: freezed == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as WorkflowSelection?,eventDetails: null == eventDetails ? _self.eventDetails : eventDetails // ignore: cast_nullable_to_non_nullable
as WorkflowSelection,custom: null == custom ? _self._custom : custom // ignore: cast_nullable_to_non_nullable
as List<WorkflowSelection>,
  ));
}

/// Create a copy of RuntimeWorkflows
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionCopyWith<$Res> get dashboard {
  
  return $WorkflowSelectionCopyWith<$Res>(_self.dashboard, (value) {
    return _then(_self.copyWith(dashboard: value));
  });
}/// Create a copy of RuntimeWorkflows
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionCopyWith<$Res>? get registration {
    if (_self.registration == null) {
    return null;
  }

  return $WorkflowSelectionCopyWith<$Res>(_self.registration!, (value) {
    return _then(_self.copyWith(registration: value));
  });
}/// Create a copy of RuntimeWorkflows
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionCopyWith<$Res> get eventDetails {
  
  return $WorkflowSelectionCopyWith<$Res>(_self.eventDetails, (value) {
    return _then(_self.copyWith(eventDetails: value));
  });
}
}

// dart format on
