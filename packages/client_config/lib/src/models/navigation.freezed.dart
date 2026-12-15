// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'navigation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NavigationConfig {

 NavigationStyle get style; List<NavigationItemConfig> get items; NavigationShell? get eventShell;
/// Create a copy of NavigationConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavigationConfigCopyWith<NavigationConfig> get copyWith => _$NavigationConfigCopyWithImpl<NavigationConfig>(this as NavigationConfig, _$identity);

  /// Serializes this NavigationConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NavigationConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationConfig&&(identical(other.style, _this.style) || other.style == _this.style)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.eventShell, _this.eventShell) || other.eventShell == _this.eventShell));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NavigationConfig;
  return Object.hash(runtimeType,_this.style,const DeepCollectionEquality().hash(_this.items),_this.eventShell);
}

@override
String toString() {
  final _this = this as NavigationConfig;
  return 'NavigationConfig(style: ${_this.style}, items: ${_this.items}, eventShell: ${_this.eventShell})';
}


}

/// @nodoc
abstract mixin class $NavigationConfigCopyWith<$Res>  {
  factory $NavigationConfigCopyWith(NavigationConfig value, $Res Function(NavigationConfig) _then) = _$NavigationConfigCopyWithImpl;
@useResult
$Res call({
 NavigationStyle style, List<NavigationItemConfig> items, NavigationShell? eventShell
});


$NavigationShellCopyWith<$Res>? get eventShell;

}
/// @nodoc
class _$NavigationConfigCopyWithImpl<$Res>
    implements $NavigationConfigCopyWith<$Res> {
  _$NavigationConfigCopyWithImpl(this._self, this._then);

  final NavigationConfig _self;
  final $Res Function(NavigationConfig) _then;

/// Create a copy of NavigationConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? style = null,Object? items = null,Object? eventShell = freezed,}) {
  return _then(NavigationConfig(
style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as NavigationStyle,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NavigationItemConfig>,eventShell: freezed == eventShell ? _self.eventShell : eventShell // ignore: cast_nullable_to_non_nullable
as NavigationShell?,
  ));
}
/// Create a copy of NavigationConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NavigationShellCopyWith<$Res>? get eventShell {
    if (_self.eventShell == null) {
    return null;
  }

  return $NavigationShellCopyWith<$Res>(_self.eventShell!, (value) {
    return _then(_self.copyWith(eventShell: value));
  });
}
}


/// Adds pattern-matching-related methods to [NavigationConfig].
extension NavigationConfigPatterns on NavigationConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NavigationConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NavigationConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NavigationConfig value)  $default,){
final _that = this;
switch (_that) {
case _NavigationConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NavigationConfig value)?  $default,){
final _that = this;
switch (_that) {
case _NavigationConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationStyle style,  List<NavigationItemConfig> items,  NavigationShell? eventShell)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NavigationConfig() when $default != null:
return $default(_that.style,_that.items,_that.eventShell);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationStyle style,  List<NavigationItemConfig> items,  NavigationShell? eventShell)  $default,) {final _that = this;
switch (_that) {
case _NavigationConfig():
return $default(_that.style,_that.items,_that.eventShell);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationStyle style,  List<NavigationItemConfig> items,  NavigationShell? eventShell)?  $default,) {final _that = this;
switch (_that) {
case _NavigationConfig() when $default != null:
return $default(_that.style,_that.items,_that.eventShell);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NavigationConfig implements NavigationConfig {
  const _NavigationConfig({required this.style, required  List<NavigationItemConfig> items, this.eventShell}): _items = items;
  factory _NavigationConfig.fromJson(Map<String, dynamic> json) => _$NavigationConfigFromJson(json);

@override final  NavigationStyle style;
 final  List<NavigationItemConfig> _items;
@override List<NavigationItemConfig> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  NavigationShell? eventShell;

/// Create a copy of NavigationConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavigationConfigCopyWith<_NavigationConfig> get copyWith => __$NavigationConfigCopyWithImpl<_NavigationConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NavigationConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavigationConfig&&(identical(other.style, style) || other.style == style)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.eventShell, eventShell) || other.eventShell == eventShell));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,style,const DeepCollectionEquality().hash(_items),eventShell);
}

@override
String toString() {
    return 'NavigationConfig(style: $style, items: $items, eventShell: $eventShell)';
}


}

/// @nodoc
abstract mixin class _$NavigationConfigCopyWith<$Res> implements $NavigationConfigCopyWith<$Res> {
  factory _$NavigationConfigCopyWith(_NavigationConfig value, $Res Function(_NavigationConfig) _then) = __$NavigationConfigCopyWithImpl;
@override @useResult
$Res call({
 NavigationStyle style, List<NavigationItemConfig> items, NavigationShell? eventShell
});


@override $NavigationShellCopyWith<$Res>? get eventShell;

}
/// @nodoc
class __$NavigationConfigCopyWithImpl<$Res>
    implements _$NavigationConfigCopyWith<$Res> {
  __$NavigationConfigCopyWithImpl(this._self, this._then);

  final _NavigationConfig _self;
  final $Res Function(_NavigationConfig) _then;

/// Create a copy of NavigationConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? style = null,Object? items = null,Object? eventShell = freezed,}) {
  return _then(_NavigationConfig(
style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as NavigationStyle,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NavigationItemConfig>,eventShell: freezed == eventShell ? _self.eventShell : eventShell // ignore: cast_nullable_to_non_nullable
as NavigationShell?,
  ));
}

/// Create a copy of NavigationConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NavigationShellCopyWith<$Res>? get eventShell {
    if (_self.eventShell == null) {
    return null;
  }

  return $NavigationShellCopyWith<$Res>(_self.eventShell!, (value) {
    return _then(_self.copyWith(eventShell: value));
  });
}
}


/// @nodoc
mixin _$NavigationShell {

 NavigationStyle get style; List<NavigationItemConfig> get items;
/// Create a copy of NavigationShell
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavigationShellCopyWith<NavigationShell> get copyWith => _$NavigationShellCopyWithImpl<NavigationShell>(this as NavigationShell, _$identity);

  /// Serializes this NavigationShell to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NavigationShell;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationShell&&(identical(other.style, _this.style) || other.style == _this.style)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NavigationShell;
  return Object.hash(runtimeType,_this.style,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as NavigationShell;
  return 'NavigationShell(style: ${_this.style}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $NavigationShellCopyWith<$Res>  {
  factory $NavigationShellCopyWith(NavigationShell value, $Res Function(NavigationShell) _then) = _$NavigationShellCopyWithImpl;
@useResult
$Res call({
 NavigationStyle style, List<NavigationItemConfig> items
});




}
/// @nodoc
class _$NavigationShellCopyWithImpl<$Res>
    implements $NavigationShellCopyWith<$Res> {
  _$NavigationShellCopyWithImpl(this._self, this._then);

  final NavigationShell _self;
  final $Res Function(NavigationShell) _then;

/// Create a copy of NavigationShell
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? style = null,Object? items = null,}) {
  return _then(NavigationShell(
style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as NavigationStyle,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NavigationItemConfig>,
  ));
}

}


/// Adds pattern-matching-related methods to [NavigationShell].
extension NavigationShellPatterns on NavigationShell {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NavigationShell value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NavigationShell() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NavigationShell value)  $default,){
final _that = this;
switch (_that) {
case _NavigationShell():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NavigationShell value)?  $default,){
final _that = this;
switch (_that) {
case _NavigationShell() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationStyle style,  List<NavigationItemConfig> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NavigationShell() when $default != null:
return $default(_that.style,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationStyle style,  List<NavigationItemConfig> items)  $default,) {final _that = this;
switch (_that) {
case _NavigationShell():
return $default(_that.style,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationStyle style,  List<NavigationItemConfig> items)?  $default,) {final _that = this;
switch (_that) {
case _NavigationShell() when $default != null:
return $default(_that.style,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NavigationShell implements NavigationShell {
  const _NavigationShell({required this.style, required  List<NavigationItemConfig> items}): _items = items;
  factory _NavigationShell.fromJson(Map<String, dynamic> json) => _$NavigationShellFromJson(json);

@override final  NavigationStyle style;
 final  List<NavigationItemConfig> _items;
@override List<NavigationItemConfig> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of NavigationShell
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavigationShellCopyWith<_NavigationShell> get copyWith => __$NavigationShellCopyWithImpl<_NavigationShell>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NavigationShellToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavigationShell&&(identical(other.style, style) || other.style == style)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,style,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'NavigationShell(style: $style, items: $items)';
}


}

/// @nodoc
abstract mixin class _$NavigationShellCopyWith<$Res> implements $NavigationShellCopyWith<$Res> {
  factory _$NavigationShellCopyWith(_NavigationShell value, $Res Function(_NavigationShell) _then) = __$NavigationShellCopyWithImpl;
@override @useResult
$Res call({
 NavigationStyle style, List<NavigationItemConfig> items
});




}
/// @nodoc
class __$NavigationShellCopyWithImpl<$Res>
    implements _$NavigationShellCopyWith<$Res> {
  __$NavigationShellCopyWithImpl(this._self, this._then);

  final _NavigationShell _self;
  final $Res Function(_NavigationShell) _then;

/// Create a copy of NavigationShell
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? style = null,Object? items = null,}) {
  return _then(_NavigationShell(
style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as NavigationStyle,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NavigationItemConfig>,
  ));
}


}


/// @nodoc
mixin _$NavigationItemConfig {

/// A fixed destination key or `workflow:<customWorkflowId>`.
 String get destination;/// Locale → label.
 Map<String, String> get label;/// Icon key (syntax-checked; the icon set is defined by the design
/// system).
 String get icon;
/// Create a copy of NavigationItemConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavigationItemConfigCopyWith<NavigationItemConfig> get copyWith => _$NavigationItemConfigCopyWithImpl<NavigationItemConfig>(this as NavigationItemConfig, _$identity);

  /// Serializes this NavigationItemConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NavigationItemConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationItemConfig&&(identical(other.destination, _this.destination) || other.destination == _this.destination)&&const DeepCollectionEquality().equals(other.label, _this.label)&&(identical(other.icon, _this.icon) || other.icon == _this.icon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NavigationItemConfig;
  return Object.hash(runtimeType,_this.destination,const DeepCollectionEquality().hash(_this.label),_this.icon);
}

@override
String toString() {
  final _this = this as NavigationItemConfig;
  return 'NavigationItemConfig(destination: ${_this.destination}, label: ${_this.label}, icon: ${_this.icon})';
}


}

/// @nodoc
abstract mixin class $NavigationItemConfigCopyWith<$Res>  {
  factory $NavigationItemConfigCopyWith(NavigationItemConfig value, $Res Function(NavigationItemConfig) _then) = _$NavigationItemConfigCopyWithImpl;
@useResult
$Res call({
 String destination, Map<String, String> label, String icon
});




}
/// @nodoc
class _$NavigationItemConfigCopyWithImpl<$Res>
    implements $NavigationItemConfigCopyWith<$Res> {
  _$NavigationItemConfigCopyWithImpl(this._self, this._then);

  final NavigationItemConfig _self;
  final $Res Function(NavigationItemConfig) _then;

/// Create a copy of NavigationItemConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? destination = null,Object? label = null,Object? icon = null,}) {
  return _then(NavigationItemConfig(
destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as Map<String, String>,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NavigationItemConfig].
extension NavigationItemConfigPatterns on NavigationItemConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NavigationItemConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NavigationItemConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NavigationItemConfig value)  $default,){
final _that = this;
switch (_that) {
case _NavigationItemConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NavigationItemConfig value)?  $default,){
final _that = this;
switch (_that) {
case _NavigationItemConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String destination,  Map<String, String> label,  String icon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NavigationItemConfig() when $default != null:
return $default(_that.destination,_that.label,_that.icon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String destination,  Map<String, String> label,  String icon)  $default,) {final _that = this;
switch (_that) {
case _NavigationItemConfig():
return $default(_that.destination,_that.label,_that.icon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String destination,  Map<String, String> label,  String icon)?  $default,) {final _that = this;
switch (_that) {
case _NavigationItemConfig() when $default != null:
return $default(_that.destination,_that.label,_that.icon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NavigationItemConfig implements NavigationItemConfig {
  const _NavigationItemConfig({required this.destination, required  Map<String, String> label, required this.icon}): _label = label;
  factory _NavigationItemConfig.fromJson(Map<String, dynamic> json) => _$NavigationItemConfigFromJson(json);

/// A fixed destination key or `workflow:<customWorkflowId>`.
@override final  String destination;
/// Locale → label.
 final  Map<String, String> _label;
/// Locale → label.
@override Map<String, String> get label {
  if (_label is EqualUnmodifiableMapView) return _label;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_label);
}

/// Icon key (syntax-checked; the icon set is defined by the design
/// system).
@override final  String icon;

/// Create a copy of NavigationItemConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavigationItemConfigCopyWith<_NavigationItemConfig> get copyWith => __$NavigationItemConfigCopyWithImpl<_NavigationItemConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NavigationItemConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavigationItemConfig&&(identical(other.destination, destination) || other.destination == destination)&&const DeepCollectionEquality().equals(other.label, _label)&&(identical(other.icon, icon) || other.icon == icon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,destination,const DeepCollectionEquality().hash(_label),icon);
}

@override
String toString() {
    return 'NavigationItemConfig(destination: $destination, label: $label, icon: $icon)';
}


}

/// @nodoc
abstract mixin class _$NavigationItemConfigCopyWith<$Res> implements $NavigationItemConfigCopyWith<$Res> {
  factory _$NavigationItemConfigCopyWith(_NavigationItemConfig value, $Res Function(_NavigationItemConfig) _then) = __$NavigationItemConfigCopyWithImpl;
@override @useResult
$Res call({
 String destination, Map<String, String> label, String icon
});




}
/// @nodoc
class __$NavigationItemConfigCopyWithImpl<$Res>
    implements _$NavigationItemConfigCopyWith<$Res> {
  __$NavigationItemConfigCopyWithImpl(this._self, this._then);

  final _NavigationItemConfig _self;
  final $Res Function(_NavigationItemConfig) _then;

/// Create a copy of NavigationItemConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? destination = null,Object? label = null,Object? icon = null,}) {
  return _then(_NavigationItemConfig(
destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self._label : label // ignore: cast_nullable_to_non_nullable
as Map<String, String>,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
