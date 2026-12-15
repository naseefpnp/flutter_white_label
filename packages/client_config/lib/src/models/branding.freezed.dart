// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branding.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Branding {

 BrandColors get colors; BrandLogo get logo; BrandTypography? get typography; BrandShape? get shape;
/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrandingCopyWith<Branding> get copyWith => _$BrandingCopyWithImpl<Branding>(this as Branding, _$identity);

  /// Serializes this Branding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Branding;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Branding&&(identical(other.colors, _this.colors) || other.colors == _this.colors)&&(identical(other.logo, _this.logo) || other.logo == _this.logo)&&(identical(other.typography, _this.typography) || other.typography == _this.typography)&&(identical(other.shape, _this.shape) || other.shape == _this.shape));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Branding;
  return Object.hash(runtimeType,_this.colors,_this.logo,_this.typography,_this.shape);
}

@override
String toString() {
  final _this = this as Branding;
  return 'Branding(colors: ${_this.colors}, logo: ${_this.logo}, typography: ${_this.typography}, shape: ${_this.shape})';
}


}

/// @nodoc
abstract mixin class $BrandingCopyWith<$Res>  {
  factory $BrandingCopyWith(Branding value, $Res Function(Branding) _then) = _$BrandingCopyWithImpl;
@useResult
$Res call({
 BrandColors colors, BrandLogo logo, BrandTypography? typography, BrandShape? shape
});


$BrandColorsCopyWith<$Res> get colors;$BrandLogoCopyWith<$Res> get logo;$BrandTypographyCopyWith<$Res>? get typography;$BrandShapeCopyWith<$Res>? get shape;

}
/// @nodoc
class _$BrandingCopyWithImpl<$Res>
    implements $BrandingCopyWith<$Res> {
  _$BrandingCopyWithImpl(this._self, this._then);

  final Branding _self;
  final $Res Function(Branding) _then;

/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? colors = null,Object? logo = null,Object? typography = freezed,Object? shape = freezed,}) {
  return _then(Branding(
colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as BrandColors,logo: null == logo ? _self.logo : logo // ignore: cast_nullable_to_non_nullable
as BrandLogo,typography: freezed == typography ? _self.typography : typography // ignore: cast_nullable_to_non_nullable
as BrandTypography?,shape: freezed == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as BrandShape?,
  ));
}
/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandColorsCopyWith<$Res> get colors {
  
  return $BrandColorsCopyWith<$Res>(_self.colors, (value) {
    return _then(_self.copyWith(colors: value));
  });
}/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandLogoCopyWith<$Res> get logo {
  
  return $BrandLogoCopyWith<$Res>(_self.logo, (value) {
    return _then(_self.copyWith(logo: value));
  });
}/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandTypographyCopyWith<$Res>? get typography {
    if (_self.typography == null) {
    return null;
  }

  return $BrandTypographyCopyWith<$Res>(_self.typography!, (value) {
    return _then(_self.copyWith(typography: value));
  });
}/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandShapeCopyWith<$Res>? get shape {
    if (_self.shape == null) {
    return null;
  }

  return $BrandShapeCopyWith<$Res>(_self.shape!, (value) {
    return _then(_self.copyWith(shape: value));
  });
}
}


/// Adds pattern-matching-related methods to [Branding].
extension BrandingPatterns on Branding {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Branding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Branding() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Branding value)  $default,){
final _that = this;
switch (_that) {
case _Branding():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Branding value)?  $default,){
final _that = this;
switch (_that) {
case _Branding() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BrandColors colors,  BrandLogo logo,  BrandTypography? typography,  BrandShape? shape)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Branding() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BrandColors colors,  BrandLogo logo,  BrandTypography? typography,  BrandShape? shape)  $default,) {final _that = this;
switch (_that) {
case _Branding():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BrandColors colors,  BrandLogo logo,  BrandTypography? typography,  BrandShape? shape)?  $default,) {final _that = this;
switch (_that) {
case _Branding() when $default != null:
return $default(_that.colors,_that.logo,_that.typography,_that.shape);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Branding implements Branding {
  const _Branding({required this.colors, required this.logo, this.typography, this.shape});
  factory _Branding.fromJson(Map<String, dynamic> json) => _$BrandingFromJson(json);

@override final  BrandColors colors;
@override final  BrandLogo logo;
@override final  BrandTypography? typography;
@override final  BrandShape? shape;

/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrandingCopyWith<_Branding> get copyWith => __$BrandingCopyWithImpl<_Branding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrandingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Branding&&(identical(other.colors, colors) || other.colors == colors)&&(identical(other.logo, logo) || other.logo == logo)&&(identical(other.typography, typography) || other.typography == typography)&&(identical(other.shape, shape) || other.shape == shape));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,colors,logo,typography,shape);
}

@override
String toString() {
    return 'Branding(colors: $colors, logo: $logo, typography: $typography, shape: $shape)';
}


}

/// @nodoc
abstract mixin class _$BrandingCopyWith<$Res> implements $BrandingCopyWith<$Res> {
  factory _$BrandingCopyWith(_Branding value, $Res Function(_Branding) _then) = __$BrandingCopyWithImpl;
@override @useResult
$Res call({
 BrandColors colors, BrandLogo logo, BrandTypography? typography, BrandShape? shape
});


@override $BrandColorsCopyWith<$Res> get colors;@override $BrandLogoCopyWith<$Res> get logo;@override $BrandTypographyCopyWith<$Res>? get typography;@override $BrandShapeCopyWith<$Res>? get shape;

}
/// @nodoc
class __$BrandingCopyWithImpl<$Res>
    implements _$BrandingCopyWith<$Res> {
  __$BrandingCopyWithImpl(this._self, this._then);

  final _Branding _self;
  final $Res Function(_Branding) _then;

/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? colors = null,Object? logo = null,Object? typography = freezed,Object? shape = freezed,}) {
  return _then(_Branding(
colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as BrandColors,logo: null == logo ? _self.logo : logo // ignore: cast_nullable_to_non_nullable
as BrandLogo,typography: freezed == typography ? _self.typography : typography // ignore: cast_nullable_to_non_nullable
as BrandTypography?,shape: freezed == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as BrandShape?,
  ));
}

/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandColorsCopyWith<$Res> get colors {
  
  return $BrandColorsCopyWith<$Res>(_self.colors, (value) {
    return _then(_self.copyWith(colors: value));
  });
}/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandLogoCopyWith<$Res> get logo {
  
  return $BrandLogoCopyWith<$Res>(_self.logo, (value) {
    return _then(_self.copyWith(logo: value));
  });
}/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandTypographyCopyWith<$Res>? get typography {
    if (_self.typography == null) {
    return null;
  }

  return $BrandTypographyCopyWith<$Res>(_self.typography!, (value) {
    return _then(_self.copyWith(typography: value));
  });
}/// Create a copy of Branding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandShapeCopyWith<$Res>? get shape {
    if (_self.shape == null) {
    return null;
  }

  return $BrandShapeCopyWith<$Res>(_self.shape!, (value) {
    return _then(_self.copyWith(shape: value));
  });
}
}


/// @nodoc
mixin _$BrandColors {

 ColorRoles get light; ColorRoles? get dark;
/// Create a copy of BrandColors
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrandColorsCopyWith<BrandColors> get copyWith => _$BrandColorsCopyWithImpl<BrandColors>(this as BrandColors, _$identity);

  /// Serializes this BrandColors to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BrandColors;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrandColors&&(identical(other.light, _this.light) || other.light == _this.light)&&(identical(other.dark, _this.dark) || other.dark == _this.dark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BrandColors;
  return Object.hash(runtimeType,_this.light,_this.dark);
}

@override
String toString() {
  final _this = this as BrandColors;
  return 'BrandColors(light: ${_this.light}, dark: ${_this.dark})';
}


}

/// @nodoc
abstract mixin class $BrandColorsCopyWith<$Res>  {
  factory $BrandColorsCopyWith(BrandColors value, $Res Function(BrandColors) _then) = _$BrandColorsCopyWithImpl;
@useResult
$Res call({
 ColorRoles light, ColorRoles? dark
});


$ColorRolesCopyWith<$Res> get light;$ColorRolesCopyWith<$Res>? get dark;

}
/// @nodoc
class _$BrandColorsCopyWithImpl<$Res>
    implements $BrandColorsCopyWith<$Res> {
  _$BrandColorsCopyWithImpl(this._self, this._then);

  final BrandColors _self;
  final $Res Function(BrandColors) _then;

/// Create a copy of BrandColors
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? light = null,Object? dark = freezed,}) {
  return _then(BrandColors(
light: null == light ? _self.light : light // ignore: cast_nullable_to_non_nullable
as ColorRoles,dark: freezed == dark ? _self.dark : dark // ignore: cast_nullable_to_non_nullable
as ColorRoles?,
  ));
}
/// Create a copy of BrandColors
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColorRolesCopyWith<$Res> get light {
  
  return $ColorRolesCopyWith<$Res>(_self.light, (value) {
    return _then(_self.copyWith(light: value));
  });
}/// Create a copy of BrandColors
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColorRolesCopyWith<$Res>? get dark {
    if (_self.dark == null) {
    return null;
  }

  return $ColorRolesCopyWith<$Res>(_self.dark!, (value) {
    return _then(_self.copyWith(dark: value));
  });
}
}


/// Adds pattern-matching-related methods to [BrandColors].
extension BrandColorsPatterns on BrandColors {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrandColors value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrandColors() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrandColors value)  $default,){
final _that = this;
switch (_that) {
case _BrandColors():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrandColors value)?  $default,){
final _that = this;
switch (_that) {
case _BrandColors() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ColorRoles light,  ColorRoles? dark)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrandColors() when $default != null:
return $default(_that.light,_that.dark);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ColorRoles light,  ColorRoles? dark)  $default,) {final _that = this;
switch (_that) {
case _BrandColors():
return $default(_that.light,_that.dark);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ColorRoles light,  ColorRoles? dark)?  $default,) {final _that = this;
switch (_that) {
case _BrandColors() when $default != null:
return $default(_that.light,_that.dark);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrandColors implements BrandColors {
  const _BrandColors({required this.light, this.dark});
  factory _BrandColors.fromJson(Map<String, dynamic> json) => _$BrandColorsFromJson(json);

@override final  ColorRoles light;
@override final  ColorRoles? dark;

/// Create a copy of BrandColors
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrandColorsCopyWith<_BrandColors> get copyWith => __$BrandColorsCopyWithImpl<_BrandColors>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrandColorsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrandColors&&(identical(other.light, light) || other.light == light)&&(identical(other.dark, dark) || other.dark == dark));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,light,dark);
}

@override
String toString() {
    return 'BrandColors(light: $light, dark: $dark)';
}


}

/// @nodoc
abstract mixin class _$BrandColorsCopyWith<$Res> implements $BrandColorsCopyWith<$Res> {
  factory _$BrandColorsCopyWith(_BrandColors value, $Res Function(_BrandColors) _then) = __$BrandColorsCopyWithImpl;
@override @useResult
$Res call({
 ColorRoles light, ColorRoles? dark
});


@override $ColorRolesCopyWith<$Res> get light;@override $ColorRolesCopyWith<$Res>? get dark;

}
/// @nodoc
class __$BrandColorsCopyWithImpl<$Res>
    implements _$BrandColorsCopyWith<$Res> {
  __$BrandColorsCopyWithImpl(this._self, this._then);

  final _BrandColors _self;
  final $Res Function(_BrandColors) _then;

/// Create a copy of BrandColors
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? light = null,Object? dark = freezed,}) {
  return _then(_BrandColors(
light: null == light ? _self.light : light // ignore: cast_nullable_to_non_nullable
as ColorRoles,dark: freezed == dark ? _self.dark : dark // ignore: cast_nullable_to_non_nullable
as ColorRoles?,
  ));
}

/// Create a copy of BrandColors
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColorRolesCopyWith<$Res> get light {
  
  return $ColorRolesCopyWith<$Res>(_self.light, (value) {
    return _then(_self.copyWith(light: value));
  });
}/// Create a copy of BrandColors
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColorRolesCopyWith<$Res>? get dark {
    if (_self.dark == null) {
    return null;
  }

  return $ColorRolesCopyWith<$Res>(_self.dark!, (value) {
    return _then(_self.copyWith(dark: value));
  });
}
}


/// @nodoc
mixin _$ColorRoles {

 String get primary; String get onPrimary; String? get secondary; String? get onSecondary; String? get surface; String? get onSurface; String? get background; String? get error; String? get onError;
/// Create a copy of ColorRoles
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ColorRolesCopyWith<ColorRoles> get copyWith => _$ColorRolesCopyWithImpl<ColorRoles>(this as ColorRoles, _$identity);

  /// Serializes this ColorRoles to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ColorRoles;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ColorRoles&&(identical(other.primary, _this.primary) || other.primary == _this.primary)&&(identical(other.onPrimary, _this.onPrimary) || other.onPrimary == _this.onPrimary)&&(identical(other.secondary, _this.secondary) || other.secondary == _this.secondary)&&(identical(other.onSecondary, _this.onSecondary) || other.onSecondary == _this.onSecondary)&&(identical(other.surface, _this.surface) || other.surface == _this.surface)&&(identical(other.onSurface, _this.onSurface) || other.onSurface == _this.onSurface)&&(identical(other.background, _this.background) || other.background == _this.background)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.onError, _this.onError) || other.onError == _this.onError));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ColorRoles;
  return Object.hash(runtimeType,_this.primary,_this.onPrimary,_this.secondary,_this.onSecondary,_this.surface,_this.onSurface,_this.background,_this.error,_this.onError);
}

@override
String toString() {
  final _this = this as ColorRoles;
  return 'ColorRoles(primary: ${_this.primary}, onPrimary: ${_this.onPrimary}, secondary: ${_this.secondary}, onSecondary: ${_this.onSecondary}, surface: ${_this.surface}, onSurface: ${_this.onSurface}, background: ${_this.background}, error: ${_this.error}, onError: ${_this.onError})';
}


}

/// @nodoc
abstract mixin class $ColorRolesCopyWith<$Res>  {
  factory $ColorRolesCopyWith(ColorRoles value, $Res Function(ColorRoles) _then) = _$ColorRolesCopyWithImpl;
@useResult
$Res call({
 String primary, String onPrimary, String? secondary, String? onSecondary, String? surface, String? onSurface, String? background, String? error, String? onError
});




}
/// @nodoc
class _$ColorRolesCopyWithImpl<$Res>
    implements $ColorRolesCopyWith<$Res> {
  _$ColorRolesCopyWithImpl(this._self, this._then);

  final ColorRoles _self;
  final $Res Function(ColorRoles) _then;

/// Create a copy of ColorRoles
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? primary = null,Object? onPrimary = null,Object? secondary = freezed,Object? onSecondary = freezed,Object? surface = freezed,Object? onSurface = freezed,Object? background = freezed,Object? error = freezed,Object? onError = freezed,}) {
  return _then(ColorRoles(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as String,onPrimary: null == onPrimary ? _self.onPrimary : onPrimary // ignore: cast_nullable_to_non_nullable
as String,secondary: freezed == secondary ? _self.secondary : secondary // ignore: cast_nullable_to_non_nullable
as String?,onSecondary: freezed == onSecondary ? _self.onSecondary : onSecondary // ignore: cast_nullable_to_non_nullable
as String?,surface: freezed == surface ? _self.surface : surface // ignore: cast_nullable_to_non_nullable
as String?,onSurface: freezed == onSurface ? _self.onSurface : onSurface // ignore: cast_nullable_to_non_nullable
as String?,background: freezed == background ? _self.background : background // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,onError: freezed == onError ? _self.onError : onError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ColorRoles].
extension ColorRolesPatterns on ColorRoles {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ColorRoles value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ColorRoles() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ColorRoles value)  $default,){
final _that = this;
switch (_that) {
case _ColorRoles():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ColorRoles value)?  $default,){
final _that = this;
switch (_that) {
case _ColorRoles() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String primary,  String onPrimary,  String? secondary,  String? onSecondary,  String? surface,  String? onSurface,  String? background,  String? error,  String? onError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ColorRoles() when $default != null:
return $default(_that.primary,_that.onPrimary,_that.secondary,_that.onSecondary,_that.surface,_that.onSurface,_that.background,_that.error,_that.onError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String primary,  String onPrimary,  String? secondary,  String? onSecondary,  String? surface,  String? onSurface,  String? background,  String? error,  String? onError)  $default,) {final _that = this;
switch (_that) {
case _ColorRoles():
return $default(_that.primary,_that.onPrimary,_that.secondary,_that.onSecondary,_that.surface,_that.onSurface,_that.background,_that.error,_that.onError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String primary,  String onPrimary,  String? secondary,  String? onSecondary,  String? surface,  String? onSurface,  String? background,  String? error,  String? onError)?  $default,) {final _that = this;
switch (_that) {
case _ColorRoles() when $default != null:
return $default(_that.primary,_that.onPrimary,_that.secondary,_that.onSecondary,_that.surface,_that.onSurface,_that.background,_that.error,_that.onError);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ColorRoles implements ColorRoles {
  const _ColorRoles({required this.primary, required this.onPrimary, this.secondary, this.onSecondary, this.surface, this.onSurface, this.background, this.error, this.onError});
  factory _ColorRoles.fromJson(Map<String, dynamic> json) => _$ColorRolesFromJson(json);

@override final  String primary;
@override final  String onPrimary;
@override final  String? secondary;
@override final  String? onSecondary;
@override final  String? surface;
@override final  String? onSurface;
@override final  String? background;
@override final  String? error;
@override final  String? onError;

/// Create a copy of ColorRoles
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ColorRolesCopyWith<_ColorRoles> get copyWith => __$ColorRolesCopyWithImpl<_ColorRoles>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ColorRolesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ColorRoles&&(identical(other.primary, primary) || other.primary == primary)&&(identical(other.onPrimary, onPrimary) || other.onPrimary == onPrimary)&&(identical(other.secondary, secondary) || other.secondary == secondary)&&(identical(other.onSecondary, onSecondary) || other.onSecondary == onSecondary)&&(identical(other.surface, surface) || other.surface == surface)&&(identical(other.onSurface, onSurface) || other.onSurface == onSurface)&&(identical(other.background, background) || other.background == background)&&(identical(other.error, error) || other.error == error)&&(identical(other.onError, onError) || other.onError == onError));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,primary,onPrimary,secondary,onSecondary,surface,onSurface,background,error,onError);
}

@override
String toString() {
    return 'ColorRoles(primary: $primary, onPrimary: $onPrimary, secondary: $secondary, onSecondary: $onSecondary, surface: $surface, onSurface: $onSurface, background: $background, error: $error, onError: $onError)';
}


}

/// @nodoc
abstract mixin class _$ColorRolesCopyWith<$Res> implements $ColorRolesCopyWith<$Res> {
  factory _$ColorRolesCopyWith(_ColorRoles value, $Res Function(_ColorRoles) _then) = __$ColorRolesCopyWithImpl;
@override @useResult
$Res call({
 String primary, String onPrimary, String? secondary, String? onSecondary, String? surface, String? onSurface, String? background, String? error, String? onError
});




}
/// @nodoc
class __$ColorRolesCopyWithImpl<$Res>
    implements _$ColorRolesCopyWith<$Res> {
  __$ColorRolesCopyWithImpl(this._self, this._then);

  final _ColorRoles _self;
  final $Res Function(_ColorRoles) _then;

/// Create a copy of ColorRoles
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? primary = null,Object? onPrimary = null,Object? secondary = freezed,Object? onSecondary = freezed,Object? surface = freezed,Object? onSurface = freezed,Object? background = freezed,Object? error = freezed,Object? onError = freezed,}) {
  return _then(_ColorRoles(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as String,onPrimary: null == onPrimary ? _self.onPrimary : onPrimary // ignore: cast_nullable_to_non_nullable
as String,secondary: freezed == secondary ? _self.secondary : secondary // ignore: cast_nullable_to_non_nullable
as String?,onSecondary: freezed == onSecondary ? _self.onSecondary : onSecondary // ignore: cast_nullable_to_non_nullable
as String?,surface: freezed == surface ? _self.surface : surface // ignore: cast_nullable_to_non_nullable
as String?,onSurface: freezed == onSurface ? _self.onSurface : onSurface // ignore: cast_nullable_to_non_nullable
as String?,background: freezed == background ? _self.background : background // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,onError: freezed == onError ? _self.onError : onError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BrandLogo {

 String get primary; String? get onPrimary;
/// Create a copy of BrandLogo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrandLogoCopyWith<BrandLogo> get copyWith => _$BrandLogoCopyWithImpl<BrandLogo>(this as BrandLogo, _$identity);

  /// Serializes this BrandLogo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BrandLogo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrandLogo&&(identical(other.primary, _this.primary) || other.primary == _this.primary)&&(identical(other.onPrimary, _this.onPrimary) || other.onPrimary == _this.onPrimary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BrandLogo;
  return Object.hash(runtimeType,_this.primary,_this.onPrimary);
}

@override
String toString() {
  final _this = this as BrandLogo;
  return 'BrandLogo(primary: ${_this.primary}, onPrimary: ${_this.onPrimary})';
}


}

/// @nodoc
abstract mixin class $BrandLogoCopyWith<$Res>  {
  factory $BrandLogoCopyWith(BrandLogo value, $Res Function(BrandLogo) _then) = _$BrandLogoCopyWithImpl;
@useResult
$Res call({
 String primary, String? onPrimary
});




}
/// @nodoc
class _$BrandLogoCopyWithImpl<$Res>
    implements $BrandLogoCopyWith<$Res> {
  _$BrandLogoCopyWithImpl(this._self, this._then);

  final BrandLogo _self;
  final $Res Function(BrandLogo) _then;

/// Create a copy of BrandLogo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? primary = null,Object? onPrimary = freezed,}) {
  return _then(BrandLogo(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as String,onPrimary: freezed == onPrimary ? _self.onPrimary : onPrimary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BrandLogo].
extension BrandLogoPatterns on BrandLogo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrandLogo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrandLogo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrandLogo value)  $default,){
final _that = this;
switch (_that) {
case _BrandLogo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrandLogo value)?  $default,){
final _that = this;
switch (_that) {
case _BrandLogo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String primary,  String? onPrimary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrandLogo() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String primary,  String? onPrimary)  $default,) {final _that = this;
switch (_that) {
case _BrandLogo():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String primary,  String? onPrimary)?  $default,) {final _that = this;
switch (_that) {
case _BrandLogo() when $default != null:
return $default(_that.primary,_that.onPrimary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrandLogo implements BrandLogo {
  const _BrandLogo({required this.primary, this.onPrimary});
  factory _BrandLogo.fromJson(Map<String, dynamic> json) => _$BrandLogoFromJson(json);

@override final  String primary;
@override final  String? onPrimary;

/// Create a copy of BrandLogo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrandLogoCopyWith<_BrandLogo> get copyWith => __$BrandLogoCopyWithImpl<_BrandLogo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrandLogoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrandLogo&&(identical(other.primary, primary) || other.primary == primary)&&(identical(other.onPrimary, onPrimary) || other.onPrimary == onPrimary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,primary,onPrimary);
}

@override
String toString() {
    return 'BrandLogo(primary: $primary, onPrimary: $onPrimary)';
}


}

/// @nodoc
abstract mixin class _$BrandLogoCopyWith<$Res> implements $BrandLogoCopyWith<$Res> {
  factory _$BrandLogoCopyWith(_BrandLogo value, $Res Function(_BrandLogo) _then) = __$BrandLogoCopyWithImpl;
@override @useResult
$Res call({
 String primary, String? onPrimary
});




}
/// @nodoc
class __$BrandLogoCopyWithImpl<$Res>
    implements _$BrandLogoCopyWith<$Res> {
  __$BrandLogoCopyWithImpl(this._self, this._then);

  final _BrandLogo _self;
  final $Res Function(_BrandLogo) _then;

/// Create a copy of BrandLogo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? primary = null,Object? onPrimary = freezed,}) {
  return _then(_BrandLogo(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as String,onPrimary: freezed == onPrimary ? _self.onPrimary : onPrimary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BrandTypography {

 String? get fontFamily; List<BrandFont>? get fonts; TypeScale? get scale;
/// Create a copy of BrandTypography
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrandTypographyCopyWith<BrandTypography> get copyWith => _$BrandTypographyCopyWithImpl<BrandTypography>(this as BrandTypography, _$identity);

  /// Serializes this BrandTypography to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BrandTypography;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrandTypography&&(identical(other.fontFamily, _this.fontFamily) || other.fontFamily == _this.fontFamily)&&const DeepCollectionEquality().equals(other.fonts, _this.fonts)&&(identical(other.scale, _this.scale) || other.scale == _this.scale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BrandTypography;
  return Object.hash(runtimeType,_this.fontFamily,const DeepCollectionEquality().hash(_this.fonts),_this.scale);
}

@override
String toString() {
  final _this = this as BrandTypography;
  return 'BrandTypography(fontFamily: ${_this.fontFamily}, fonts: ${_this.fonts}, scale: ${_this.scale})';
}


}

/// @nodoc
abstract mixin class $BrandTypographyCopyWith<$Res>  {
  factory $BrandTypographyCopyWith(BrandTypography value, $Res Function(BrandTypography) _then) = _$BrandTypographyCopyWithImpl;
@useResult
$Res call({
 String? fontFamily, List<BrandFont>? fonts, TypeScale? scale
});




}
/// @nodoc
class _$BrandTypographyCopyWithImpl<$Res>
    implements $BrandTypographyCopyWith<$Res> {
  _$BrandTypographyCopyWithImpl(this._self, this._then);

  final BrandTypography _self;
  final $Res Function(BrandTypography) _then;

/// Create a copy of BrandTypography
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fontFamily = freezed,Object? fonts = freezed,Object? scale = freezed,}) {
  return _then(BrandTypography(
fontFamily: freezed == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as String?,fonts: freezed == fonts ? _self.fonts : fonts // ignore: cast_nullable_to_non_nullable
as List<BrandFont>?,scale: freezed == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as TypeScale?,
  ));
}

}


/// Adds pattern-matching-related methods to [BrandTypography].
extension BrandTypographyPatterns on BrandTypography {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrandTypography value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrandTypography() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrandTypography value)  $default,){
final _that = this;
switch (_that) {
case _BrandTypography():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrandTypography value)?  $default,){
final _that = this;
switch (_that) {
case _BrandTypography() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? fontFamily,  List<BrandFont>? fonts,  TypeScale? scale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrandTypography() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? fontFamily,  List<BrandFont>? fonts,  TypeScale? scale)  $default,) {final _that = this;
switch (_that) {
case _BrandTypography():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? fontFamily,  List<BrandFont>? fonts,  TypeScale? scale)?  $default,) {final _that = this;
switch (_that) {
case _BrandTypography() when $default != null:
return $default(_that.fontFamily,_that.fonts,_that.scale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrandTypography implements BrandTypography {
  const _BrandTypography({this.fontFamily,  List<BrandFont>? fonts, this.scale}): _fonts = fonts;
  factory _BrandTypography.fromJson(Map<String, dynamic> json) => _$BrandTypographyFromJson(json);

@override final  String? fontFamily;
 final  List<BrandFont>? _fonts;
@override List<BrandFont>? get fonts {
  final value = _fonts;
  if (value == null) return null;
  if (_fonts is EqualUnmodifiableListView) return _fonts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  TypeScale? scale;

/// Create a copy of BrandTypography
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrandTypographyCopyWith<_BrandTypography> get copyWith => __$BrandTypographyCopyWithImpl<_BrandTypography>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrandTypographyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrandTypography&&(identical(other.fontFamily, fontFamily) || other.fontFamily == fontFamily)&&const DeepCollectionEquality().equals(other.fonts, _fonts)&&(identical(other.scale, scale) || other.scale == scale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fontFamily,const DeepCollectionEquality().hash(_fonts),scale);
}

@override
String toString() {
    return 'BrandTypography(fontFamily: $fontFamily, fonts: $fonts, scale: $scale)';
}


}

/// @nodoc
abstract mixin class _$BrandTypographyCopyWith<$Res> implements $BrandTypographyCopyWith<$Res> {
  factory _$BrandTypographyCopyWith(_BrandTypography value, $Res Function(_BrandTypography) _then) = __$BrandTypographyCopyWithImpl;
@override @useResult
$Res call({
 String? fontFamily, List<BrandFont>? fonts, TypeScale? scale
});




}
/// @nodoc
class __$BrandTypographyCopyWithImpl<$Res>
    implements _$BrandTypographyCopyWith<$Res> {
  __$BrandTypographyCopyWithImpl(this._self, this._then);

  final _BrandTypography _self;
  final $Res Function(_BrandTypography) _then;

/// Create a copy of BrandTypography
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fontFamily = freezed,Object? fonts = freezed,Object? scale = freezed,}) {
  return _then(_BrandTypography(
fontFamily: freezed == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as String?,fonts: freezed == fonts ? _self._fonts : fonts // ignore: cast_nullable_to_non_nullable
as List<BrandFont>?,scale: freezed == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as TypeScale?,
  ));
}


}


/// @nodoc
mixin _$BrandFont {

 String get asset; int get weight; BrandFontStyle get style;
/// Create a copy of BrandFont
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrandFontCopyWith<BrandFont> get copyWith => _$BrandFontCopyWithImpl<BrandFont>(this as BrandFont, _$identity);

  /// Serializes this BrandFont to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BrandFont;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrandFont&&(identical(other.asset, _this.asset) || other.asset == _this.asset)&&(identical(other.weight, _this.weight) || other.weight == _this.weight)&&(identical(other.style, _this.style) || other.style == _this.style));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BrandFont;
  return Object.hash(runtimeType,_this.asset,_this.weight,_this.style);
}

@override
String toString() {
  final _this = this as BrandFont;
  return 'BrandFont(asset: ${_this.asset}, weight: ${_this.weight}, style: ${_this.style})';
}


}

/// @nodoc
abstract mixin class $BrandFontCopyWith<$Res>  {
  factory $BrandFontCopyWith(BrandFont value, $Res Function(BrandFont) _then) = _$BrandFontCopyWithImpl;
@useResult
$Res call({
 String asset, int weight, BrandFontStyle style
});




}
/// @nodoc
class _$BrandFontCopyWithImpl<$Res>
    implements $BrandFontCopyWith<$Res> {
  _$BrandFontCopyWithImpl(this._self, this._then);

  final BrandFont _self;
  final $Res Function(BrandFont) _then;

/// Create a copy of BrandFont
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? asset = null,Object? weight = null,Object? style = null,}) {
  return _then(BrandFont(
asset: null == asset ? _self.asset : asset // ignore: cast_nullable_to_non_nullable
as String,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as BrandFontStyle,
  ));
}

}


/// Adds pattern-matching-related methods to [BrandFont].
extension BrandFontPatterns on BrandFont {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrandFont value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrandFont() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrandFont value)  $default,){
final _that = this;
switch (_that) {
case _BrandFont():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrandFont value)?  $default,){
final _that = this;
switch (_that) {
case _BrandFont() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String asset,  int weight,  BrandFontStyle style)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrandFont() when $default != null:
return $default(_that.asset,_that.weight,_that.style);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String asset,  int weight,  BrandFontStyle style)  $default,) {final _that = this;
switch (_that) {
case _BrandFont():
return $default(_that.asset,_that.weight,_that.style);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String asset,  int weight,  BrandFontStyle style)?  $default,) {final _that = this;
switch (_that) {
case _BrandFont() when $default != null:
return $default(_that.asset,_that.weight,_that.style);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrandFont implements BrandFont {
  const _BrandFont({required this.asset, required this.weight, required this.style});
  factory _BrandFont.fromJson(Map<String, dynamic> json) => _$BrandFontFromJson(json);

@override final  String asset;
@override final  int weight;
@override final  BrandFontStyle style;

/// Create a copy of BrandFont
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrandFontCopyWith<_BrandFont> get copyWith => __$BrandFontCopyWithImpl<_BrandFont>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrandFontToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrandFont&&(identical(other.asset, asset) || other.asset == asset)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.style, style) || other.style == style));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,asset,weight,style);
}

@override
String toString() {
    return 'BrandFont(asset: $asset, weight: $weight, style: $style)';
}


}

/// @nodoc
abstract mixin class _$BrandFontCopyWith<$Res> implements $BrandFontCopyWith<$Res> {
  factory _$BrandFontCopyWith(_BrandFont value, $Res Function(_BrandFont) _then) = __$BrandFontCopyWithImpl;
@override @useResult
$Res call({
 String asset, int weight, BrandFontStyle style
});




}
/// @nodoc
class __$BrandFontCopyWithImpl<$Res>
    implements _$BrandFontCopyWith<$Res> {
  __$BrandFontCopyWithImpl(this._self, this._then);

  final _BrandFont _self;
  final $Res Function(_BrandFont) _then;

/// Create a copy of BrandFont
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? asset = null,Object? weight = null,Object? style = null,}) {
  return _then(_BrandFont(
asset: null == asset ? _self.asset : asset // ignore: cast_nullable_to_non_nullable
as String,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as BrandFontStyle,
  ));
}


}


/// @nodoc
mixin _$BrandShape {

 CornerRadius? get cornerRadius;
/// Create a copy of BrandShape
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrandShapeCopyWith<BrandShape> get copyWith => _$BrandShapeCopyWithImpl<BrandShape>(this as BrandShape, _$identity);

  /// Serializes this BrandShape to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BrandShape;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrandShape&&(identical(other.cornerRadius, _this.cornerRadius) || other.cornerRadius == _this.cornerRadius));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BrandShape;
  return Object.hash(runtimeType,_this.cornerRadius);
}

@override
String toString() {
  final _this = this as BrandShape;
  return 'BrandShape(cornerRadius: ${_this.cornerRadius})';
}


}

/// @nodoc
abstract mixin class $BrandShapeCopyWith<$Res>  {
  factory $BrandShapeCopyWith(BrandShape value, $Res Function(BrandShape) _then) = _$BrandShapeCopyWithImpl;
@useResult
$Res call({
 CornerRadius? cornerRadius
});




}
/// @nodoc
class _$BrandShapeCopyWithImpl<$Res>
    implements $BrandShapeCopyWith<$Res> {
  _$BrandShapeCopyWithImpl(this._self, this._then);

  final BrandShape _self;
  final $Res Function(BrandShape) _then;

/// Create a copy of BrandShape
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cornerRadius = freezed,}) {
  return _then(BrandShape(
cornerRadius: freezed == cornerRadius ? _self.cornerRadius : cornerRadius // ignore: cast_nullable_to_non_nullable
as CornerRadius?,
  ));
}

}


/// Adds pattern-matching-related methods to [BrandShape].
extension BrandShapePatterns on BrandShape {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrandShape value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrandShape() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrandShape value)  $default,){
final _that = this;
switch (_that) {
case _BrandShape():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrandShape value)?  $default,){
final _that = this;
switch (_that) {
case _BrandShape() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CornerRadius? cornerRadius)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrandShape() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CornerRadius? cornerRadius)  $default,) {final _that = this;
switch (_that) {
case _BrandShape():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CornerRadius? cornerRadius)?  $default,) {final _that = this;
switch (_that) {
case _BrandShape() when $default != null:
return $default(_that.cornerRadius);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrandShape implements BrandShape {
  const _BrandShape({this.cornerRadius});
  factory _BrandShape.fromJson(Map<String, dynamic> json) => _$BrandShapeFromJson(json);

@override final  CornerRadius? cornerRadius;

/// Create a copy of BrandShape
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrandShapeCopyWith<_BrandShape> get copyWith => __$BrandShapeCopyWithImpl<_BrandShape>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrandShapeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrandShape&&(identical(other.cornerRadius, cornerRadius) || other.cornerRadius == cornerRadius));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cornerRadius);
}

@override
String toString() {
    return 'BrandShape(cornerRadius: $cornerRadius)';
}


}

/// @nodoc
abstract mixin class _$BrandShapeCopyWith<$Res> implements $BrandShapeCopyWith<$Res> {
  factory _$BrandShapeCopyWith(_BrandShape value, $Res Function(_BrandShape) _then) = __$BrandShapeCopyWithImpl;
@override @useResult
$Res call({
 CornerRadius? cornerRadius
});




}
/// @nodoc
class __$BrandShapeCopyWithImpl<$Res>
    implements _$BrandShapeCopyWith<$Res> {
  __$BrandShapeCopyWithImpl(this._self, this._then);

  final _BrandShape _self;
  final $Res Function(_BrandShape) _then;

/// Create a copy of BrandShape
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cornerRadius = freezed,}) {
  return _then(_BrandShape(
cornerRadius: freezed == cornerRadius ? _self.cornerRadius : cornerRadius // ignore: cast_nullable_to_non_nullable
as CornerRadius?,
  ));
}


}

// dart format on
