// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'build_target.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppIdentity {

 String get androidApplicationId; String get iosBundleId; String get displayName;/// Whether launcher icons carry the "DEMO" band (demo identity only).
 bool get demoIconBadge;
/// Create a copy of AppIdentity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppIdentityCopyWith<AppIdentity> get copyWith => _$AppIdentityCopyWithImpl<AppIdentity>(this as AppIdentity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppIdentity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppIdentity&&(identical(other.androidApplicationId, _this.androidApplicationId) || other.androidApplicationId == _this.androidApplicationId)&&(identical(other.iosBundleId, _this.iosBundleId) || other.iosBundleId == _this.iosBundleId)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.demoIconBadge, _this.demoIconBadge) || other.demoIconBadge == _this.demoIconBadge));
}


@override
int get hashCode {
  final _this = this as AppIdentity;
  return Object.hash(runtimeType,_this.androidApplicationId,_this.iosBundleId,_this.displayName,_this.demoIconBadge);
}

@override
String toString() {
  final _this = this as AppIdentity;
  return 'AppIdentity(androidApplicationId: ${_this.androidApplicationId}, iosBundleId: ${_this.iosBundleId}, displayName: ${_this.displayName}, demoIconBadge: ${_this.demoIconBadge})';
}


}

/// @nodoc
abstract mixin class $AppIdentityCopyWith<$Res>  {
  factory $AppIdentityCopyWith(AppIdentity value, $Res Function(AppIdentity) _then) = _$AppIdentityCopyWithImpl;
@useResult
$Res call({
 String androidApplicationId, String iosBundleId, String displayName, bool demoIconBadge
});




}
/// @nodoc
class _$AppIdentityCopyWithImpl<$Res>
    implements $AppIdentityCopyWith<$Res> {
  _$AppIdentityCopyWithImpl(this._self, this._then);

  final AppIdentity _self;
  final $Res Function(AppIdentity) _then;

/// Create a copy of AppIdentity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? androidApplicationId = null,Object? iosBundleId = null,Object? displayName = null,Object? demoIconBadge = null,}) {
  return _then(AppIdentity(
androidApplicationId: null == androidApplicationId ? _self.androidApplicationId : androidApplicationId // ignore: cast_nullable_to_non_nullable
as String,iosBundleId: null == iosBundleId ? _self.iosBundleId : iosBundleId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,demoIconBadge: null == demoIconBadge ? _self.demoIconBadge : demoIconBadge // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppIdentity].
extension AppIdentityPatterns on AppIdentity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppIdentity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppIdentity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppIdentity value)  $default,){
final _that = this;
switch (_that) {
case _AppIdentity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppIdentity value)?  $default,){
final _that = this;
switch (_that) {
case _AppIdentity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String androidApplicationId,  String iosBundleId,  String displayName,  bool demoIconBadge)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppIdentity() when $default != null:
return $default(_that.androidApplicationId,_that.iosBundleId,_that.displayName,_that.demoIconBadge);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String androidApplicationId,  String iosBundleId,  String displayName,  bool demoIconBadge)  $default,) {final _that = this;
switch (_that) {
case _AppIdentity():
return $default(_that.androidApplicationId,_that.iosBundleId,_that.displayName,_that.demoIconBadge);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String androidApplicationId,  String iosBundleId,  String displayName,  bool demoIconBadge)?  $default,) {final _that = this;
switch (_that) {
case _AppIdentity() when $default != null:
return $default(_that.androidApplicationId,_that.iosBundleId,_that.displayName,_that.demoIconBadge);case _:
  return null;

}
}

}

/// @nodoc


class _AppIdentity implements AppIdentity {
  const _AppIdentity({required this.androidApplicationId, required this.iosBundleId, required this.displayName, required this.demoIconBadge});
  

@override final  String androidApplicationId;
@override final  String iosBundleId;
@override final  String displayName;
/// Whether launcher icons carry the "DEMO" band (demo identity only).
@override final  bool demoIconBadge;

/// Create a copy of AppIdentity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppIdentityCopyWith<_AppIdentity> get copyWith => __$AppIdentityCopyWithImpl<_AppIdentity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppIdentity&&(identical(other.androidApplicationId, androidApplicationId) || other.androidApplicationId == androidApplicationId)&&(identical(other.iosBundleId, iosBundleId) || other.iosBundleId == iosBundleId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.demoIconBadge, demoIconBadge) || other.demoIconBadge == demoIconBadge));
}


@override
int get hashCode {
    return Object.hash(runtimeType,androidApplicationId,iosBundleId,displayName,demoIconBadge);
}

@override
String toString() {
    return 'AppIdentity(androidApplicationId: $androidApplicationId, iosBundleId: $iosBundleId, displayName: $displayName, demoIconBadge: $demoIconBadge)';
}


}

/// @nodoc
abstract mixin class _$AppIdentityCopyWith<$Res> implements $AppIdentityCopyWith<$Res> {
  factory _$AppIdentityCopyWith(_AppIdentity value, $Res Function(_AppIdentity) _then) = __$AppIdentityCopyWithImpl;
@override @useResult
$Res call({
 String androidApplicationId, String iosBundleId, String displayName, bool demoIconBadge
});




}
/// @nodoc
class __$AppIdentityCopyWithImpl<$Res>
    implements _$AppIdentityCopyWith<$Res> {
  __$AppIdentityCopyWithImpl(this._self, this._then);

  final _AppIdentity _self;
  final $Res Function(_AppIdentity) _then;

/// Create a copy of AppIdentity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? androidApplicationId = null,Object? iosBundleId = null,Object? displayName = null,Object? demoIconBadge = null,}) {
  return _then(_AppIdentity(
androidApplicationId: null == androidApplicationId ? _self.androidApplicationId : androidApplicationId // ignore: cast_nullable_to_non_nullable
as String,iosBundleId: null == iosBundleId ? _self.iosBundleId : iosBundleId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,demoIconBadge: null == demoIconBadge ? _self.demoIconBadge : demoIconBadge // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$BuildTarget {

 EnvironmentName get environment; BuildVariant get variant; Entrypoint get entrypoint; AppIdentity get identity; AppVersion get version; String get splashBackgroundColor;
/// Create a copy of BuildTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BuildTargetCopyWith<BuildTarget> get copyWith => _$BuildTargetCopyWithImpl<BuildTarget>(this as BuildTarget, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BuildTarget;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BuildTarget&&(identical(other.environment, _this.environment) || other.environment == _this.environment)&&(identical(other.variant, _this.variant) || other.variant == _this.variant)&&(identical(other.entrypoint, _this.entrypoint) || other.entrypoint == _this.entrypoint)&&(identical(other.identity, _this.identity) || other.identity == _this.identity)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.splashBackgroundColor, _this.splashBackgroundColor) || other.splashBackgroundColor == _this.splashBackgroundColor));
}


@override
int get hashCode {
  final _this = this as BuildTarget;
  return Object.hash(runtimeType,_this.environment,_this.variant,_this.entrypoint,_this.identity,_this.version,_this.splashBackgroundColor);
}

@override
String toString() {
  final _this = this as BuildTarget;
  return 'BuildTarget(environment: ${_this.environment}, variant: ${_this.variant}, entrypoint: ${_this.entrypoint}, identity: ${_this.identity}, version: ${_this.version}, splashBackgroundColor: ${_this.splashBackgroundColor})';
}


}

/// @nodoc
abstract mixin class $BuildTargetCopyWith<$Res>  {
  factory $BuildTargetCopyWith(BuildTarget value, $Res Function(BuildTarget) _then) = _$BuildTargetCopyWithImpl;
@useResult
$Res call({
 EnvironmentName environment, BuildVariant variant, Entrypoint entrypoint, AppIdentity identity, AppVersion version, String splashBackgroundColor
});


$AppIdentityCopyWith<$Res> get identity;$AppVersionCopyWith<$Res> get version;

}
/// @nodoc
class _$BuildTargetCopyWithImpl<$Res>
    implements $BuildTargetCopyWith<$Res> {
  _$BuildTargetCopyWithImpl(this._self, this._then);

  final BuildTarget _self;
  final $Res Function(BuildTarget) _then;

/// Create a copy of BuildTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? environment = null,Object? variant = null,Object? entrypoint = null,Object? identity = null,Object? version = null,Object? splashBackgroundColor = null,}) {
  return _then(BuildTarget(
environment: null == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as EnvironmentName,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as BuildVariant,entrypoint: null == entrypoint ? _self.entrypoint : entrypoint // ignore: cast_nullable_to_non_nullable
as Entrypoint,identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as AppIdentity,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as AppVersion,splashBackgroundColor: null == splashBackgroundColor ? _self.splashBackgroundColor : splashBackgroundColor // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of BuildTarget
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppIdentityCopyWith<$Res> get identity {
  
  return $AppIdentityCopyWith<$Res>(_self.identity, (value) {
    return _then(_self.copyWith(identity: value));
  });
}/// Create a copy of BuildTarget
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppVersionCopyWith<$Res> get version {
  
  return $AppVersionCopyWith<$Res>(_self.version, (value) {
    return _then(_self.copyWith(version: value));
  });
}
}


/// Adds pattern-matching-related methods to [BuildTarget].
extension BuildTargetPatterns on BuildTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BuildTarget value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BuildTarget() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BuildTarget value)  $default,){
final _that = this;
switch (_that) {
case _BuildTarget():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BuildTarget value)?  $default,){
final _that = this;
switch (_that) {
case _BuildTarget() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EnvironmentName environment,  BuildVariant variant,  Entrypoint entrypoint,  AppIdentity identity,  AppVersion version,  String splashBackgroundColor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BuildTarget() when $default != null:
return $default(_that.environment,_that.variant,_that.entrypoint,_that.identity,_that.version,_that.splashBackgroundColor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EnvironmentName environment,  BuildVariant variant,  Entrypoint entrypoint,  AppIdentity identity,  AppVersion version,  String splashBackgroundColor)  $default,) {final _that = this;
switch (_that) {
case _BuildTarget():
return $default(_that.environment,_that.variant,_that.entrypoint,_that.identity,_that.version,_that.splashBackgroundColor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EnvironmentName environment,  BuildVariant variant,  Entrypoint entrypoint,  AppIdentity identity,  AppVersion version,  String splashBackgroundColor)?  $default,) {final _that = this;
switch (_that) {
case _BuildTarget() when $default != null:
return $default(_that.environment,_that.variant,_that.entrypoint,_that.identity,_that.version,_that.splashBackgroundColor);case _:
  return null;

}
}

}

/// @nodoc


class _BuildTarget implements BuildTarget {
  const _BuildTarget({required this.environment, required this.variant, required this.entrypoint, required this.identity, required this.version, required this.splashBackgroundColor});
  

@override final  EnvironmentName environment;
@override final  BuildVariant variant;
@override final  Entrypoint entrypoint;
@override final  AppIdentity identity;
@override final  AppVersion version;
@override final  String splashBackgroundColor;

/// Create a copy of BuildTarget
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BuildTargetCopyWith<_BuildTarget> get copyWith => __$BuildTargetCopyWithImpl<_BuildTarget>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BuildTarget&&(identical(other.environment, environment) || other.environment == environment)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.entrypoint, entrypoint) || other.entrypoint == entrypoint)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.version, version) || other.version == version)&&(identical(other.splashBackgroundColor, splashBackgroundColor) || other.splashBackgroundColor == splashBackgroundColor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,environment,variant,entrypoint,identity,version,splashBackgroundColor);
}

@override
String toString() {
    return 'BuildTarget(environment: $environment, variant: $variant, entrypoint: $entrypoint, identity: $identity, version: $version, splashBackgroundColor: $splashBackgroundColor)';
}


}

/// @nodoc
abstract mixin class _$BuildTargetCopyWith<$Res> implements $BuildTargetCopyWith<$Res> {
  factory _$BuildTargetCopyWith(_BuildTarget value, $Res Function(_BuildTarget) _then) = __$BuildTargetCopyWithImpl;
@override @useResult
$Res call({
 EnvironmentName environment, BuildVariant variant, Entrypoint entrypoint, AppIdentity identity, AppVersion version, String splashBackgroundColor
});


@override $AppIdentityCopyWith<$Res> get identity;@override $AppVersionCopyWith<$Res> get version;

}
/// @nodoc
class __$BuildTargetCopyWithImpl<$Res>
    implements _$BuildTargetCopyWith<$Res> {
  __$BuildTargetCopyWithImpl(this._self, this._then);

  final _BuildTarget _self;
  final $Res Function(_BuildTarget) _then;

/// Create a copy of BuildTarget
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? environment = null,Object? variant = null,Object? entrypoint = null,Object? identity = null,Object? version = null,Object? splashBackgroundColor = null,}) {
  return _then(_BuildTarget(
environment: null == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as EnvironmentName,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as BuildVariant,entrypoint: null == entrypoint ? _self.entrypoint : entrypoint // ignore: cast_nullable_to_non_nullable
as Entrypoint,identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as AppIdentity,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as AppVersion,splashBackgroundColor: null == splashBackgroundColor ? _self.splashBackgroundColor : splashBackgroundColor // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of BuildTarget
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppIdentityCopyWith<$Res> get identity {
  
  return $AppIdentityCopyWith<$Res>(_self.identity, (value) {
    return _then(_self.copyWith(identity: value));
  });
}/// Create a copy of BuildTarget
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppVersionCopyWith<$Res> get version {
  
  return $AppVersionCopyWith<$Res>(_self.version, (value) {
    return _then(_self.copyWith(version: value));
  });
}
}

// dart format on
