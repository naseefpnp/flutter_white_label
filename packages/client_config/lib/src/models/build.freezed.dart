// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'build.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BuildConfig {

 AndroidBuild get android; IosBuild get ios; AppVersion get version; LauncherIcon get launcherIcon; SplashConfig? get splash; DemoBuild? get demo;
/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BuildConfigCopyWith<BuildConfig> get copyWith => _$BuildConfigCopyWithImpl<BuildConfig>(this as BuildConfig, _$identity);

  /// Serializes this BuildConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BuildConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BuildConfig&&(identical(other.android, _this.android) || other.android == _this.android)&&(identical(other.ios, _this.ios) || other.ios == _this.ios)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.launcherIcon, _this.launcherIcon) || other.launcherIcon == _this.launcherIcon)&&(identical(other.splash, _this.splash) || other.splash == _this.splash)&&(identical(other.demo, _this.demo) || other.demo == _this.demo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BuildConfig;
  return Object.hash(runtimeType,_this.android,_this.ios,_this.version,_this.launcherIcon,_this.splash,_this.demo);
}

@override
String toString() {
  final _this = this as BuildConfig;
  return 'BuildConfig(android: ${_this.android}, ios: ${_this.ios}, version: ${_this.version}, launcherIcon: ${_this.launcherIcon}, splash: ${_this.splash}, demo: ${_this.demo})';
}


}

/// @nodoc
abstract mixin class $BuildConfigCopyWith<$Res>  {
  factory $BuildConfigCopyWith(BuildConfig value, $Res Function(BuildConfig) _then) = _$BuildConfigCopyWithImpl;
@useResult
$Res call({
 AndroidBuild android, IosBuild ios, AppVersion version, LauncherIcon launcherIcon, SplashConfig? splash, DemoBuild? demo
});


$AndroidBuildCopyWith<$Res> get android;$IosBuildCopyWith<$Res> get ios;$AppVersionCopyWith<$Res> get version;$LauncherIconCopyWith<$Res> get launcherIcon;$SplashConfigCopyWith<$Res>? get splash;$DemoBuildCopyWith<$Res>? get demo;

}
/// @nodoc
class _$BuildConfigCopyWithImpl<$Res>
    implements $BuildConfigCopyWith<$Res> {
  _$BuildConfigCopyWithImpl(this._self, this._then);

  final BuildConfig _self;
  final $Res Function(BuildConfig) _then;

/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? android = null,Object? ios = null,Object? version = null,Object? launcherIcon = null,Object? splash = freezed,Object? demo = freezed,}) {
  return _then(BuildConfig(
android: null == android ? _self.android : android // ignore: cast_nullable_to_non_nullable
as AndroidBuild,ios: null == ios ? _self.ios : ios // ignore: cast_nullable_to_non_nullable
as IosBuild,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as AppVersion,launcherIcon: null == launcherIcon ? _self.launcherIcon : launcherIcon // ignore: cast_nullable_to_non_nullable
as LauncherIcon,splash: freezed == splash ? _self.splash : splash // ignore: cast_nullable_to_non_nullable
as SplashConfig?,demo: freezed == demo ? _self.demo : demo // ignore: cast_nullable_to_non_nullable
as DemoBuild?,
  ));
}
/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AndroidBuildCopyWith<$Res> get android {
  
  return $AndroidBuildCopyWith<$Res>(_self.android, (value) {
    return _then(_self.copyWith(android: value));
  });
}/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IosBuildCopyWith<$Res> get ios {
  
  return $IosBuildCopyWith<$Res>(_self.ios, (value) {
    return _then(_self.copyWith(ios: value));
  });
}/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppVersionCopyWith<$Res> get version {
  
  return $AppVersionCopyWith<$Res>(_self.version, (value) {
    return _then(_self.copyWith(version: value));
  });
}/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LauncherIconCopyWith<$Res> get launcherIcon {
  
  return $LauncherIconCopyWith<$Res>(_self.launcherIcon, (value) {
    return _then(_self.copyWith(launcherIcon: value));
  });
}/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SplashConfigCopyWith<$Res>? get splash {
    if (_self.splash == null) {
    return null;
  }

  return $SplashConfigCopyWith<$Res>(_self.splash!, (value) {
    return _then(_self.copyWith(splash: value));
  });
}/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DemoBuildCopyWith<$Res>? get demo {
    if (_self.demo == null) {
    return null;
  }

  return $DemoBuildCopyWith<$Res>(_self.demo!, (value) {
    return _then(_self.copyWith(demo: value));
  });
}
}


/// Adds pattern-matching-related methods to [BuildConfig].
extension BuildConfigPatterns on BuildConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BuildConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BuildConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BuildConfig value)  $default,){
final _that = this;
switch (_that) {
case _BuildConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BuildConfig value)?  $default,){
final _that = this;
switch (_that) {
case _BuildConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AndroidBuild android,  IosBuild ios,  AppVersion version,  LauncherIcon launcherIcon,  SplashConfig? splash,  DemoBuild? demo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BuildConfig() when $default != null:
return $default(_that.android,_that.ios,_that.version,_that.launcherIcon,_that.splash,_that.demo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AndroidBuild android,  IosBuild ios,  AppVersion version,  LauncherIcon launcherIcon,  SplashConfig? splash,  DemoBuild? demo)  $default,) {final _that = this;
switch (_that) {
case _BuildConfig():
return $default(_that.android,_that.ios,_that.version,_that.launcherIcon,_that.splash,_that.demo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AndroidBuild android,  IosBuild ios,  AppVersion version,  LauncherIcon launcherIcon,  SplashConfig? splash,  DemoBuild? demo)?  $default,) {final _that = this;
switch (_that) {
case _BuildConfig() when $default != null:
return $default(_that.android,_that.ios,_that.version,_that.launcherIcon,_that.splash,_that.demo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BuildConfig implements BuildConfig {
  const _BuildConfig({required this.android, required this.ios, required this.version, required this.launcherIcon, this.splash, this.demo});
  factory _BuildConfig.fromJson(Map<String, dynamic> json) => _$BuildConfigFromJson(json);

@override final  AndroidBuild android;
@override final  IosBuild ios;
@override final  AppVersion version;
@override final  LauncherIcon launcherIcon;
@override final  SplashConfig? splash;
@override final  DemoBuild? demo;

/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BuildConfigCopyWith<_BuildConfig> get copyWith => __$BuildConfigCopyWithImpl<_BuildConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BuildConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BuildConfig&&(identical(other.android, android) || other.android == android)&&(identical(other.ios, ios) || other.ios == ios)&&(identical(other.version, version) || other.version == version)&&(identical(other.launcherIcon, launcherIcon) || other.launcherIcon == launcherIcon)&&(identical(other.splash, splash) || other.splash == splash)&&(identical(other.demo, demo) || other.demo == demo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,android,ios,version,launcherIcon,splash,demo);
}

@override
String toString() {
    return 'BuildConfig(android: $android, ios: $ios, version: $version, launcherIcon: $launcherIcon, splash: $splash, demo: $demo)';
}


}

/// @nodoc
abstract mixin class _$BuildConfigCopyWith<$Res> implements $BuildConfigCopyWith<$Res> {
  factory _$BuildConfigCopyWith(_BuildConfig value, $Res Function(_BuildConfig) _then) = __$BuildConfigCopyWithImpl;
@override @useResult
$Res call({
 AndroidBuild android, IosBuild ios, AppVersion version, LauncherIcon launcherIcon, SplashConfig? splash, DemoBuild? demo
});


@override $AndroidBuildCopyWith<$Res> get android;@override $IosBuildCopyWith<$Res> get ios;@override $AppVersionCopyWith<$Res> get version;@override $LauncherIconCopyWith<$Res> get launcherIcon;@override $SplashConfigCopyWith<$Res>? get splash;@override $DemoBuildCopyWith<$Res>? get demo;

}
/// @nodoc
class __$BuildConfigCopyWithImpl<$Res>
    implements _$BuildConfigCopyWith<$Res> {
  __$BuildConfigCopyWithImpl(this._self, this._then);

  final _BuildConfig _self;
  final $Res Function(_BuildConfig) _then;

/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? android = null,Object? ios = null,Object? version = null,Object? launcherIcon = null,Object? splash = freezed,Object? demo = freezed,}) {
  return _then(_BuildConfig(
android: null == android ? _self.android : android // ignore: cast_nullable_to_non_nullable
as AndroidBuild,ios: null == ios ? _self.ios : ios // ignore: cast_nullable_to_non_nullable
as IosBuild,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as AppVersion,launcherIcon: null == launcherIcon ? _self.launcherIcon : launcherIcon // ignore: cast_nullable_to_non_nullable
as LauncherIcon,splash: freezed == splash ? _self.splash : splash // ignore: cast_nullable_to_non_nullable
as SplashConfig?,demo: freezed == demo ? _self.demo : demo // ignore: cast_nullable_to_non_nullable
as DemoBuild?,
  ));
}

/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AndroidBuildCopyWith<$Res> get android {
  
  return $AndroidBuildCopyWith<$Res>(_self.android, (value) {
    return _then(_self.copyWith(android: value));
  });
}/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IosBuildCopyWith<$Res> get ios {
  
  return $IosBuildCopyWith<$Res>(_self.ios, (value) {
    return _then(_self.copyWith(ios: value));
  });
}/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppVersionCopyWith<$Res> get version {
  
  return $AppVersionCopyWith<$Res>(_self.version, (value) {
    return _then(_self.copyWith(version: value));
  });
}/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LauncherIconCopyWith<$Res> get launcherIcon {
  
  return $LauncherIconCopyWith<$Res>(_self.launcherIcon, (value) {
    return _then(_self.copyWith(launcherIcon: value));
  });
}/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SplashConfigCopyWith<$Res>? get splash {
    if (_self.splash == null) {
    return null;
  }

  return $SplashConfigCopyWith<$Res>(_self.splash!, (value) {
    return _then(_self.copyWith(splash: value));
  });
}/// Create a copy of BuildConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DemoBuildCopyWith<$Res>? get demo {
    if (_self.demo == null) {
    return null;
  }

  return $DemoBuildCopyWith<$Res>(_self.demo!, (value) {
    return _then(_self.copyWith(demo: value));
  });
}
}


/// @nodoc
mixin _$AndroidBuild {

 String get applicationId;
/// Create a copy of AndroidBuild
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AndroidBuildCopyWith<AndroidBuild> get copyWith => _$AndroidBuildCopyWithImpl<AndroidBuild>(this as AndroidBuild, _$identity);

  /// Serializes this AndroidBuild to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AndroidBuild;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AndroidBuild&&(identical(other.applicationId, _this.applicationId) || other.applicationId == _this.applicationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AndroidBuild;
  return Object.hash(runtimeType,_this.applicationId);
}

@override
String toString() {
  final _this = this as AndroidBuild;
  return 'AndroidBuild(applicationId: ${_this.applicationId})';
}


}

/// @nodoc
abstract mixin class $AndroidBuildCopyWith<$Res>  {
  factory $AndroidBuildCopyWith(AndroidBuild value, $Res Function(AndroidBuild) _then) = _$AndroidBuildCopyWithImpl;
@useResult
$Res call({
 String applicationId
});




}
/// @nodoc
class _$AndroidBuildCopyWithImpl<$Res>
    implements $AndroidBuildCopyWith<$Res> {
  _$AndroidBuildCopyWithImpl(this._self, this._then);

  final AndroidBuild _self;
  final $Res Function(AndroidBuild) _then;

/// Create a copy of AndroidBuild
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? applicationId = null,}) {
  return _then(AndroidBuild(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AndroidBuild].
extension AndroidBuildPatterns on AndroidBuild {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AndroidBuild value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AndroidBuild() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AndroidBuild value)  $default,){
final _that = this;
switch (_that) {
case _AndroidBuild():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AndroidBuild value)?  $default,){
final _that = this;
switch (_that) {
case _AndroidBuild() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String applicationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AndroidBuild() when $default != null:
return $default(_that.applicationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String applicationId)  $default,) {final _that = this;
switch (_that) {
case _AndroidBuild():
return $default(_that.applicationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String applicationId)?  $default,) {final _that = this;
switch (_that) {
case _AndroidBuild() when $default != null:
return $default(_that.applicationId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AndroidBuild implements AndroidBuild {
  const _AndroidBuild({required this.applicationId});
  factory _AndroidBuild.fromJson(Map<String, dynamic> json) => _$AndroidBuildFromJson(json);

@override final  String applicationId;

/// Create a copy of AndroidBuild
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AndroidBuildCopyWith<_AndroidBuild> get copyWith => __$AndroidBuildCopyWithImpl<_AndroidBuild>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AndroidBuildToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AndroidBuild&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,applicationId);
}

@override
String toString() {
    return 'AndroidBuild(applicationId: $applicationId)';
}


}

/// @nodoc
abstract mixin class _$AndroidBuildCopyWith<$Res> implements $AndroidBuildCopyWith<$Res> {
  factory _$AndroidBuildCopyWith(_AndroidBuild value, $Res Function(_AndroidBuild) _then) = __$AndroidBuildCopyWithImpl;
@override @useResult
$Res call({
 String applicationId
});




}
/// @nodoc
class __$AndroidBuildCopyWithImpl<$Res>
    implements _$AndroidBuildCopyWith<$Res> {
  __$AndroidBuildCopyWithImpl(this._self, this._then);

  final _AndroidBuild _self;
  final $Res Function(_AndroidBuild) _then;

/// Create a copy of AndroidBuild
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? applicationId = null,}) {
  return _then(_AndroidBuild(
applicationId: null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$IosBuild {

 String get bundleId;
/// Create a copy of IosBuild
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IosBuildCopyWith<IosBuild> get copyWith => _$IosBuildCopyWithImpl<IosBuild>(this as IosBuild, _$identity);

  /// Serializes this IosBuild to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IosBuild;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IosBuild&&(identical(other.bundleId, _this.bundleId) || other.bundleId == _this.bundleId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IosBuild;
  return Object.hash(runtimeType,_this.bundleId);
}

@override
String toString() {
  final _this = this as IosBuild;
  return 'IosBuild(bundleId: ${_this.bundleId})';
}


}

/// @nodoc
abstract mixin class $IosBuildCopyWith<$Res>  {
  factory $IosBuildCopyWith(IosBuild value, $Res Function(IosBuild) _then) = _$IosBuildCopyWithImpl;
@useResult
$Res call({
 String bundleId
});




}
/// @nodoc
class _$IosBuildCopyWithImpl<$Res>
    implements $IosBuildCopyWith<$Res> {
  _$IosBuildCopyWithImpl(this._self, this._then);

  final IosBuild _self;
  final $Res Function(IosBuild) _then;

/// Create a copy of IosBuild
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bundleId = null,}) {
  return _then(IosBuild(
bundleId: null == bundleId ? _self.bundleId : bundleId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [IosBuild].
extension IosBuildPatterns on IosBuild {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IosBuild value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IosBuild() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IosBuild value)  $default,){
final _that = this;
switch (_that) {
case _IosBuild():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IosBuild value)?  $default,){
final _that = this;
switch (_that) {
case _IosBuild() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bundleId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IosBuild() when $default != null:
return $default(_that.bundleId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bundleId)  $default,) {final _that = this;
switch (_that) {
case _IosBuild():
return $default(_that.bundleId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bundleId)?  $default,) {final _that = this;
switch (_that) {
case _IosBuild() when $default != null:
return $default(_that.bundleId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IosBuild implements IosBuild {
  const _IosBuild({required this.bundleId});
  factory _IosBuild.fromJson(Map<String, dynamic> json) => _$IosBuildFromJson(json);

@override final  String bundleId;

/// Create a copy of IosBuild
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IosBuildCopyWith<_IosBuild> get copyWith => __$IosBuildCopyWithImpl<_IosBuild>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IosBuildToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IosBuild&&(identical(other.bundleId, bundleId) || other.bundleId == bundleId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bundleId);
}

@override
String toString() {
    return 'IosBuild(bundleId: $bundleId)';
}


}

/// @nodoc
abstract mixin class _$IosBuildCopyWith<$Res> implements $IosBuildCopyWith<$Res> {
  factory _$IosBuildCopyWith(_IosBuild value, $Res Function(_IosBuild) _then) = __$IosBuildCopyWithImpl;
@override @useResult
$Res call({
 String bundleId
});




}
/// @nodoc
class __$IosBuildCopyWithImpl<$Res>
    implements _$IosBuildCopyWith<$Res> {
  __$IosBuildCopyWithImpl(this._self, this._then);

  final _IosBuild _self;
  final $Res Function(_IosBuild) _then;

/// Create a copy of IosBuild
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bundleId = null,}) {
  return _then(_IosBuild(
bundleId: null == bundleId ? _self.bundleId : bundleId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AppVersion {

 String get name; int get buildNumber;
/// Create a copy of AppVersion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppVersionCopyWith<AppVersion> get copyWith => _$AppVersionCopyWithImpl<AppVersion>(this as AppVersion, _$identity);

  /// Serializes this AppVersion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppVersion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppVersion&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.buildNumber, _this.buildNumber) || other.buildNumber == _this.buildNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppVersion;
  return Object.hash(runtimeType,_this.name,_this.buildNumber);
}

@override
String toString() {
  final _this = this as AppVersion;
  return 'AppVersion(name: ${_this.name}, buildNumber: ${_this.buildNumber})';
}


}

/// @nodoc
abstract mixin class $AppVersionCopyWith<$Res>  {
  factory $AppVersionCopyWith(AppVersion value, $Res Function(AppVersion) _then) = _$AppVersionCopyWithImpl;
@useResult
$Res call({
 String name, int buildNumber
});




}
/// @nodoc
class _$AppVersionCopyWithImpl<$Res>
    implements $AppVersionCopyWith<$Res> {
  _$AppVersionCopyWithImpl(this._self, this._then);

  final AppVersion _self;
  final $Res Function(AppVersion) _then;

/// Create a copy of AppVersion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? buildNumber = null,}) {
  return _then(AppVersion(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,buildNumber: null == buildNumber ? _self.buildNumber : buildNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AppVersion].
extension AppVersionPatterns on AppVersion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppVersion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppVersion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppVersion value)  $default,){
final _that = this;
switch (_that) {
case _AppVersion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppVersion value)?  $default,){
final _that = this;
switch (_that) {
case _AppVersion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int buildNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppVersion() when $default != null:
return $default(_that.name,_that.buildNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int buildNumber)  $default,) {final _that = this;
switch (_that) {
case _AppVersion():
return $default(_that.name,_that.buildNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int buildNumber)?  $default,) {final _that = this;
switch (_that) {
case _AppVersion() when $default != null:
return $default(_that.name,_that.buildNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppVersion implements AppVersion {
  const _AppVersion({required this.name, required this.buildNumber});
  factory _AppVersion.fromJson(Map<String, dynamic> json) => _$AppVersionFromJson(json);

@override final  String name;
@override final  int buildNumber;

/// Create a copy of AppVersion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppVersionCopyWith<_AppVersion> get copyWith => __$AppVersionCopyWithImpl<_AppVersion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppVersionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppVersion&&(identical(other.name, name) || other.name == name)&&(identical(other.buildNumber, buildNumber) || other.buildNumber == buildNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,buildNumber);
}

@override
String toString() {
    return 'AppVersion(name: $name, buildNumber: $buildNumber)';
}


}

/// @nodoc
abstract mixin class _$AppVersionCopyWith<$Res> implements $AppVersionCopyWith<$Res> {
  factory _$AppVersionCopyWith(_AppVersion value, $Res Function(_AppVersion) _then) = __$AppVersionCopyWithImpl;
@override @useResult
$Res call({
 String name, int buildNumber
});




}
/// @nodoc
class __$AppVersionCopyWithImpl<$Res>
    implements _$AppVersionCopyWith<$Res> {
  __$AppVersionCopyWithImpl(this._self, this._then);

  final _AppVersion _self;
  final $Res Function(_AppVersion) _then;

/// Create a copy of AppVersion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? buildNumber = null,}) {
  return _then(_AppVersion(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,buildNumber: null == buildNumber ? _self.buildNumber : buildNumber // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LauncherIcon {

 String get source; AndroidLauncherIcon? get android;
/// Create a copy of LauncherIcon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LauncherIconCopyWith<LauncherIcon> get copyWith => _$LauncherIconCopyWithImpl<LauncherIcon>(this as LauncherIcon, _$identity);

  /// Serializes this LauncherIcon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LauncherIcon;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LauncherIcon&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.android, _this.android) || other.android == _this.android));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LauncherIcon;
  return Object.hash(runtimeType,_this.source,_this.android);
}

@override
String toString() {
  final _this = this as LauncherIcon;
  return 'LauncherIcon(source: ${_this.source}, android: ${_this.android})';
}


}

/// @nodoc
abstract mixin class $LauncherIconCopyWith<$Res>  {
  factory $LauncherIconCopyWith(LauncherIcon value, $Res Function(LauncherIcon) _then) = _$LauncherIconCopyWithImpl;
@useResult
$Res call({
 String source, AndroidLauncherIcon? android
});


$AndroidLauncherIconCopyWith<$Res>? get android;

}
/// @nodoc
class _$LauncherIconCopyWithImpl<$Res>
    implements $LauncherIconCopyWith<$Res> {
  _$LauncherIconCopyWithImpl(this._self, this._then);

  final LauncherIcon _self;
  final $Res Function(LauncherIcon) _then;

/// Create a copy of LauncherIcon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? android = freezed,}) {
  return _then(LauncherIcon(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,android: freezed == android ? _self.android : android // ignore: cast_nullable_to_non_nullable
as AndroidLauncherIcon?,
  ));
}
/// Create a copy of LauncherIcon
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AndroidLauncherIconCopyWith<$Res>? get android {
    if (_self.android == null) {
    return null;
  }

  return $AndroidLauncherIconCopyWith<$Res>(_self.android!, (value) {
    return _then(_self.copyWith(android: value));
  });
}
}


/// Adds pattern-matching-related methods to [LauncherIcon].
extension LauncherIconPatterns on LauncherIcon {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LauncherIcon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LauncherIcon() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LauncherIcon value)  $default,){
final _that = this;
switch (_that) {
case _LauncherIcon():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LauncherIcon value)?  $default,){
final _that = this;
switch (_that) {
case _LauncherIcon() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source,  AndroidLauncherIcon? android)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LauncherIcon() when $default != null:
return $default(_that.source,_that.android);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source,  AndroidLauncherIcon? android)  $default,) {final _that = this;
switch (_that) {
case _LauncherIcon():
return $default(_that.source,_that.android);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source,  AndroidLauncherIcon? android)?  $default,) {final _that = this;
switch (_that) {
case _LauncherIcon() when $default != null:
return $default(_that.source,_that.android);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LauncherIcon implements LauncherIcon {
  const _LauncherIcon({required this.source, this.android});
  factory _LauncherIcon.fromJson(Map<String, dynamic> json) => _$LauncherIconFromJson(json);

@override final  String source;
@override final  AndroidLauncherIcon? android;

/// Create a copy of LauncherIcon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LauncherIconCopyWith<_LauncherIcon> get copyWith => __$LauncherIconCopyWithImpl<_LauncherIcon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LauncherIconToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LauncherIcon&&(identical(other.source, source) || other.source == source)&&(identical(other.android, android) || other.android == android));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source,android);
}

@override
String toString() {
    return 'LauncherIcon(source: $source, android: $android)';
}


}

/// @nodoc
abstract mixin class _$LauncherIconCopyWith<$Res> implements $LauncherIconCopyWith<$Res> {
  factory _$LauncherIconCopyWith(_LauncherIcon value, $Res Function(_LauncherIcon) _then) = __$LauncherIconCopyWithImpl;
@override @useResult
$Res call({
 String source, AndroidLauncherIcon? android
});


@override $AndroidLauncherIconCopyWith<$Res>? get android;

}
/// @nodoc
class __$LauncherIconCopyWithImpl<$Res>
    implements _$LauncherIconCopyWith<$Res> {
  __$LauncherIconCopyWithImpl(this._self, this._then);

  final _LauncherIcon _self;
  final $Res Function(_LauncherIcon) _then;

/// Create a copy of LauncherIcon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? android = freezed,}) {
  return _then(_LauncherIcon(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,android: freezed == android ? _self.android : android // ignore: cast_nullable_to_non_nullable
as AndroidLauncherIcon?,
  ));
}

/// Create a copy of LauncherIcon
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AndroidLauncherIconCopyWith<$Res>? get android {
    if (_self.android == null) {
    return null;
  }

  return $AndroidLauncherIconCopyWith<$Res>(_self.android!, (value) {
    return _then(_self.copyWith(android: value));
  });
}
}


/// @nodoc
mixin _$AndroidLauncherIcon {

 String? get adaptiveForeground; String? get adaptiveBackgroundColor; String? get monochrome;
/// Create a copy of AndroidLauncherIcon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AndroidLauncherIconCopyWith<AndroidLauncherIcon> get copyWith => _$AndroidLauncherIconCopyWithImpl<AndroidLauncherIcon>(this as AndroidLauncherIcon, _$identity);

  /// Serializes this AndroidLauncherIcon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AndroidLauncherIcon;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AndroidLauncherIcon&&(identical(other.adaptiveForeground, _this.adaptiveForeground) || other.adaptiveForeground == _this.adaptiveForeground)&&(identical(other.adaptiveBackgroundColor, _this.adaptiveBackgroundColor) || other.adaptiveBackgroundColor == _this.adaptiveBackgroundColor)&&(identical(other.monochrome, _this.monochrome) || other.monochrome == _this.monochrome));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AndroidLauncherIcon;
  return Object.hash(runtimeType,_this.adaptiveForeground,_this.adaptiveBackgroundColor,_this.monochrome);
}

@override
String toString() {
  final _this = this as AndroidLauncherIcon;
  return 'AndroidLauncherIcon(adaptiveForeground: ${_this.adaptiveForeground}, adaptiveBackgroundColor: ${_this.adaptiveBackgroundColor}, monochrome: ${_this.monochrome})';
}


}

/// @nodoc
abstract mixin class $AndroidLauncherIconCopyWith<$Res>  {
  factory $AndroidLauncherIconCopyWith(AndroidLauncherIcon value, $Res Function(AndroidLauncherIcon) _then) = _$AndroidLauncherIconCopyWithImpl;
@useResult
$Res call({
 String? adaptiveForeground, String? adaptiveBackgroundColor, String? monochrome
});




}
/// @nodoc
class _$AndroidLauncherIconCopyWithImpl<$Res>
    implements $AndroidLauncherIconCopyWith<$Res> {
  _$AndroidLauncherIconCopyWithImpl(this._self, this._then);

  final AndroidLauncherIcon _self;
  final $Res Function(AndroidLauncherIcon) _then;

/// Create a copy of AndroidLauncherIcon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? adaptiveForeground = freezed,Object? adaptiveBackgroundColor = freezed,Object? monochrome = freezed,}) {
  return _then(AndroidLauncherIcon(
adaptiveForeground: freezed == adaptiveForeground ? _self.adaptiveForeground : adaptiveForeground // ignore: cast_nullable_to_non_nullable
as String?,adaptiveBackgroundColor: freezed == adaptiveBackgroundColor ? _self.adaptiveBackgroundColor : adaptiveBackgroundColor // ignore: cast_nullable_to_non_nullable
as String?,monochrome: freezed == monochrome ? _self.monochrome : monochrome // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AndroidLauncherIcon].
extension AndroidLauncherIconPatterns on AndroidLauncherIcon {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AndroidLauncherIcon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AndroidLauncherIcon() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AndroidLauncherIcon value)  $default,){
final _that = this;
switch (_that) {
case _AndroidLauncherIcon():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AndroidLauncherIcon value)?  $default,){
final _that = this;
switch (_that) {
case _AndroidLauncherIcon() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? adaptiveForeground,  String? adaptiveBackgroundColor,  String? monochrome)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AndroidLauncherIcon() when $default != null:
return $default(_that.adaptiveForeground,_that.adaptiveBackgroundColor,_that.monochrome);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? adaptiveForeground,  String? adaptiveBackgroundColor,  String? monochrome)  $default,) {final _that = this;
switch (_that) {
case _AndroidLauncherIcon():
return $default(_that.adaptiveForeground,_that.adaptiveBackgroundColor,_that.monochrome);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? adaptiveForeground,  String? adaptiveBackgroundColor,  String? monochrome)?  $default,) {final _that = this;
switch (_that) {
case _AndroidLauncherIcon() when $default != null:
return $default(_that.adaptiveForeground,_that.adaptiveBackgroundColor,_that.monochrome);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AndroidLauncherIcon implements AndroidLauncherIcon {
  const _AndroidLauncherIcon({this.adaptiveForeground, this.adaptiveBackgroundColor, this.monochrome});
  factory _AndroidLauncherIcon.fromJson(Map<String, dynamic> json) => _$AndroidLauncherIconFromJson(json);

@override final  String? adaptiveForeground;
@override final  String? adaptiveBackgroundColor;
@override final  String? monochrome;

/// Create a copy of AndroidLauncherIcon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AndroidLauncherIconCopyWith<_AndroidLauncherIcon> get copyWith => __$AndroidLauncherIconCopyWithImpl<_AndroidLauncherIcon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AndroidLauncherIconToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AndroidLauncherIcon&&(identical(other.adaptiveForeground, adaptiveForeground) || other.adaptiveForeground == adaptiveForeground)&&(identical(other.adaptiveBackgroundColor, adaptiveBackgroundColor) || other.adaptiveBackgroundColor == adaptiveBackgroundColor)&&(identical(other.monochrome, monochrome) || other.monochrome == monochrome));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,adaptiveForeground,adaptiveBackgroundColor,monochrome);
}

@override
String toString() {
    return 'AndroidLauncherIcon(adaptiveForeground: $adaptiveForeground, adaptiveBackgroundColor: $adaptiveBackgroundColor, monochrome: $monochrome)';
}


}

/// @nodoc
abstract mixin class _$AndroidLauncherIconCopyWith<$Res> implements $AndroidLauncherIconCopyWith<$Res> {
  factory _$AndroidLauncherIconCopyWith(_AndroidLauncherIcon value, $Res Function(_AndroidLauncherIcon) _then) = __$AndroidLauncherIconCopyWithImpl;
@override @useResult
$Res call({
 String? adaptiveForeground, String? adaptiveBackgroundColor, String? monochrome
});




}
/// @nodoc
class __$AndroidLauncherIconCopyWithImpl<$Res>
    implements _$AndroidLauncherIconCopyWith<$Res> {
  __$AndroidLauncherIconCopyWithImpl(this._self, this._then);

  final _AndroidLauncherIcon _self;
  final $Res Function(_AndroidLauncherIcon) _then;

/// Create a copy of AndroidLauncherIcon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? adaptiveForeground = freezed,Object? adaptiveBackgroundColor = freezed,Object? monochrome = freezed,}) {
  return _then(_AndroidLauncherIcon(
adaptiveForeground: freezed == adaptiveForeground ? _self.adaptiveForeground : adaptiveForeground // ignore: cast_nullable_to_non_nullable
as String?,adaptiveBackgroundColor: freezed == adaptiveBackgroundColor ? _self.adaptiveBackgroundColor : adaptiveBackgroundColor // ignore: cast_nullable_to_non_nullable
as String?,monochrome: freezed == monochrome ? _self.monochrome : monochrome // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SplashConfig {

 String? get backgroundColor; String? get image;
/// Create a copy of SplashConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplashConfigCopyWith<SplashConfig> get copyWith => _$SplashConfigCopyWithImpl<SplashConfig>(this as SplashConfig, _$identity);

  /// Serializes this SplashConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SplashConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashConfig&&(identical(other.backgroundColor, _this.backgroundColor) || other.backgroundColor == _this.backgroundColor)&&(identical(other.image, _this.image) || other.image == _this.image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SplashConfig;
  return Object.hash(runtimeType,_this.backgroundColor,_this.image);
}

@override
String toString() {
  final _this = this as SplashConfig;
  return 'SplashConfig(backgroundColor: ${_this.backgroundColor}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $SplashConfigCopyWith<$Res>  {
  factory $SplashConfigCopyWith(SplashConfig value, $Res Function(SplashConfig) _then) = _$SplashConfigCopyWithImpl;
@useResult
$Res call({
 String? backgroundColor, String? image
});




}
/// @nodoc
class _$SplashConfigCopyWithImpl<$Res>
    implements $SplashConfigCopyWith<$Res> {
  _$SplashConfigCopyWithImpl(this._self, this._then);

  final SplashConfig _self;
  final $Res Function(SplashConfig) _then;

/// Create a copy of SplashConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? backgroundColor = freezed,Object? image = freezed,}) {
  return _then(SplashConfig(
backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SplashConfig].
extension SplashConfigPatterns on SplashConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SplashConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SplashConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SplashConfig value)  $default,){
final _that = this;
switch (_that) {
case _SplashConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SplashConfig value)?  $default,){
final _that = this;
switch (_that) {
case _SplashConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? backgroundColor,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SplashConfig() when $default != null:
return $default(_that.backgroundColor,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? backgroundColor,  String? image)  $default,) {final _that = this;
switch (_that) {
case _SplashConfig():
return $default(_that.backgroundColor,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? backgroundColor,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _SplashConfig() when $default != null:
return $default(_that.backgroundColor,_that.image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SplashConfig implements SplashConfig {
  const _SplashConfig({this.backgroundColor, this.image});
  factory _SplashConfig.fromJson(Map<String, dynamic> json) => _$SplashConfigFromJson(json);

@override final  String? backgroundColor;
@override final  String? image;

/// Create a copy of SplashConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SplashConfigCopyWith<_SplashConfig> get copyWith => __$SplashConfigCopyWithImpl<_SplashConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SplashConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SplashConfig&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,backgroundColor,image);
}

@override
String toString() {
    return 'SplashConfig(backgroundColor: $backgroundColor, image: $image)';
}


}

/// @nodoc
abstract mixin class _$SplashConfigCopyWith<$Res> implements $SplashConfigCopyWith<$Res> {
  factory _$SplashConfigCopyWith(_SplashConfig value, $Res Function(_SplashConfig) _then) = __$SplashConfigCopyWithImpl;
@override @useResult
$Res call({
 String? backgroundColor, String? image
});




}
/// @nodoc
class __$SplashConfigCopyWithImpl<$Res>
    implements _$SplashConfigCopyWith<$Res> {
  __$SplashConfigCopyWithImpl(this._self, this._then);

  final _SplashConfig _self;
  final $Res Function(_SplashConfig) _then;

/// Create a copy of SplashConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? backgroundColor = freezed,Object? image = freezed,}) {
  return _then(_SplashConfig(
backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DemoBuild {

 String? get androidApplicationId; String? get iosBundleId; String? get displayName; bool? get iconBadge;
/// Create a copy of DemoBuild
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DemoBuildCopyWith<DemoBuild> get copyWith => _$DemoBuildCopyWithImpl<DemoBuild>(this as DemoBuild, _$identity);

  /// Serializes this DemoBuild to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DemoBuild;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DemoBuild&&(identical(other.androidApplicationId, _this.androidApplicationId) || other.androidApplicationId == _this.androidApplicationId)&&(identical(other.iosBundleId, _this.iosBundleId) || other.iosBundleId == _this.iosBundleId)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.iconBadge, _this.iconBadge) || other.iconBadge == _this.iconBadge));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DemoBuild;
  return Object.hash(runtimeType,_this.androidApplicationId,_this.iosBundleId,_this.displayName,_this.iconBadge);
}

@override
String toString() {
  final _this = this as DemoBuild;
  return 'DemoBuild(androidApplicationId: ${_this.androidApplicationId}, iosBundleId: ${_this.iosBundleId}, displayName: ${_this.displayName}, iconBadge: ${_this.iconBadge})';
}


}

/// @nodoc
abstract mixin class $DemoBuildCopyWith<$Res>  {
  factory $DemoBuildCopyWith(DemoBuild value, $Res Function(DemoBuild) _then) = _$DemoBuildCopyWithImpl;
@useResult
$Res call({
 String? androidApplicationId, String? iosBundleId, String? displayName, bool? iconBadge
});




}
/// @nodoc
class _$DemoBuildCopyWithImpl<$Res>
    implements $DemoBuildCopyWith<$Res> {
  _$DemoBuildCopyWithImpl(this._self, this._then);

  final DemoBuild _self;
  final $Res Function(DemoBuild) _then;

/// Create a copy of DemoBuild
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? androidApplicationId = freezed,Object? iosBundleId = freezed,Object? displayName = freezed,Object? iconBadge = freezed,}) {
  return _then(DemoBuild(
androidApplicationId: freezed == androidApplicationId ? _self.androidApplicationId : androidApplicationId // ignore: cast_nullable_to_non_nullable
as String?,iosBundleId: freezed == iosBundleId ? _self.iosBundleId : iosBundleId // ignore: cast_nullable_to_non_nullable
as String?,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,iconBadge: freezed == iconBadge ? _self.iconBadge : iconBadge // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [DemoBuild].
extension DemoBuildPatterns on DemoBuild {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DemoBuild value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DemoBuild() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DemoBuild value)  $default,){
final _that = this;
switch (_that) {
case _DemoBuild():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DemoBuild value)?  $default,){
final _that = this;
switch (_that) {
case _DemoBuild() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? androidApplicationId,  String? iosBundleId,  String? displayName,  bool? iconBadge)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DemoBuild() when $default != null:
return $default(_that.androidApplicationId,_that.iosBundleId,_that.displayName,_that.iconBadge);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? androidApplicationId,  String? iosBundleId,  String? displayName,  bool? iconBadge)  $default,) {final _that = this;
switch (_that) {
case _DemoBuild():
return $default(_that.androidApplicationId,_that.iosBundleId,_that.displayName,_that.iconBadge);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? androidApplicationId,  String? iosBundleId,  String? displayName,  bool? iconBadge)?  $default,) {final _that = this;
switch (_that) {
case _DemoBuild() when $default != null:
return $default(_that.androidApplicationId,_that.iosBundleId,_that.displayName,_that.iconBadge);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DemoBuild implements DemoBuild {
  const _DemoBuild({this.androidApplicationId, this.iosBundleId, this.displayName, this.iconBadge});
  factory _DemoBuild.fromJson(Map<String, dynamic> json) => _$DemoBuildFromJson(json);

@override final  String? androidApplicationId;
@override final  String? iosBundleId;
@override final  String? displayName;
@override final  bool? iconBadge;

/// Create a copy of DemoBuild
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DemoBuildCopyWith<_DemoBuild> get copyWith => __$DemoBuildCopyWithImpl<_DemoBuild>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DemoBuildToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DemoBuild&&(identical(other.androidApplicationId, androidApplicationId) || other.androidApplicationId == androidApplicationId)&&(identical(other.iosBundleId, iosBundleId) || other.iosBundleId == iosBundleId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.iconBadge, iconBadge) || other.iconBadge == iconBadge));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,androidApplicationId,iosBundleId,displayName,iconBadge);
}

@override
String toString() {
    return 'DemoBuild(androidApplicationId: $androidApplicationId, iosBundleId: $iosBundleId, displayName: $displayName, iconBadge: $iconBadge)';
}


}

/// @nodoc
abstract mixin class _$DemoBuildCopyWith<$Res> implements $DemoBuildCopyWith<$Res> {
  factory _$DemoBuildCopyWith(_DemoBuild value, $Res Function(_DemoBuild) _then) = __$DemoBuildCopyWithImpl;
@override @useResult
$Res call({
 String? androidApplicationId, String? iosBundleId, String? displayName, bool? iconBadge
});




}
/// @nodoc
class __$DemoBuildCopyWithImpl<$Res>
    implements _$DemoBuildCopyWith<$Res> {
  __$DemoBuildCopyWithImpl(this._self, this._then);

  final _DemoBuild _self;
  final $Res Function(_DemoBuild) _then;

/// Create a copy of DemoBuild
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? androidApplicationId = freezed,Object? iosBundleId = freezed,Object? displayName = freezed,Object? iconBadge = freezed,}) {
  return _then(_DemoBuild(
androidApplicationId: freezed == androidApplicationId ? _self.androidApplicationId : androidApplicationId // ignore: cast_nullable_to_non_nullable
as String?,iosBundleId: freezed == iosBundleId ? _self.iosBundleId : iosBundleId // ignore: cast_nullable_to_non_nullable
as String?,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,iconBadge: freezed == iconBadge ? _self.iconBadge : iconBadge // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
