// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'runtime.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RuntimeSettings {

 Environments get environments; Branding get branding; LocalizationConfig get localization; AuthSettings get auth; Features? get features; NavigationConfig get navigation; WorkflowSelections get workflows; LegalLinks get links;
/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RuntimeSettingsCopyWith<RuntimeSettings> get copyWith => _$RuntimeSettingsCopyWithImpl<RuntimeSettings>(this as RuntimeSettings, _$identity);

  /// Serializes this RuntimeSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RuntimeSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RuntimeSettings&&(identical(other.environments, _this.environments) || other.environments == _this.environments)&&(identical(other.branding, _this.branding) || other.branding == _this.branding)&&(identical(other.localization, _this.localization) || other.localization == _this.localization)&&(identical(other.auth, _this.auth) || other.auth == _this.auth)&&(identical(other.features, _this.features) || other.features == _this.features)&&(identical(other.navigation, _this.navigation) || other.navigation == _this.navigation)&&(identical(other.workflows, _this.workflows) || other.workflows == _this.workflows)&&(identical(other.links, _this.links) || other.links == _this.links));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RuntimeSettings;
  return Object.hash(runtimeType,_this.environments,_this.branding,_this.localization,_this.auth,_this.features,_this.navigation,_this.workflows,_this.links);
}

@override
String toString() {
  final _this = this as RuntimeSettings;
  return 'RuntimeSettings(environments: ${_this.environments}, branding: ${_this.branding}, localization: ${_this.localization}, auth: ${_this.auth}, features: ${_this.features}, navigation: ${_this.navigation}, workflows: ${_this.workflows}, links: ${_this.links})';
}


}

/// @nodoc
abstract mixin class $RuntimeSettingsCopyWith<$Res>  {
  factory $RuntimeSettingsCopyWith(RuntimeSettings value, $Res Function(RuntimeSettings) _then) = _$RuntimeSettingsCopyWithImpl;
@useResult
$Res call({
 Environments environments, Branding branding, LocalizationConfig localization, AuthSettings auth, Features? features, NavigationConfig navigation, WorkflowSelections workflows, LegalLinks links
});


$EnvironmentsCopyWith<$Res> get environments;$BrandingCopyWith<$Res> get branding;$LocalizationConfigCopyWith<$Res> get localization;$AuthSettingsCopyWith<$Res> get auth;$FeaturesCopyWith<$Res>? get features;$NavigationConfigCopyWith<$Res> get navigation;$WorkflowSelectionsCopyWith<$Res> get workflows;$LegalLinksCopyWith<$Res> get links;

}
/// @nodoc
class _$RuntimeSettingsCopyWithImpl<$Res>
    implements $RuntimeSettingsCopyWith<$Res> {
  _$RuntimeSettingsCopyWithImpl(this._self, this._then);

  final RuntimeSettings _self;
  final $Res Function(RuntimeSettings) _then;

/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? environments = null,Object? branding = null,Object? localization = null,Object? auth = null,Object? features = freezed,Object? navigation = null,Object? workflows = null,Object? links = null,}) {
  return _then(RuntimeSettings(
environments: null == environments ? _self.environments : environments // ignore: cast_nullable_to_non_nullable
as Environments,branding: null == branding ? _self.branding : branding // ignore: cast_nullable_to_non_nullable
as Branding,localization: null == localization ? _self.localization : localization // ignore: cast_nullable_to_non_nullable
as LocalizationConfig,auth: null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as AuthSettings,features: freezed == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as Features?,navigation: null == navigation ? _self.navigation : navigation // ignore: cast_nullable_to_non_nullable
as NavigationConfig,workflows: null == workflows ? _self.workflows : workflows // ignore: cast_nullable_to_non_nullable
as WorkflowSelections,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as LegalLinks,
  ));
}
/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnvironmentsCopyWith<$Res> get environments {
  
  return $EnvironmentsCopyWith<$Res>(_self.environments, (value) {
    return _then(_self.copyWith(environments: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandingCopyWith<$Res> get branding {
  
  return $BrandingCopyWith<$Res>(_self.branding, (value) {
    return _then(_self.copyWith(branding: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizationConfigCopyWith<$Res> get localization {
  
  return $LocalizationConfigCopyWith<$Res>(_self.localization, (value) {
    return _then(_self.copyWith(localization: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthSettingsCopyWith<$Res> get auth {
  
  return $AuthSettingsCopyWith<$Res>(_self.auth, (value) {
    return _then(_self.copyWith(auth: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeaturesCopyWith<$Res>? get features {
    if (_self.features == null) {
    return null;
  }

  return $FeaturesCopyWith<$Res>(_self.features!, (value) {
    return _then(_self.copyWith(features: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NavigationConfigCopyWith<$Res> get navigation {
  
  return $NavigationConfigCopyWith<$Res>(_self.navigation, (value) {
    return _then(_self.copyWith(navigation: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionsCopyWith<$Res> get workflows {
  
  return $WorkflowSelectionsCopyWith<$Res>(_self.workflows, (value) {
    return _then(_self.copyWith(workflows: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LegalLinksCopyWith<$Res> get links {
  
  return $LegalLinksCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}
}


/// Adds pattern-matching-related methods to [RuntimeSettings].
extension RuntimeSettingsPatterns on RuntimeSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RuntimeSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RuntimeSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RuntimeSettings value)  $default,){
final _that = this;
switch (_that) {
case _RuntimeSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RuntimeSettings value)?  $default,){
final _that = this;
switch (_that) {
case _RuntimeSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Environments environments,  Branding branding,  LocalizationConfig localization,  AuthSettings auth,  Features? features,  NavigationConfig navigation,  WorkflowSelections workflows,  LegalLinks links)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RuntimeSettings() when $default != null:
return $default(_that.environments,_that.branding,_that.localization,_that.auth,_that.features,_that.navigation,_that.workflows,_that.links);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Environments environments,  Branding branding,  LocalizationConfig localization,  AuthSettings auth,  Features? features,  NavigationConfig navigation,  WorkflowSelections workflows,  LegalLinks links)  $default,) {final _that = this;
switch (_that) {
case _RuntimeSettings():
return $default(_that.environments,_that.branding,_that.localization,_that.auth,_that.features,_that.navigation,_that.workflows,_that.links);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Environments environments,  Branding branding,  LocalizationConfig localization,  AuthSettings auth,  Features? features,  NavigationConfig navigation,  WorkflowSelections workflows,  LegalLinks links)?  $default,) {final _that = this;
switch (_that) {
case _RuntimeSettings() when $default != null:
return $default(_that.environments,_that.branding,_that.localization,_that.auth,_that.features,_that.navigation,_that.workflows,_that.links);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RuntimeSettings implements RuntimeSettings {
  const _RuntimeSettings({required this.environments, required this.branding, required this.localization, required this.auth, this.features, required this.navigation, required this.workflows, required this.links});
  factory _RuntimeSettings.fromJson(Map<String, dynamic> json) => _$RuntimeSettingsFromJson(json);

@override final  Environments environments;
@override final  Branding branding;
@override final  LocalizationConfig localization;
@override final  AuthSettings auth;
@override final  Features? features;
@override final  NavigationConfig navigation;
@override final  WorkflowSelections workflows;
@override final  LegalLinks links;

/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RuntimeSettingsCopyWith<_RuntimeSettings> get copyWith => __$RuntimeSettingsCopyWithImpl<_RuntimeSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RuntimeSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RuntimeSettings&&(identical(other.environments, environments) || other.environments == environments)&&(identical(other.branding, branding) || other.branding == branding)&&(identical(other.localization, localization) || other.localization == localization)&&(identical(other.auth, auth) || other.auth == auth)&&(identical(other.features, features) || other.features == features)&&(identical(other.navigation, navigation) || other.navigation == navigation)&&(identical(other.workflows, workflows) || other.workflows == workflows)&&(identical(other.links, links) || other.links == links));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,environments,branding,localization,auth,features,navigation,workflows,links);
}

@override
String toString() {
    return 'RuntimeSettings(environments: $environments, branding: $branding, localization: $localization, auth: $auth, features: $features, navigation: $navigation, workflows: $workflows, links: $links)';
}


}

/// @nodoc
abstract mixin class _$RuntimeSettingsCopyWith<$Res> implements $RuntimeSettingsCopyWith<$Res> {
  factory _$RuntimeSettingsCopyWith(_RuntimeSettings value, $Res Function(_RuntimeSettings) _then) = __$RuntimeSettingsCopyWithImpl;
@override @useResult
$Res call({
 Environments environments, Branding branding, LocalizationConfig localization, AuthSettings auth, Features? features, NavigationConfig navigation, WorkflowSelections workflows, LegalLinks links
});


@override $EnvironmentsCopyWith<$Res> get environments;@override $BrandingCopyWith<$Res> get branding;@override $LocalizationConfigCopyWith<$Res> get localization;@override $AuthSettingsCopyWith<$Res> get auth;@override $FeaturesCopyWith<$Res>? get features;@override $NavigationConfigCopyWith<$Res> get navigation;@override $WorkflowSelectionsCopyWith<$Res> get workflows;@override $LegalLinksCopyWith<$Res> get links;

}
/// @nodoc
class __$RuntimeSettingsCopyWithImpl<$Res>
    implements _$RuntimeSettingsCopyWith<$Res> {
  __$RuntimeSettingsCopyWithImpl(this._self, this._then);

  final _RuntimeSettings _self;
  final $Res Function(_RuntimeSettings) _then;

/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? environments = null,Object? branding = null,Object? localization = null,Object? auth = null,Object? features = freezed,Object? navigation = null,Object? workflows = null,Object? links = null,}) {
  return _then(_RuntimeSettings(
environments: null == environments ? _self.environments : environments // ignore: cast_nullable_to_non_nullable
as Environments,branding: null == branding ? _self.branding : branding // ignore: cast_nullable_to_non_nullable
as Branding,localization: null == localization ? _self.localization : localization // ignore: cast_nullable_to_non_nullable
as LocalizationConfig,auth: null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as AuthSettings,features: freezed == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as Features?,navigation: null == navigation ? _self.navigation : navigation // ignore: cast_nullable_to_non_nullable
as NavigationConfig,workflows: null == workflows ? _self.workflows : workflows // ignore: cast_nullable_to_non_nullable
as WorkflowSelections,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as LegalLinks,
  ));
}

/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnvironmentsCopyWith<$Res> get environments {
  
  return $EnvironmentsCopyWith<$Res>(_self.environments, (value) {
    return _then(_self.copyWith(environments: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandingCopyWith<$Res> get branding {
  
  return $BrandingCopyWith<$Res>(_self.branding, (value) {
    return _then(_self.copyWith(branding: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizationConfigCopyWith<$Res> get localization {
  
  return $LocalizationConfigCopyWith<$Res>(_self.localization, (value) {
    return _then(_self.copyWith(localization: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthSettingsCopyWith<$Res> get auth {
  
  return $AuthSettingsCopyWith<$Res>(_self.auth, (value) {
    return _then(_self.copyWith(auth: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeaturesCopyWith<$Res>? get features {
    if (_self.features == null) {
    return null;
  }

  return $FeaturesCopyWith<$Res>(_self.features!, (value) {
    return _then(_self.copyWith(features: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NavigationConfigCopyWith<$Res> get navigation {
  
  return $NavigationConfigCopyWith<$Res>(_self.navigation, (value) {
    return _then(_self.copyWith(navigation: value));
  });
}/// Create a copy of RuntimeSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionsCopyWith<$Res> get workflows {
  
  return $WorkflowSelectionsCopyWith<$Res>(_self.workflows, (value) {
    return _then(_self.copyWith(workflows: value));
  });
}/// Create a copy of RuntimeSettings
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
mixin _$LocalizationConfig {

 String get defaultLocale; List<String> get supportedLocales;
/// Create a copy of LocalizationConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalizationConfigCopyWith<LocalizationConfig> get copyWith => _$LocalizationConfigCopyWithImpl<LocalizationConfig>(this as LocalizationConfig, _$identity);

  /// Serializes this LocalizationConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocalizationConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalizationConfig&&(identical(other.defaultLocale, _this.defaultLocale) || other.defaultLocale == _this.defaultLocale)&&const DeepCollectionEquality().equals(other.supportedLocales, _this.supportedLocales));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocalizationConfig;
  return Object.hash(runtimeType,_this.defaultLocale,const DeepCollectionEquality().hash(_this.supportedLocales));
}

@override
String toString() {
  final _this = this as LocalizationConfig;
  return 'LocalizationConfig(defaultLocale: ${_this.defaultLocale}, supportedLocales: ${_this.supportedLocales})';
}


}

/// @nodoc
abstract mixin class $LocalizationConfigCopyWith<$Res>  {
  factory $LocalizationConfigCopyWith(LocalizationConfig value, $Res Function(LocalizationConfig) _then) = _$LocalizationConfigCopyWithImpl;
@useResult
$Res call({
 String defaultLocale, List<String> supportedLocales
});




}
/// @nodoc
class _$LocalizationConfigCopyWithImpl<$Res>
    implements $LocalizationConfigCopyWith<$Res> {
  _$LocalizationConfigCopyWithImpl(this._self, this._then);

  final LocalizationConfig _self;
  final $Res Function(LocalizationConfig) _then;

/// Create a copy of LocalizationConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? defaultLocale = null,Object? supportedLocales = null,}) {
  return _then(LocalizationConfig(
defaultLocale: null == defaultLocale ? _self.defaultLocale : defaultLocale // ignore: cast_nullable_to_non_nullable
as String,supportedLocales: null == supportedLocales ? _self.supportedLocales : supportedLocales // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [LocalizationConfig].
extension LocalizationConfigPatterns on LocalizationConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocalizationConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocalizationConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocalizationConfig value)  $default,){
final _that = this;
switch (_that) {
case _LocalizationConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocalizationConfig value)?  $default,){
final _that = this;
switch (_that) {
case _LocalizationConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String defaultLocale,  List<String> supportedLocales)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocalizationConfig() when $default != null:
return $default(_that.defaultLocale,_that.supportedLocales);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String defaultLocale,  List<String> supportedLocales)  $default,) {final _that = this;
switch (_that) {
case _LocalizationConfig():
return $default(_that.defaultLocale,_that.supportedLocales);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String defaultLocale,  List<String> supportedLocales)?  $default,) {final _that = this;
switch (_that) {
case _LocalizationConfig() when $default != null:
return $default(_that.defaultLocale,_that.supportedLocales);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocalizationConfig implements LocalizationConfig {
  const _LocalizationConfig({required this.defaultLocale, required  List<String> supportedLocales}): _supportedLocales = supportedLocales;
  factory _LocalizationConfig.fromJson(Map<String, dynamic> json) => _$LocalizationConfigFromJson(json);

@override final  String defaultLocale;
 final  List<String> _supportedLocales;
@override List<String> get supportedLocales {
  if (_supportedLocales is EqualUnmodifiableListView) return _supportedLocales;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_supportedLocales);
}


/// Create a copy of LocalizationConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocalizationConfigCopyWith<_LocalizationConfig> get copyWith => __$LocalizationConfigCopyWithImpl<_LocalizationConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocalizationConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalizationConfig&&(identical(other.defaultLocale, defaultLocale) || other.defaultLocale == defaultLocale)&&const DeepCollectionEquality().equals(other.supportedLocales, _supportedLocales));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,defaultLocale,const DeepCollectionEquality().hash(_supportedLocales));
}

@override
String toString() {
    return 'LocalizationConfig(defaultLocale: $defaultLocale, supportedLocales: $supportedLocales)';
}


}

/// @nodoc
abstract mixin class _$LocalizationConfigCopyWith<$Res> implements $LocalizationConfigCopyWith<$Res> {
  factory _$LocalizationConfigCopyWith(_LocalizationConfig value, $Res Function(_LocalizationConfig) _then) = __$LocalizationConfigCopyWithImpl;
@override @useResult
$Res call({
 String defaultLocale, List<String> supportedLocales
});




}
/// @nodoc
class __$LocalizationConfigCopyWithImpl<$Res>
    implements _$LocalizationConfigCopyWith<$Res> {
  __$LocalizationConfigCopyWithImpl(this._self, this._then);

  final _LocalizationConfig _self;
  final $Res Function(_LocalizationConfig) _then;

/// Create a copy of LocalizationConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? defaultLocale = null,Object? supportedLocales = null,}) {
  return _then(_LocalizationConfig(
defaultLocale: null == defaultLocale ? _self.defaultLocale : defaultLocale // ignore: cast_nullable_to_non_nullable
as String,supportedLocales: null == supportedLocales ? _self._supportedLocales : supportedLocales // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$AuthSettings {

 List<Realm> get realms; bool? get allowAnonymousBrowsing; RealmLabels? get realmLabels;
/// Create a copy of AuthSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthSettingsCopyWith<AuthSettings> get copyWith => _$AuthSettingsCopyWithImpl<AuthSettings>(this as AuthSettings, _$identity);

  /// Serializes this AuthSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthSettings&&const DeepCollectionEquality().equals(other.realms, _this.realms)&&(identical(other.allowAnonymousBrowsing, _this.allowAnonymousBrowsing) || other.allowAnonymousBrowsing == _this.allowAnonymousBrowsing)&&(identical(other.realmLabels, _this.realmLabels) || other.realmLabels == _this.realmLabels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthSettings;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.realms),_this.allowAnonymousBrowsing,_this.realmLabels);
}

@override
String toString() {
  final _this = this as AuthSettings;
  return 'AuthSettings(realms: ${_this.realms}, allowAnonymousBrowsing: ${_this.allowAnonymousBrowsing}, realmLabels: ${_this.realmLabels})';
}


}

/// @nodoc
abstract mixin class $AuthSettingsCopyWith<$Res>  {
  factory $AuthSettingsCopyWith(AuthSettings value, $Res Function(AuthSettings) _then) = _$AuthSettingsCopyWithImpl;
@useResult
$Res call({
 List<Realm> realms, bool? allowAnonymousBrowsing, RealmLabels? realmLabels
});


$RealmLabelsCopyWith<$Res>? get realmLabels;

}
/// @nodoc
class _$AuthSettingsCopyWithImpl<$Res>
    implements $AuthSettingsCopyWith<$Res> {
  _$AuthSettingsCopyWithImpl(this._self, this._then);

  final AuthSettings _self;
  final $Res Function(AuthSettings) _then;

/// Create a copy of AuthSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? realms = null,Object? allowAnonymousBrowsing = freezed,Object? realmLabels = freezed,}) {
  return _then(AuthSettings(
realms: null == realms ? _self.realms : realms // ignore: cast_nullable_to_non_nullable
as List<Realm>,allowAnonymousBrowsing: freezed == allowAnonymousBrowsing ? _self.allowAnonymousBrowsing : allowAnonymousBrowsing // ignore: cast_nullable_to_non_nullable
as bool?,realmLabels: freezed == realmLabels ? _self.realmLabels : realmLabels // ignore: cast_nullable_to_non_nullable
as RealmLabels?,
  ));
}
/// Create a copy of AuthSettings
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


/// Adds pattern-matching-related methods to [AuthSettings].
extension AuthSettingsPatterns on AuthSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthSettings value)  $default,){
final _that = this;
switch (_that) {
case _AuthSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AuthSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Realm> realms,  bool? allowAnonymousBrowsing,  RealmLabels? realmLabels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthSettings() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Realm> realms,  bool? allowAnonymousBrowsing,  RealmLabels? realmLabels)  $default,) {final _that = this;
switch (_that) {
case _AuthSettings():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Realm> realms,  bool? allowAnonymousBrowsing,  RealmLabels? realmLabels)?  $default,) {final _that = this;
switch (_that) {
case _AuthSettings() when $default != null:
return $default(_that.realms,_that.allowAnonymousBrowsing,_that.realmLabels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthSettings implements AuthSettings {
  const _AuthSettings({required  List<Realm> realms, this.allowAnonymousBrowsing, this.realmLabels}): _realms = realms;
  factory _AuthSettings.fromJson(Map<String, dynamic> json) => _$AuthSettingsFromJson(json);

 final  List<Realm> _realms;
@override List<Realm> get realms {
  if (_realms is EqualUnmodifiableListView) return _realms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_realms);
}

@override final  bool? allowAnonymousBrowsing;
@override final  RealmLabels? realmLabels;

/// Create a copy of AuthSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthSettingsCopyWith<_AuthSettings> get copyWith => __$AuthSettingsCopyWithImpl<_AuthSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthSettings&&const DeepCollectionEquality().equals(other.realms, _realms)&&(identical(other.allowAnonymousBrowsing, allowAnonymousBrowsing) || other.allowAnonymousBrowsing == allowAnonymousBrowsing)&&(identical(other.realmLabels, realmLabels) || other.realmLabels == realmLabels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_realms),allowAnonymousBrowsing,realmLabels);
}

@override
String toString() {
    return 'AuthSettings(realms: $realms, allowAnonymousBrowsing: $allowAnonymousBrowsing, realmLabels: $realmLabels)';
}


}

/// @nodoc
abstract mixin class _$AuthSettingsCopyWith<$Res> implements $AuthSettingsCopyWith<$Res> {
  factory _$AuthSettingsCopyWith(_AuthSettings value, $Res Function(_AuthSettings) _then) = __$AuthSettingsCopyWithImpl;
@override @useResult
$Res call({
 List<Realm> realms, bool? allowAnonymousBrowsing, RealmLabels? realmLabels
});


@override $RealmLabelsCopyWith<$Res>? get realmLabels;

}
/// @nodoc
class __$AuthSettingsCopyWithImpl<$Res>
    implements _$AuthSettingsCopyWith<$Res> {
  __$AuthSettingsCopyWithImpl(this._self, this._then);

  final _AuthSettings _self;
  final $Res Function(_AuthSettings) _then;

/// Create a copy of AuthSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? realms = null,Object? allowAnonymousBrowsing = freezed,Object? realmLabels = freezed,}) {
  return _then(_AuthSettings(
realms: null == realms ? _self._realms : realms // ignore: cast_nullable_to_non_nullable
as List<Realm>,allowAnonymousBrowsing: freezed == allowAnonymousBrowsing ? _self.allowAnonymousBrowsing : allowAnonymousBrowsing // ignore: cast_nullable_to_non_nullable
as bool?,realmLabels: freezed == realmLabels ? _self.realmLabels : realmLabels // ignore: cast_nullable_to_non_nullable
as RealmLabels?,
  ));
}

/// Create a copy of AuthSettings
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
mixin _$RealmLabels {

 Map<String, String>? get global; Map<String, String>? get organization;
/// Create a copy of RealmLabels
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RealmLabelsCopyWith<RealmLabels> get copyWith => _$RealmLabelsCopyWithImpl<RealmLabels>(this as RealmLabels, _$identity);

  /// Serializes this RealmLabels to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RealmLabels;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RealmLabels&&const DeepCollectionEquality().equals(other.global, _this.global)&&const DeepCollectionEquality().equals(other.organization, _this.organization));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RealmLabels;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.global),const DeepCollectionEquality().hash(_this.organization));
}

@override
String toString() {
  final _this = this as RealmLabels;
  return 'RealmLabels(global: ${_this.global}, organization: ${_this.organization})';
}


}

/// @nodoc
abstract mixin class $RealmLabelsCopyWith<$Res>  {
  factory $RealmLabelsCopyWith(RealmLabels value, $Res Function(RealmLabels) _then) = _$RealmLabelsCopyWithImpl;
@useResult
$Res call({
 Map<String, String>? global, Map<String, String>? organization
});




}
/// @nodoc
class _$RealmLabelsCopyWithImpl<$Res>
    implements $RealmLabelsCopyWith<$Res> {
  _$RealmLabelsCopyWithImpl(this._self, this._then);

  final RealmLabels _self;
  final $Res Function(RealmLabels) _then;

/// Create a copy of RealmLabels
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? global = freezed,Object? organization = freezed,}) {
  return _then(RealmLabels(
global: freezed == global ? _self.global : global // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,organization: freezed == organization ? _self.organization : organization // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [RealmLabels].
extension RealmLabelsPatterns on RealmLabels {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RealmLabels value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RealmLabels() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RealmLabels value)  $default,){
final _that = this;
switch (_that) {
case _RealmLabels():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RealmLabels value)?  $default,){
final _that = this;
switch (_that) {
case _RealmLabels() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, String>? global,  Map<String, String>? organization)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RealmLabels() when $default != null:
return $default(_that.global,_that.organization);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, String>? global,  Map<String, String>? organization)  $default,) {final _that = this;
switch (_that) {
case _RealmLabels():
return $default(_that.global,_that.organization);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, String>? global,  Map<String, String>? organization)?  $default,) {final _that = this;
switch (_that) {
case _RealmLabels() when $default != null:
return $default(_that.global,_that.organization);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RealmLabels implements RealmLabels {
  const _RealmLabels({ Map<String, String>? global,  Map<String, String>? organization}): _global = global,_organization = organization;
  factory _RealmLabels.fromJson(Map<String, dynamic> json) => _$RealmLabelsFromJson(json);

 final  Map<String, String>? _global;
@override Map<String, String>? get global {
  final value = _global;
  if (value == null) return null;
  if (_global is EqualUnmodifiableMapView) return _global;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, String>? _organization;
@override Map<String, String>? get organization {
  final value = _organization;
  if (value == null) return null;
  if (_organization is EqualUnmodifiableMapView) return _organization;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of RealmLabels
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RealmLabelsCopyWith<_RealmLabels> get copyWith => __$RealmLabelsCopyWithImpl<_RealmLabels>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RealmLabelsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RealmLabels&&const DeepCollectionEquality().equals(other.global, _global)&&const DeepCollectionEquality().equals(other.organization, _organization));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_global),const DeepCollectionEquality().hash(_organization));
}

@override
String toString() {
    return 'RealmLabels(global: $global, organization: $organization)';
}


}

/// @nodoc
abstract mixin class _$RealmLabelsCopyWith<$Res> implements $RealmLabelsCopyWith<$Res> {
  factory _$RealmLabelsCopyWith(_RealmLabels value, $Res Function(_RealmLabels) _then) = __$RealmLabelsCopyWithImpl;
@override @useResult
$Res call({
 Map<String, String>? global, Map<String, String>? organization
});




}
/// @nodoc
class __$RealmLabelsCopyWithImpl<$Res>
    implements _$RealmLabelsCopyWith<$Res> {
  __$RealmLabelsCopyWithImpl(this._self, this._then);

  final _RealmLabels _self;
  final $Res Function(_RealmLabels) _then;

/// Create a copy of RealmLabels
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? global = freezed,Object? organization = freezed,}) {
  return _then(_RealmLabels(
global: freezed == global ? _self._global : global // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,organization: freezed == organization ? _self._organization : organization // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}


}


/// @nodoc
mixin _$WorkflowSelections {

 WorkflowSelection get dashboard; WorkflowSelection? get registration; WorkflowSelection get eventDetails; List<WorkflowSelection>? get custom;
/// Create a copy of WorkflowSelections
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkflowSelectionsCopyWith<WorkflowSelections> get copyWith => _$WorkflowSelectionsCopyWithImpl<WorkflowSelections>(this as WorkflowSelections, _$identity);

  /// Serializes this WorkflowSelections to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkflowSelections;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkflowSelections&&(identical(other.dashboard, _this.dashboard) || other.dashboard == _this.dashboard)&&(identical(other.registration, _this.registration) || other.registration == _this.registration)&&(identical(other.eventDetails, _this.eventDetails) || other.eventDetails == _this.eventDetails)&&const DeepCollectionEquality().equals(other.custom, _this.custom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkflowSelections;
  return Object.hash(runtimeType,_this.dashboard,_this.registration,_this.eventDetails,const DeepCollectionEquality().hash(_this.custom));
}

@override
String toString() {
  final _this = this as WorkflowSelections;
  return 'WorkflowSelections(dashboard: ${_this.dashboard}, registration: ${_this.registration}, eventDetails: ${_this.eventDetails}, custom: ${_this.custom})';
}


}

/// @nodoc
abstract mixin class $WorkflowSelectionsCopyWith<$Res>  {
  factory $WorkflowSelectionsCopyWith(WorkflowSelections value, $Res Function(WorkflowSelections) _then) = _$WorkflowSelectionsCopyWithImpl;
@useResult
$Res call({
 WorkflowSelection dashboard, WorkflowSelection? registration, WorkflowSelection eventDetails, List<WorkflowSelection>? custom
});


$WorkflowSelectionCopyWith<$Res> get dashboard;$WorkflowSelectionCopyWith<$Res>? get registration;$WorkflowSelectionCopyWith<$Res> get eventDetails;

}
/// @nodoc
class _$WorkflowSelectionsCopyWithImpl<$Res>
    implements $WorkflowSelectionsCopyWith<$Res> {
  _$WorkflowSelectionsCopyWithImpl(this._self, this._then);

  final WorkflowSelections _self;
  final $Res Function(WorkflowSelections) _then;

/// Create a copy of WorkflowSelections
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dashboard = null,Object? registration = freezed,Object? eventDetails = null,Object? custom = freezed,}) {
  return _then(WorkflowSelections(
dashboard: null == dashboard ? _self.dashboard : dashboard // ignore: cast_nullable_to_non_nullable
as WorkflowSelection,registration: freezed == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as WorkflowSelection?,eventDetails: null == eventDetails ? _self.eventDetails : eventDetails // ignore: cast_nullable_to_non_nullable
as WorkflowSelection,custom: freezed == custom ? _self.custom : custom // ignore: cast_nullable_to_non_nullable
as List<WorkflowSelection>?,
  ));
}
/// Create a copy of WorkflowSelections
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionCopyWith<$Res> get dashboard {
  
  return $WorkflowSelectionCopyWith<$Res>(_self.dashboard, (value) {
    return _then(_self.copyWith(dashboard: value));
  });
}/// Create a copy of WorkflowSelections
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
}/// Create a copy of WorkflowSelections
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionCopyWith<$Res> get eventDetails {
  
  return $WorkflowSelectionCopyWith<$Res>(_self.eventDetails, (value) {
    return _then(_self.copyWith(eventDetails: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkflowSelections].
extension WorkflowSelectionsPatterns on WorkflowSelections {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkflowSelections value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkflowSelections() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkflowSelections value)  $default,){
final _that = this;
switch (_that) {
case _WorkflowSelections():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkflowSelections value)?  $default,){
final _that = this;
switch (_that) {
case _WorkflowSelections() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WorkflowSelection dashboard,  WorkflowSelection? registration,  WorkflowSelection eventDetails,  List<WorkflowSelection>? custom)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkflowSelections() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WorkflowSelection dashboard,  WorkflowSelection? registration,  WorkflowSelection eventDetails,  List<WorkflowSelection>? custom)  $default,) {final _that = this;
switch (_that) {
case _WorkflowSelections():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WorkflowSelection dashboard,  WorkflowSelection? registration,  WorkflowSelection eventDetails,  List<WorkflowSelection>? custom)?  $default,) {final _that = this;
switch (_that) {
case _WorkflowSelections() when $default != null:
return $default(_that.dashboard,_that.registration,_that.eventDetails,_that.custom);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkflowSelections implements WorkflowSelections {
  const _WorkflowSelections({required this.dashboard, this.registration, required this.eventDetails,  List<WorkflowSelection>? custom}): _custom = custom;
  factory _WorkflowSelections.fromJson(Map<String, dynamic> json) => _$WorkflowSelectionsFromJson(json);

@override final  WorkflowSelection dashboard;
@override final  WorkflowSelection? registration;
@override final  WorkflowSelection eventDetails;
 final  List<WorkflowSelection>? _custom;
@override List<WorkflowSelection>? get custom {
  final value = _custom;
  if (value == null) return null;
  if (_custom is EqualUnmodifiableListView) return _custom;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of WorkflowSelections
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkflowSelectionsCopyWith<_WorkflowSelections> get copyWith => __$WorkflowSelectionsCopyWithImpl<_WorkflowSelections>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkflowSelectionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkflowSelections&&(identical(other.dashboard, dashboard) || other.dashboard == dashboard)&&(identical(other.registration, registration) || other.registration == registration)&&(identical(other.eventDetails, eventDetails) || other.eventDetails == eventDetails)&&const DeepCollectionEquality().equals(other.custom, _custom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dashboard,registration,eventDetails,const DeepCollectionEquality().hash(_custom));
}

@override
String toString() {
    return 'WorkflowSelections(dashboard: $dashboard, registration: $registration, eventDetails: $eventDetails, custom: $custom)';
}


}

/// @nodoc
abstract mixin class _$WorkflowSelectionsCopyWith<$Res> implements $WorkflowSelectionsCopyWith<$Res> {
  factory _$WorkflowSelectionsCopyWith(_WorkflowSelections value, $Res Function(_WorkflowSelections) _then) = __$WorkflowSelectionsCopyWithImpl;
@override @useResult
$Res call({
 WorkflowSelection dashboard, WorkflowSelection? registration, WorkflowSelection eventDetails, List<WorkflowSelection>? custom
});


@override $WorkflowSelectionCopyWith<$Res> get dashboard;@override $WorkflowSelectionCopyWith<$Res>? get registration;@override $WorkflowSelectionCopyWith<$Res> get eventDetails;

}
/// @nodoc
class __$WorkflowSelectionsCopyWithImpl<$Res>
    implements _$WorkflowSelectionsCopyWith<$Res> {
  __$WorkflowSelectionsCopyWithImpl(this._self, this._then);

  final _WorkflowSelections _self;
  final $Res Function(_WorkflowSelections) _then;

/// Create a copy of WorkflowSelections
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dashboard = null,Object? registration = freezed,Object? eventDetails = null,Object? custom = freezed,}) {
  return _then(_WorkflowSelections(
dashboard: null == dashboard ? _self.dashboard : dashboard // ignore: cast_nullable_to_non_nullable
as WorkflowSelection,registration: freezed == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as WorkflowSelection?,eventDetails: null == eventDetails ? _self.eventDetails : eventDetails // ignore: cast_nullable_to_non_nullable
as WorkflowSelection,custom: freezed == custom ? _self._custom : custom // ignore: cast_nullable_to_non_nullable
as List<WorkflowSelection>?,
  ));
}

/// Create a copy of WorkflowSelections
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionCopyWith<$Res> get dashboard {
  
  return $WorkflowSelectionCopyWith<$Res>(_self.dashboard, (value) {
    return _then(_self.copyWith(dashboard: value));
  });
}/// Create a copy of WorkflowSelections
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
}/// Create a copy of WorkflowSelections
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkflowSelectionCopyWith<$Res> get eventDetails {
  
  return $WorkflowSelectionCopyWith<$Res>(_self.eventDetails, (value) {
    return _then(_self.copyWith(eventDetails: value));
  });
}
}


/// @nodoc
mixin _$WorkflowSelection {

 String get id; Map<String, Object?> get params;
/// Create a copy of WorkflowSelection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkflowSelectionCopyWith<WorkflowSelection> get copyWith => _$WorkflowSelectionCopyWithImpl<WorkflowSelection>(this as WorkflowSelection, _$identity);

  /// Serializes this WorkflowSelection to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkflowSelection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkflowSelection&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.params, _this.params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkflowSelection;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.params));
}

@override
String toString() {
  final _this = this as WorkflowSelection;
  return 'WorkflowSelection(id: ${_this.id}, params: ${_this.params})';
}


}

/// @nodoc
abstract mixin class $WorkflowSelectionCopyWith<$Res>  {
  factory $WorkflowSelectionCopyWith(WorkflowSelection value, $Res Function(WorkflowSelection) _then) = _$WorkflowSelectionCopyWithImpl;
@useResult
$Res call({
 String id, Map<String, Object?> params
});




}
/// @nodoc
class _$WorkflowSelectionCopyWithImpl<$Res>
    implements $WorkflowSelectionCopyWith<$Res> {
  _$WorkflowSelectionCopyWithImpl(this._self, this._then);

  final WorkflowSelection _self;
  final $Res Function(WorkflowSelection) _then;

/// Create a copy of WorkflowSelection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? params = null,}) {
  return _then(WorkflowSelection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkflowSelection].
extension WorkflowSelectionPatterns on WorkflowSelection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkflowSelection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkflowSelection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkflowSelection value)  $default,){
final _that = this;
switch (_that) {
case _WorkflowSelection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkflowSelection value)?  $default,){
final _that = this;
switch (_that) {
case _WorkflowSelection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Map<String, Object?> params)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkflowSelection() when $default != null:
return $default(_that.id,_that.params);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Map<String, Object?> params)  $default,) {final _that = this;
switch (_that) {
case _WorkflowSelection():
return $default(_that.id,_that.params);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Map<String, Object?> params)?  $default,) {final _that = this;
switch (_that) {
case _WorkflowSelection() when $default != null:
return $default(_that.id,_that.params);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkflowSelection implements WorkflowSelection {
  const _WorkflowSelection({required this.id, required  Map<String, Object?> params}): _params = params;
  factory _WorkflowSelection.fromJson(Map<String, dynamic> json) => _$WorkflowSelectionFromJson(json);

@override final  String id;
 final  Map<String, Object?> _params;
@override Map<String, Object?> get params {
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_params);
}


/// Create a copy of WorkflowSelection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkflowSelectionCopyWith<_WorkflowSelection> get copyWith => __$WorkflowSelectionCopyWithImpl<_WorkflowSelection>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkflowSelectionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkflowSelection&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.params, _params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_params));
}

@override
String toString() {
    return 'WorkflowSelection(id: $id, params: $params)';
}


}

/// @nodoc
abstract mixin class _$WorkflowSelectionCopyWith<$Res> implements $WorkflowSelectionCopyWith<$Res> {
  factory _$WorkflowSelectionCopyWith(_WorkflowSelection value, $Res Function(_WorkflowSelection) _then) = __$WorkflowSelectionCopyWithImpl;
@override @useResult
$Res call({
 String id, Map<String, Object?> params
});




}
/// @nodoc
class __$WorkflowSelectionCopyWithImpl<$Res>
    implements _$WorkflowSelectionCopyWith<$Res> {
  __$WorkflowSelectionCopyWithImpl(this._self, this._then);

  final _WorkflowSelection _self;
  final $Res Function(_WorkflowSelection) _then;

/// Create a copy of WorkflowSelection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? params = null,}) {
  return _then(_WorkflowSelection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,params: null == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}


}


/// @nodoc
mixin _$LegalLinks {

 String get privacyPolicyUrl; String get termsUrl; String get supportEmail;
/// Create a copy of LegalLinks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LegalLinksCopyWith<LegalLinks> get copyWith => _$LegalLinksCopyWithImpl<LegalLinks>(this as LegalLinks, _$identity);

  /// Serializes this LegalLinks to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LegalLinks;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LegalLinks&&(identical(other.privacyPolicyUrl, _this.privacyPolicyUrl) || other.privacyPolicyUrl == _this.privacyPolicyUrl)&&(identical(other.termsUrl, _this.termsUrl) || other.termsUrl == _this.termsUrl)&&(identical(other.supportEmail, _this.supportEmail) || other.supportEmail == _this.supportEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LegalLinks;
  return Object.hash(runtimeType,_this.privacyPolicyUrl,_this.termsUrl,_this.supportEmail);
}

@override
String toString() {
  final _this = this as LegalLinks;
  return 'LegalLinks(privacyPolicyUrl: ${_this.privacyPolicyUrl}, termsUrl: ${_this.termsUrl}, supportEmail: ${_this.supportEmail})';
}


}

/// @nodoc
abstract mixin class $LegalLinksCopyWith<$Res>  {
  factory $LegalLinksCopyWith(LegalLinks value, $Res Function(LegalLinks) _then) = _$LegalLinksCopyWithImpl;
@useResult
$Res call({
 String privacyPolicyUrl, String termsUrl, String supportEmail
});




}
/// @nodoc
class _$LegalLinksCopyWithImpl<$Res>
    implements $LegalLinksCopyWith<$Res> {
  _$LegalLinksCopyWithImpl(this._self, this._then);

  final LegalLinks _self;
  final $Res Function(LegalLinks) _then;

/// Create a copy of LegalLinks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? privacyPolicyUrl = null,Object? termsUrl = null,Object? supportEmail = null,}) {
  return _then(LegalLinks(
privacyPolicyUrl: null == privacyPolicyUrl ? _self.privacyPolicyUrl : privacyPolicyUrl // ignore: cast_nullable_to_non_nullable
as String,termsUrl: null == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String,supportEmail: null == supportEmail ? _self.supportEmail : supportEmail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LegalLinks].
extension LegalLinksPatterns on LegalLinks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LegalLinks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LegalLinks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LegalLinks value)  $default,){
final _that = this;
switch (_that) {
case _LegalLinks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LegalLinks value)?  $default,){
final _that = this;
switch (_that) {
case _LegalLinks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String privacyPolicyUrl,  String termsUrl,  String supportEmail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LegalLinks() when $default != null:
return $default(_that.privacyPolicyUrl,_that.termsUrl,_that.supportEmail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String privacyPolicyUrl,  String termsUrl,  String supportEmail)  $default,) {final _that = this;
switch (_that) {
case _LegalLinks():
return $default(_that.privacyPolicyUrl,_that.termsUrl,_that.supportEmail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String privacyPolicyUrl,  String termsUrl,  String supportEmail)?  $default,) {final _that = this;
switch (_that) {
case _LegalLinks() when $default != null:
return $default(_that.privacyPolicyUrl,_that.termsUrl,_that.supportEmail);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LegalLinks implements LegalLinks {
  const _LegalLinks({required this.privacyPolicyUrl, required this.termsUrl, required this.supportEmail});
  factory _LegalLinks.fromJson(Map<String, dynamic> json) => _$LegalLinksFromJson(json);

@override final  String privacyPolicyUrl;
@override final  String termsUrl;
@override final  String supportEmail;

/// Create a copy of LegalLinks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LegalLinksCopyWith<_LegalLinks> get copyWith => __$LegalLinksCopyWithImpl<_LegalLinks>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LegalLinksToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LegalLinks&&(identical(other.privacyPolicyUrl, privacyPolicyUrl) || other.privacyPolicyUrl == privacyPolicyUrl)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.supportEmail, supportEmail) || other.supportEmail == supportEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,privacyPolicyUrl,termsUrl,supportEmail);
}

@override
String toString() {
    return 'LegalLinks(privacyPolicyUrl: $privacyPolicyUrl, termsUrl: $termsUrl, supportEmail: $supportEmail)';
}


}

/// @nodoc
abstract mixin class _$LegalLinksCopyWith<$Res> implements $LegalLinksCopyWith<$Res> {
  factory _$LegalLinksCopyWith(_LegalLinks value, $Res Function(_LegalLinks) _then) = __$LegalLinksCopyWithImpl;
@override @useResult
$Res call({
 String privacyPolicyUrl, String termsUrl, String supportEmail
});




}
/// @nodoc
class __$LegalLinksCopyWithImpl<$Res>
    implements _$LegalLinksCopyWith<$Res> {
  __$LegalLinksCopyWithImpl(this._self, this._then);

  final _LegalLinks _self;
  final $Res Function(_LegalLinks) _then;

/// Create a copy of LegalLinks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? privacyPolicyUrl = null,Object? termsUrl = null,Object? supportEmail = null,}) {
  return _then(_LegalLinks(
privacyPolicyUrl: null == privacyPolicyUrl ? _self.privacyPolicyUrl : privacyPolicyUrl // ignore: cast_nullable_to_non_nullable
as String,termsUrl: null == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String,supportEmail: null == supportEmail ? _self.supportEmail : supportEmail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
