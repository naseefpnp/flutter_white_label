// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'features.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Features {

 SessionsFeature? get sessions; ToggleFeature? get speakers; ToggleFeature? get registration; ToggleFeature? get community; ToggleFeature? get membership; CmeFeature? get cme; ToggleFeature? get certificates; NotificationsFeature? get notifications; EventDirectoryFeature? get eventDirectory; ToggleFeature? get myEvents;
/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeaturesCopyWith<Features> get copyWith => _$FeaturesCopyWithImpl<Features>(this as Features, _$identity);

  /// Serializes this Features to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Features;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Features&&(identical(other.sessions, _this.sessions) || other.sessions == _this.sessions)&&(identical(other.speakers, _this.speakers) || other.speakers == _this.speakers)&&(identical(other.registration, _this.registration) || other.registration == _this.registration)&&(identical(other.community, _this.community) || other.community == _this.community)&&(identical(other.membership, _this.membership) || other.membership == _this.membership)&&(identical(other.cme, _this.cme) || other.cme == _this.cme)&&(identical(other.certificates, _this.certificates) || other.certificates == _this.certificates)&&(identical(other.notifications, _this.notifications) || other.notifications == _this.notifications)&&(identical(other.eventDirectory, _this.eventDirectory) || other.eventDirectory == _this.eventDirectory)&&(identical(other.myEvents, _this.myEvents) || other.myEvents == _this.myEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Features;
  return Object.hash(runtimeType,_this.sessions,_this.speakers,_this.registration,_this.community,_this.membership,_this.cme,_this.certificates,_this.notifications,_this.eventDirectory,_this.myEvents);
}

@override
String toString() {
  final _this = this as Features;
  return 'Features(sessions: ${_this.sessions}, speakers: ${_this.speakers}, registration: ${_this.registration}, community: ${_this.community}, membership: ${_this.membership}, cme: ${_this.cme}, certificates: ${_this.certificates}, notifications: ${_this.notifications}, eventDirectory: ${_this.eventDirectory}, myEvents: ${_this.myEvents})';
}


}

/// @nodoc
abstract mixin class $FeaturesCopyWith<$Res>  {
  factory $FeaturesCopyWith(Features value, $Res Function(Features) _then) = _$FeaturesCopyWithImpl;
@useResult
$Res call({
 SessionsFeature? sessions, ToggleFeature? speakers, ToggleFeature? registration, ToggleFeature? community, ToggleFeature? membership, CmeFeature? cme, ToggleFeature? certificates, NotificationsFeature? notifications, EventDirectoryFeature? eventDirectory, ToggleFeature? myEvents
});


$SessionsFeatureCopyWith<$Res>? get sessions;$ToggleFeatureCopyWith<$Res>? get speakers;$ToggleFeatureCopyWith<$Res>? get registration;$ToggleFeatureCopyWith<$Res>? get community;$ToggleFeatureCopyWith<$Res>? get membership;$CmeFeatureCopyWith<$Res>? get cme;$ToggleFeatureCopyWith<$Res>? get certificates;$NotificationsFeatureCopyWith<$Res>? get notifications;$EventDirectoryFeatureCopyWith<$Res>? get eventDirectory;$ToggleFeatureCopyWith<$Res>? get myEvents;

}
/// @nodoc
class _$FeaturesCopyWithImpl<$Res>
    implements $FeaturesCopyWith<$Res> {
  _$FeaturesCopyWithImpl(this._self, this._then);

  final Features _self;
  final $Res Function(Features) _then;

/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessions = freezed,Object? speakers = freezed,Object? registration = freezed,Object? community = freezed,Object? membership = freezed,Object? cme = freezed,Object? certificates = freezed,Object? notifications = freezed,Object? eventDirectory = freezed,Object? myEvents = freezed,}) {
  return _then(Features(
sessions: freezed == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as SessionsFeature?,speakers: freezed == speakers ? _self.speakers : speakers // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,registration: freezed == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,community: freezed == community ? _self.community : community // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,membership: freezed == membership ? _self.membership : membership // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,cme: freezed == cme ? _self.cme : cme // ignore: cast_nullable_to_non_nullable
as CmeFeature?,certificates: freezed == certificates ? _self.certificates : certificates // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,notifications: freezed == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as NotificationsFeature?,eventDirectory: freezed == eventDirectory ? _self.eventDirectory : eventDirectory // ignore: cast_nullable_to_non_nullable
as EventDirectoryFeature?,myEvents: freezed == myEvents ? _self.myEvents : myEvents // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,
  ));
}
/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionsFeatureCopyWith<$Res>? get sessions {
    if (_self.sessions == null) {
    return null;
  }

  return $SessionsFeatureCopyWith<$Res>(_self.sessions!, (value) {
    return _then(_self.copyWith(sessions: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get speakers {
    if (_self.speakers == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.speakers!, (value) {
    return _then(_self.copyWith(speakers: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get registration {
    if (_self.registration == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.registration!, (value) {
    return _then(_self.copyWith(registration: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get community {
    if (_self.community == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.community!, (value) {
    return _then(_self.copyWith(community: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get membership {
    if (_self.membership == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.membership!, (value) {
    return _then(_self.copyWith(membership: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CmeFeatureCopyWith<$Res>? get cme {
    if (_self.cme == null) {
    return null;
  }

  return $CmeFeatureCopyWith<$Res>(_self.cme!, (value) {
    return _then(_self.copyWith(cme: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get certificates {
    if (_self.certificates == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.certificates!, (value) {
    return _then(_self.copyWith(certificates: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationsFeatureCopyWith<$Res>? get notifications {
    if (_self.notifications == null) {
    return null;
  }

  return $NotificationsFeatureCopyWith<$Res>(_self.notifications!, (value) {
    return _then(_self.copyWith(notifications: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventDirectoryFeatureCopyWith<$Res>? get eventDirectory {
    if (_self.eventDirectory == null) {
    return null;
  }

  return $EventDirectoryFeatureCopyWith<$Res>(_self.eventDirectory!, (value) {
    return _then(_self.copyWith(eventDirectory: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get myEvents {
    if (_self.myEvents == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.myEvents!, (value) {
    return _then(_self.copyWith(myEvents: value));
  });
}
}


/// Adds pattern-matching-related methods to [Features].
extension FeaturesPatterns on Features {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Features value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Features() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Features value)  $default,){
final _that = this;
switch (_that) {
case _Features():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Features value)?  $default,){
final _that = this;
switch (_that) {
case _Features() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SessionsFeature? sessions,  ToggleFeature? speakers,  ToggleFeature? registration,  ToggleFeature? community,  ToggleFeature? membership,  CmeFeature? cme,  ToggleFeature? certificates,  NotificationsFeature? notifications,  EventDirectoryFeature? eventDirectory,  ToggleFeature? myEvents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Features() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SessionsFeature? sessions,  ToggleFeature? speakers,  ToggleFeature? registration,  ToggleFeature? community,  ToggleFeature? membership,  CmeFeature? cme,  ToggleFeature? certificates,  NotificationsFeature? notifications,  EventDirectoryFeature? eventDirectory,  ToggleFeature? myEvents)  $default,) {final _that = this;
switch (_that) {
case _Features():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SessionsFeature? sessions,  ToggleFeature? speakers,  ToggleFeature? registration,  ToggleFeature? community,  ToggleFeature? membership,  CmeFeature? cme,  ToggleFeature? certificates,  NotificationsFeature? notifications,  EventDirectoryFeature? eventDirectory,  ToggleFeature? myEvents)?  $default,) {final _that = this;
switch (_that) {
case _Features() when $default != null:
return $default(_that.sessions,_that.speakers,_that.registration,_that.community,_that.membership,_that.cme,_that.certificates,_that.notifications,_that.eventDirectory,_that.myEvents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Features implements Features {
  const _Features({this.sessions, this.speakers, this.registration, this.community, this.membership, this.cme, this.certificates, this.notifications, this.eventDirectory, this.myEvents});
  factory _Features.fromJson(Map<String, dynamic> json) => _$FeaturesFromJson(json);

@override final  SessionsFeature? sessions;
@override final  ToggleFeature? speakers;
@override final  ToggleFeature? registration;
@override final  ToggleFeature? community;
@override final  ToggleFeature? membership;
@override final  CmeFeature? cme;
@override final  ToggleFeature? certificates;
@override final  NotificationsFeature? notifications;
@override final  EventDirectoryFeature? eventDirectory;
@override final  ToggleFeature? myEvents;

/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeaturesCopyWith<_Features> get copyWith => __$FeaturesCopyWithImpl<_Features>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeaturesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Features&&(identical(other.sessions, sessions) || other.sessions == sessions)&&(identical(other.speakers, speakers) || other.speakers == speakers)&&(identical(other.registration, registration) || other.registration == registration)&&(identical(other.community, community) || other.community == community)&&(identical(other.membership, membership) || other.membership == membership)&&(identical(other.cme, cme) || other.cme == cme)&&(identical(other.certificates, certificates) || other.certificates == certificates)&&(identical(other.notifications, notifications) || other.notifications == notifications)&&(identical(other.eventDirectory, eventDirectory) || other.eventDirectory == eventDirectory)&&(identical(other.myEvents, myEvents) || other.myEvents == myEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sessions,speakers,registration,community,membership,cme,certificates,notifications,eventDirectory,myEvents);
}

@override
String toString() {
    return 'Features(sessions: $sessions, speakers: $speakers, registration: $registration, community: $community, membership: $membership, cme: $cme, certificates: $certificates, notifications: $notifications, eventDirectory: $eventDirectory, myEvents: $myEvents)';
}


}

/// @nodoc
abstract mixin class _$FeaturesCopyWith<$Res> implements $FeaturesCopyWith<$Res> {
  factory _$FeaturesCopyWith(_Features value, $Res Function(_Features) _then) = __$FeaturesCopyWithImpl;
@override @useResult
$Res call({
 SessionsFeature? sessions, ToggleFeature? speakers, ToggleFeature? registration, ToggleFeature? community, ToggleFeature? membership, CmeFeature? cme, ToggleFeature? certificates, NotificationsFeature? notifications, EventDirectoryFeature? eventDirectory, ToggleFeature? myEvents
});


@override $SessionsFeatureCopyWith<$Res>? get sessions;@override $ToggleFeatureCopyWith<$Res>? get speakers;@override $ToggleFeatureCopyWith<$Res>? get registration;@override $ToggleFeatureCopyWith<$Res>? get community;@override $ToggleFeatureCopyWith<$Res>? get membership;@override $CmeFeatureCopyWith<$Res>? get cme;@override $ToggleFeatureCopyWith<$Res>? get certificates;@override $NotificationsFeatureCopyWith<$Res>? get notifications;@override $EventDirectoryFeatureCopyWith<$Res>? get eventDirectory;@override $ToggleFeatureCopyWith<$Res>? get myEvents;

}
/// @nodoc
class __$FeaturesCopyWithImpl<$Res>
    implements _$FeaturesCopyWith<$Res> {
  __$FeaturesCopyWithImpl(this._self, this._then);

  final _Features _self;
  final $Res Function(_Features) _then;

/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessions = freezed,Object? speakers = freezed,Object? registration = freezed,Object? community = freezed,Object? membership = freezed,Object? cme = freezed,Object? certificates = freezed,Object? notifications = freezed,Object? eventDirectory = freezed,Object? myEvents = freezed,}) {
  return _then(_Features(
sessions: freezed == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as SessionsFeature?,speakers: freezed == speakers ? _self.speakers : speakers // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,registration: freezed == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,community: freezed == community ? _self.community : community // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,membership: freezed == membership ? _self.membership : membership // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,cme: freezed == cme ? _self.cme : cme // ignore: cast_nullable_to_non_nullable
as CmeFeature?,certificates: freezed == certificates ? _self.certificates : certificates // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,notifications: freezed == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as NotificationsFeature?,eventDirectory: freezed == eventDirectory ? _self.eventDirectory : eventDirectory // ignore: cast_nullable_to_non_nullable
as EventDirectoryFeature?,myEvents: freezed == myEvents ? _self.myEvents : myEvents // ignore: cast_nullable_to_non_nullable
as ToggleFeature?,
  ));
}

/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionsFeatureCopyWith<$Res>? get sessions {
    if (_self.sessions == null) {
    return null;
  }

  return $SessionsFeatureCopyWith<$Res>(_self.sessions!, (value) {
    return _then(_self.copyWith(sessions: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get speakers {
    if (_self.speakers == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.speakers!, (value) {
    return _then(_self.copyWith(speakers: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get registration {
    if (_self.registration == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.registration!, (value) {
    return _then(_self.copyWith(registration: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get community {
    if (_self.community == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.community!, (value) {
    return _then(_self.copyWith(community: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get membership {
    if (_self.membership == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.membership!, (value) {
    return _then(_self.copyWith(membership: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CmeFeatureCopyWith<$Res>? get cme {
    if (_self.cme == null) {
    return null;
  }

  return $CmeFeatureCopyWith<$Res>(_self.cme!, (value) {
    return _then(_self.copyWith(cme: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get certificates {
    if (_self.certificates == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.certificates!, (value) {
    return _then(_self.copyWith(certificates: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationsFeatureCopyWith<$Res>? get notifications {
    if (_self.notifications == null) {
    return null;
  }

  return $NotificationsFeatureCopyWith<$Res>(_self.notifications!, (value) {
    return _then(_self.copyWith(notifications: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventDirectoryFeatureCopyWith<$Res>? get eventDirectory {
    if (_self.eventDirectory == null) {
    return null;
  }

  return $EventDirectoryFeatureCopyWith<$Res>(_self.eventDirectory!, (value) {
    return _then(_self.copyWith(eventDirectory: value));
  });
}/// Create a copy of Features
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<$Res>? get myEvents {
    if (_self.myEvents == null) {
    return null;
  }

  return $ToggleFeatureCopyWith<$Res>(_self.myEvents!, (value) {
    return _then(_self.copyWith(myEvents: value));
  });
}
}


/// @nodoc
mixin _$ToggleFeature {

 bool get enabled;
/// Create a copy of ToggleFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleFeatureCopyWith<ToggleFeature> get copyWith => _$ToggleFeatureCopyWithImpl<ToggleFeature>(this as ToggleFeature, _$identity);

  /// Serializes this ToggleFeature to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ToggleFeature;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleFeature&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ToggleFeature;
  return Object.hash(runtimeType,_this.enabled);
}

@override
String toString() {
  final _this = this as ToggleFeature;
  return 'ToggleFeature(enabled: ${_this.enabled})';
}


}

/// @nodoc
abstract mixin class $ToggleFeatureCopyWith<$Res>  {
  factory $ToggleFeatureCopyWith(ToggleFeature value, $Res Function(ToggleFeature) _then) = _$ToggleFeatureCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$ToggleFeatureCopyWithImpl<$Res>
    implements $ToggleFeatureCopyWith<$Res> {
  _$ToggleFeatureCopyWithImpl(this._self, this._then);

  final ToggleFeature _self;
  final $Res Function(ToggleFeature) _then;

/// Create a copy of ToggleFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,}) {
  return _then(ToggleFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ToggleFeature].
extension ToggleFeaturePatterns on ToggleFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ToggleFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ToggleFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ToggleFeature value)  $default,){
final _that = this;
switch (_that) {
case _ToggleFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ToggleFeature value)?  $default,){
final _that = this;
switch (_that) {
case _ToggleFeature() when $default != null:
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
case _ToggleFeature() when $default != null:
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
case _ToggleFeature():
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
case _ToggleFeature() when $default != null:
return $default(_that.enabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ToggleFeature implements ToggleFeature {
  const _ToggleFeature({required this.enabled});
  factory _ToggleFeature.fromJson(Map<String, dynamic> json) => _$ToggleFeatureFromJson(json);

@override final  bool enabled;

/// Create a copy of ToggleFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleFeatureCopyWith<_ToggleFeature> get copyWith => __$ToggleFeatureCopyWithImpl<_ToggleFeature>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToggleFeatureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleFeature&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'ToggleFeature(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$ToggleFeatureCopyWith<$Res> implements $ToggleFeatureCopyWith<$Res> {
  factory _$ToggleFeatureCopyWith(_ToggleFeature value, $Res Function(_ToggleFeature) _then) = __$ToggleFeatureCopyWithImpl;
@override @useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class __$ToggleFeatureCopyWithImpl<$Res>
    implements _$ToggleFeatureCopyWith<$Res> {
  __$ToggleFeatureCopyWithImpl(this._self, this._then);

  final _ToggleFeature _self;
  final $Res Function(_ToggleFeature) _then;

/// Create a copy of ToggleFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(_ToggleFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SessionsFeature {

 bool get enabled; SessionsOptions? get options;
/// Create a copy of SessionsFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionsFeatureCopyWith<SessionsFeature> get copyWith => _$SessionsFeatureCopyWithImpl<SessionsFeature>(this as SessionsFeature, _$identity);

  /// Serializes this SessionsFeature to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionsFeature;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionsFeature&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.options, _this.options) || other.options == _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionsFeature;
  return Object.hash(runtimeType,_this.enabled,_this.options);
}

@override
String toString() {
  final _this = this as SessionsFeature;
  return 'SessionsFeature(enabled: ${_this.enabled}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $SessionsFeatureCopyWith<$Res>  {
  factory $SessionsFeatureCopyWith(SessionsFeature value, $Res Function(SessionsFeature) _then) = _$SessionsFeatureCopyWithImpl;
@useResult
$Res call({
 bool enabled, SessionsOptions? options
});


$SessionsOptionsCopyWith<$Res>? get options;

}
/// @nodoc
class _$SessionsFeatureCopyWithImpl<$Res>
    implements $SessionsFeatureCopyWith<$Res> {
  _$SessionsFeatureCopyWithImpl(this._self, this._then);

  final SessionsFeature _self;
  final $Res Function(SessionsFeature) _then;

/// Create a copy of SessionsFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? options = freezed,}) {
  return _then(SessionsFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as SessionsOptions?,
  ));
}
/// Create a copy of SessionsFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionsOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $SessionsOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionsFeature].
extension SessionsFeaturePatterns on SessionsFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionsFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionsFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionsFeature value)  $default,){
final _that = this;
switch (_that) {
case _SessionsFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionsFeature value)?  $default,){
final _that = this;
switch (_that) {
case _SessionsFeature() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  SessionsOptions? options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionsFeature() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  SessionsOptions? options)  $default,) {final _that = this;
switch (_that) {
case _SessionsFeature():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  SessionsOptions? options)?  $default,) {final _that = this;
switch (_that) {
case _SessionsFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionsFeature implements SessionsFeature {
  const _SessionsFeature({required this.enabled, this.options});
  factory _SessionsFeature.fromJson(Map<String, dynamic> json) => _$SessionsFeatureFromJson(json);

@override final  bool enabled;
@override final  SessionsOptions? options;

/// Create a copy of SessionsFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionsFeatureCopyWith<_SessionsFeature> get copyWith => __$SessionsFeatureCopyWithImpl<_SessionsFeature>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionsFeatureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionsFeature&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.options, options) || other.options == options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,options);
}

@override
String toString() {
    return 'SessionsFeature(enabled: $enabled, options: $options)';
}


}

/// @nodoc
abstract mixin class _$SessionsFeatureCopyWith<$Res> implements $SessionsFeatureCopyWith<$Res> {
  factory _$SessionsFeatureCopyWith(_SessionsFeature value, $Res Function(_SessionsFeature) _then) = __$SessionsFeatureCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, SessionsOptions? options
});


@override $SessionsOptionsCopyWith<$Res>? get options;

}
/// @nodoc
class __$SessionsFeatureCopyWithImpl<$Res>
    implements _$SessionsFeatureCopyWith<$Res> {
  __$SessionsFeatureCopyWithImpl(this._self, this._then);

  final _SessionsFeature _self;
  final $Res Function(_SessionsFeature) _then;

/// Create a copy of SessionsFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? options = freezed,}) {
  return _then(_SessionsFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as SessionsOptions?,
  ));
}

/// Create a copy of SessionsFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionsOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $SessionsOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// @nodoc
mixin _$SessionsOptions {

 bool? get showTracks; bool? get personalSchedule;
/// Create a copy of SessionsOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionsOptionsCopyWith<SessionsOptions> get copyWith => _$SessionsOptionsCopyWithImpl<SessionsOptions>(this as SessionsOptions, _$identity);

  /// Serializes this SessionsOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionsOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionsOptions&&(identical(other.showTracks, _this.showTracks) || other.showTracks == _this.showTracks)&&(identical(other.personalSchedule, _this.personalSchedule) || other.personalSchedule == _this.personalSchedule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionsOptions;
  return Object.hash(runtimeType,_this.showTracks,_this.personalSchedule);
}

@override
String toString() {
  final _this = this as SessionsOptions;
  return 'SessionsOptions(showTracks: ${_this.showTracks}, personalSchedule: ${_this.personalSchedule})';
}


}

/// @nodoc
abstract mixin class $SessionsOptionsCopyWith<$Res>  {
  factory $SessionsOptionsCopyWith(SessionsOptions value, $Res Function(SessionsOptions) _then) = _$SessionsOptionsCopyWithImpl;
@useResult
$Res call({
 bool? showTracks, bool? personalSchedule
});




}
/// @nodoc
class _$SessionsOptionsCopyWithImpl<$Res>
    implements $SessionsOptionsCopyWith<$Res> {
  _$SessionsOptionsCopyWithImpl(this._self, this._then);

  final SessionsOptions _self;
  final $Res Function(SessionsOptions) _then;

/// Create a copy of SessionsOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? showTracks = freezed,Object? personalSchedule = freezed,}) {
  return _then(SessionsOptions(
showTracks: freezed == showTracks ? _self.showTracks : showTracks // ignore: cast_nullable_to_non_nullable
as bool?,personalSchedule: freezed == personalSchedule ? _self.personalSchedule : personalSchedule // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionsOptions].
extension SessionsOptionsPatterns on SessionsOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionsOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionsOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionsOptions value)  $default,){
final _that = this;
switch (_that) {
case _SessionsOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionsOptions value)?  $default,){
final _that = this;
switch (_that) {
case _SessionsOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? showTracks,  bool? personalSchedule)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionsOptions() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? showTracks,  bool? personalSchedule)  $default,) {final _that = this;
switch (_that) {
case _SessionsOptions():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? showTracks,  bool? personalSchedule)?  $default,) {final _that = this;
switch (_that) {
case _SessionsOptions() when $default != null:
return $default(_that.showTracks,_that.personalSchedule);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionsOptions implements SessionsOptions {
  const _SessionsOptions({this.showTracks, this.personalSchedule});
  factory _SessionsOptions.fromJson(Map<String, dynamic> json) => _$SessionsOptionsFromJson(json);

@override final  bool? showTracks;
@override final  bool? personalSchedule;

/// Create a copy of SessionsOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionsOptionsCopyWith<_SessionsOptions> get copyWith => __$SessionsOptionsCopyWithImpl<_SessionsOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionsOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionsOptions&&(identical(other.showTracks, showTracks) || other.showTracks == showTracks)&&(identical(other.personalSchedule, personalSchedule) || other.personalSchedule == personalSchedule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,showTracks,personalSchedule);
}

@override
String toString() {
    return 'SessionsOptions(showTracks: $showTracks, personalSchedule: $personalSchedule)';
}


}

/// @nodoc
abstract mixin class _$SessionsOptionsCopyWith<$Res> implements $SessionsOptionsCopyWith<$Res> {
  factory _$SessionsOptionsCopyWith(_SessionsOptions value, $Res Function(_SessionsOptions) _then) = __$SessionsOptionsCopyWithImpl;
@override @useResult
$Res call({
 bool? showTracks, bool? personalSchedule
});




}
/// @nodoc
class __$SessionsOptionsCopyWithImpl<$Res>
    implements _$SessionsOptionsCopyWith<$Res> {
  __$SessionsOptionsCopyWithImpl(this._self, this._then);

  final _SessionsOptions _self;
  final $Res Function(_SessionsOptions) _then;

/// Create a copy of SessionsOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? showTracks = freezed,Object? personalSchedule = freezed,}) {
  return _then(_SessionsOptions(
showTracks: freezed == showTracks ? _self.showTracks : showTracks // ignore: cast_nullable_to_non_nullable
as bool?,personalSchedule: freezed == personalSchedule ? _self.personalSchedule : personalSchedule // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$CmeFeature {

 bool get enabled; CmeOptions? get options;
/// Create a copy of CmeFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CmeFeatureCopyWith<CmeFeature> get copyWith => _$CmeFeatureCopyWithImpl<CmeFeature>(this as CmeFeature, _$identity);

  /// Serializes this CmeFeature to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CmeFeature;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmeFeature&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.options, _this.options) || other.options == _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CmeFeature;
  return Object.hash(runtimeType,_this.enabled,_this.options);
}

@override
String toString() {
  final _this = this as CmeFeature;
  return 'CmeFeature(enabled: ${_this.enabled}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $CmeFeatureCopyWith<$Res>  {
  factory $CmeFeatureCopyWith(CmeFeature value, $Res Function(CmeFeature) _then) = _$CmeFeatureCopyWithImpl;
@useResult
$Res call({
 bool enabled, CmeOptions? options
});


$CmeOptionsCopyWith<$Res>? get options;

}
/// @nodoc
class _$CmeFeatureCopyWithImpl<$Res>
    implements $CmeFeatureCopyWith<$Res> {
  _$CmeFeatureCopyWithImpl(this._self, this._then);

  final CmeFeature _self;
  final $Res Function(CmeFeature) _then;

/// Create a copy of CmeFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? options = freezed,}) {
  return _then(CmeFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as CmeOptions?,
  ));
}
/// Create a copy of CmeFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CmeOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $CmeOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// Adds pattern-matching-related methods to [CmeFeature].
extension CmeFeaturePatterns on CmeFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CmeFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CmeFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CmeFeature value)  $default,){
final _that = this;
switch (_that) {
case _CmeFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CmeFeature value)?  $default,){
final _that = this;
switch (_that) {
case _CmeFeature() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  CmeOptions? options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CmeFeature() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  CmeOptions? options)  $default,) {final _that = this;
switch (_that) {
case _CmeFeature():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  CmeOptions? options)?  $default,) {final _that = this;
switch (_that) {
case _CmeFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CmeFeature implements CmeFeature {
  const _CmeFeature({required this.enabled, this.options});
  factory _CmeFeature.fromJson(Map<String, dynamic> json) => _$CmeFeatureFromJson(json);

@override final  bool enabled;
@override final  CmeOptions? options;

/// Create a copy of CmeFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CmeFeatureCopyWith<_CmeFeature> get copyWith => __$CmeFeatureCopyWithImpl<_CmeFeature>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CmeFeatureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CmeFeature&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.options, options) || other.options == options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,options);
}

@override
String toString() {
    return 'CmeFeature(enabled: $enabled, options: $options)';
}


}

/// @nodoc
abstract mixin class _$CmeFeatureCopyWith<$Res> implements $CmeFeatureCopyWith<$Res> {
  factory _$CmeFeatureCopyWith(_CmeFeature value, $Res Function(_CmeFeature) _then) = __$CmeFeatureCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, CmeOptions? options
});


@override $CmeOptionsCopyWith<$Res>? get options;

}
/// @nodoc
class __$CmeFeatureCopyWithImpl<$Res>
    implements _$CmeFeatureCopyWith<$Res> {
  __$CmeFeatureCopyWithImpl(this._self, this._then);

  final _CmeFeature _self;
  final $Res Function(_CmeFeature) _then;

/// Create a copy of CmeFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? options = freezed,}) {
  return _then(_CmeFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as CmeOptions?,
  ));
}

/// Create a copy of CmeFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CmeOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $CmeOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// @nodoc
mixin _$CmeOptions {

 bool? get showTranscript;
/// Create a copy of CmeOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CmeOptionsCopyWith<CmeOptions> get copyWith => _$CmeOptionsCopyWithImpl<CmeOptions>(this as CmeOptions, _$identity);

  /// Serializes this CmeOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CmeOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmeOptions&&(identical(other.showTranscript, _this.showTranscript) || other.showTranscript == _this.showTranscript));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CmeOptions;
  return Object.hash(runtimeType,_this.showTranscript);
}

@override
String toString() {
  final _this = this as CmeOptions;
  return 'CmeOptions(showTranscript: ${_this.showTranscript})';
}


}

/// @nodoc
abstract mixin class $CmeOptionsCopyWith<$Res>  {
  factory $CmeOptionsCopyWith(CmeOptions value, $Res Function(CmeOptions) _then) = _$CmeOptionsCopyWithImpl;
@useResult
$Res call({
 bool? showTranscript
});




}
/// @nodoc
class _$CmeOptionsCopyWithImpl<$Res>
    implements $CmeOptionsCopyWith<$Res> {
  _$CmeOptionsCopyWithImpl(this._self, this._then);

  final CmeOptions _self;
  final $Res Function(CmeOptions) _then;

/// Create a copy of CmeOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? showTranscript = freezed,}) {
  return _then(CmeOptions(
showTranscript: freezed == showTranscript ? _self.showTranscript : showTranscript // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [CmeOptions].
extension CmeOptionsPatterns on CmeOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CmeOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CmeOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CmeOptions value)  $default,){
final _that = this;
switch (_that) {
case _CmeOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CmeOptions value)?  $default,){
final _that = this;
switch (_that) {
case _CmeOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? showTranscript)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CmeOptions() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? showTranscript)  $default,) {final _that = this;
switch (_that) {
case _CmeOptions():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? showTranscript)?  $default,) {final _that = this;
switch (_that) {
case _CmeOptions() when $default != null:
return $default(_that.showTranscript);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CmeOptions implements CmeOptions {
  const _CmeOptions({this.showTranscript});
  factory _CmeOptions.fromJson(Map<String, dynamic> json) => _$CmeOptionsFromJson(json);

@override final  bool? showTranscript;

/// Create a copy of CmeOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CmeOptionsCopyWith<_CmeOptions> get copyWith => __$CmeOptionsCopyWithImpl<_CmeOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CmeOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CmeOptions&&(identical(other.showTranscript, showTranscript) || other.showTranscript == showTranscript));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,showTranscript);
}

@override
String toString() {
    return 'CmeOptions(showTranscript: $showTranscript)';
}


}

/// @nodoc
abstract mixin class _$CmeOptionsCopyWith<$Res> implements $CmeOptionsCopyWith<$Res> {
  factory _$CmeOptionsCopyWith(_CmeOptions value, $Res Function(_CmeOptions) _then) = __$CmeOptionsCopyWithImpl;
@override @useResult
$Res call({
 bool? showTranscript
});




}
/// @nodoc
class __$CmeOptionsCopyWithImpl<$Res>
    implements _$CmeOptionsCopyWith<$Res> {
  __$CmeOptionsCopyWithImpl(this._self, this._then);

  final _CmeOptions _self;
  final $Res Function(_CmeOptions) _then;

/// Create a copy of CmeOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? showTranscript = freezed,}) {
  return _then(_CmeOptions(
showTranscript: freezed == showTranscript ? _self.showTranscript : showTranscript // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$NotificationsFeature {

 bool get enabled; NotificationsOptions? get options;
/// Create a copy of NotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsFeatureCopyWith<NotificationsFeature> get copyWith => _$NotificationsFeatureCopyWithImpl<NotificationsFeature>(this as NotificationsFeature, _$identity);

  /// Serializes this NotificationsFeature to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationsFeature;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsFeature&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.options, _this.options) || other.options == _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationsFeature;
  return Object.hash(runtimeType,_this.enabled,_this.options);
}

@override
String toString() {
  final _this = this as NotificationsFeature;
  return 'NotificationsFeature(enabled: ${_this.enabled}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $NotificationsFeatureCopyWith<$Res>  {
  factory $NotificationsFeatureCopyWith(NotificationsFeature value, $Res Function(NotificationsFeature) _then) = _$NotificationsFeatureCopyWithImpl;
@useResult
$Res call({
 bool enabled, NotificationsOptions? options
});


$NotificationsOptionsCopyWith<$Res>? get options;

}
/// @nodoc
class _$NotificationsFeatureCopyWithImpl<$Res>
    implements $NotificationsFeatureCopyWith<$Res> {
  _$NotificationsFeatureCopyWithImpl(this._self, this._then);

  final NotificationsFeature _self;
  final $Res Function(NotificationsFeature) _then;

/// Create a copy of NotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? options = freezed,}) {
  return _then(NotificationsFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as NotificationsOptions?,
  ));
}
/// Create a copy of NotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationsOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $NotificationsOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationsFeature].
extension NotificationsFeaturePatterns on NotificationsFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationsFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationsFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationsFeature value)  $default,){
final _that = this;
switch (_that) {
case _NotificationsFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationsFeature value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationsFeature() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  NotificationsOptions? options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationsFeature() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  NotificationsOptions? options)  $default,) {final _that = this;
switch (_that) {
case _NotificationsFeature():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  NotificationsOptions? options)?  $default,) {final _that = this;
switch (_that) {
case _NotificationsFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationsFeature implements NotificationsFeature {
  const _NotificationsFeature({required this.enabled, this.options});
  factory _NotificationsFeature.fromJson(Map<String, dynamic> json) => _$NotificationsFeatureFromJson(json);

@override final  bool enabled;
@override final  NotificationsOptions? options;

/// Create a copy of NotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationsFeatureCopyWith<_NotificationsFeature> get copyWith => __$NotificationsFeatureCopyWithImpl<_NotificationsFeature>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationsFeatureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsFeature&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.options, options) || other.options == options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,options);
}

@override
String toString() {
    return 'NotificationsFeature(enabled: $enabled, options: $options)';
}


}

/// @nodoc
abstract mixin class _$NotificationsFeatureCopyWith<$Res> implements $NotificationsFeatureCopyWith<$Res> {
  factory _$NotificationsFeatureCopyWith(_NotificationsFeature value, $Res Function(_NotificationsFeature) _then) = __$NotificationsFeatureCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, NotificationsOptions? options
});


@override $NotificationsOptionsCopyWith<$Res>? get options;

}
/// @nodoc
class __$NotificationsFeatureCopyWithImpl<$Res>
    implements _$NotificationsFeatureCopyWith<$Res> {
  __$NotificationsFeatureCopyWithImpl(this._self, this._then);

  final _NotificationsFeature _self;
  final $Res Function(_NotificationsFeature) _then;

/// Create a copy of NotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? options = freezed,}) {
  return _then(_NotificationsFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as NotificationsOptions?,
  ));
}

/// Create a copy of NotificationsFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationsOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $NotificationsOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// @nodoc
mixin _$NotificationsOptions {

 bool? get inbox;
/// Create a copy of NotificationsOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsOptionsCopyWith<NotificationsOptions> get copyWith => _$NotificationsOptionsCopyWithImpl<NotificationsOptions>(this as NotificationsOptions, _$identity);

  /// Serializes this NotificationsOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationsOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsOptions&&(identical(other.inbox, _this.inbox) || other.inbox == _this.inbox));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationsOptions;
  return Object.hash(runtimeType,_this.inbox);
}

@override
String toString() {
  final _this = this as NotificationsOptions;
  return 'NotificationsOptions(inbox: ${_this.inbox})';
}


}

/// @nodoc
abstract mixin class $NotificationsOptionsCopyWith<$Res>  {
  factory $NotificationsOptionsCopyWith(NotificationsOptions value, $Res Function(NotificationsOptions) _then) = _$NotificationsOptionsCopyWithImpl;
@useResult
$Res call({
 bool? inbox
});




}
/// @nodoc
class _$NotificationsOptionsCopyWithImpl<$Res>
    implements $NotificationsOptionsCopyWith<$Res> {
  _$NotificationsOptionsCopyWithImpl(this._self, this._then);

  final NotificationsOptions _self;
  final $Res Function(NotificationsOptions) _then;

/// Create a copy of NotificationsOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inbox = freezed,}) {
  return _then(NotificationsOptions(
inbox: freezed == inbox ? _self.inbox : inbox // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationsOptions].
extension NotificationsOptionsPatterns on NotificationsOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationsOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationsOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationsOptions value)  $default,){
final _that = this;
switch (_that) {
case _NotificationsOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationsOptions value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationsOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? inbox)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationsOptions() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? inbox)  $default,) {final _that = this;
switch (_that) {
case _NotificationsOptions():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? inbox)?  $default,) {final _that = this;
switch (_that) {
case _NotificationsOptions() when $default != null:
return $default(_that.inbox);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationsOptions implements NotificationsOptions {
  const _NotificationsOptions({this.inbox});
  factory _NotificationsOptions.fromJson(Map<String, dynamic> json) => _$NotificationsOptionsFromJson(json);

@override final  bool? inbox;

/// Create a copy of NotificationsOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationsOptionsCopyWith<_NotificationsOptions> get copyWith => __$NotificationsOptionsCopyWithImpl<_NotificationsOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationsOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsOptions&&(identical(other.inbox, inbox) || other.inbox == inbox));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,inbox);
}

@override
String toString() {
    return 'NotificationsOptions(inbox: $inbox)';
}


}

/// @nodoc
abstract mixin class _$NotificationsOptionsCopyWith<$Res> implements $NotificationsOptionsCopyWith<$Res> {
  factory _$NotificationsOptionsCopyWith(_NotificationsOptions value, $Res Function(_NotificationsOptions) _then) = __$NotificationsOptionsCopyWithImpl;
@override @useResult
$Res call({
 bool? inbox
});




}
/// @nodoc
class __$NotificationsOptionsCopyWithImpl<$Res>
    implements _$NotificationsOptionsCopyWith<$Res> {
  __$NotificationsOptionsCopyWithImpl(this._self, this._then);

  final _NotificationsOptions _self;
  final $Res Function(_NotificationsOptions) _then;

/// Create a copy of NotificationsOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inbox = freezed,}) {
  return _then(_NotificationsOptions(
inbox: freezed == inbox ? _self.inbox : inbox // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$EventDirectoryFeature {

 bool get enabled; EventDirectoryOptions? get options;
/// Create a copy of EventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventDirectoryFeatureCopyWith<EventDirectoryFeature> get copyWith => _$EventDirectoryFeatureCopyWithImpl<EventDirectoryFeature>(this as EventDirectoryFeature, _$identity);

  /// Serializes this EventDirectoryFeature to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventDirectoryFeature;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventDirectoryFeature&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.options, _this.options) || other.options == _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventDirectoryFeature;
  return Object.hash(runtimeType,_this.enabled,_this.options);
}

@override
String toString() {
  final _this = this as EventDirectoryFeature;
  return 'EventDirectoryFeature(enabled: ${_this.enabled}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $EventDirectoryFeatureCopyWith<$Res>  {
  factory $EventDirectoryFeatureCopyWith(EventDirectoryFeature value, $Res Function(EventDirectoryFeature) _then) = _$EventDirectoryFeatureCopyWithImpl;
@useResult
$Res call({
 bool enabled, EventDirectoryOptions? options
});


$EventDirectoryOptionsCopyWith<$Res>? get options;

}
/// @nodoc
class _$EventDirectoryFeatureCopyWithImpl<$Res>
    implements $EventDirectoryFeatureCopyWith<$Res> {
  _$EventDirectoryFeatureCopyWithImpl(this._self, this._then);

  final EventDirectoryFeature _self;
  final $Res Function(EventDirectoryFeature) _then;

/// Create a copy of EventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? options = freezed,}) {
  return _then(EventDirectoryFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as EventDirectoryOptions?,
  ));
}
/// Create a copy of EventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventDirectoryOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $EventDirectoryOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// Adds pattern-matching-related methods to [EventDirectoryFeature].
extension EventDirectoryFeaturePatterns on EventDirectoryFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventDirectoryFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventDirectoryFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventDirectoryFeature value)  $default,){
final _that = this;
switch (_that) {
case _EventDirectoryFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventDirectoryFeature value)?  $default,){
final _that = this;
switch (_that) {
case _EventDirectoryFeature() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  EventDirectoryOptions? options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventDirectoryFeature() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  EventDirectoryOptions? options)  $default,) {final _that = this;
switch (_that) {
case _EventDirectoryFeature():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  EventDirectoryOptions? options)?  $default,) {final _that = this;
switch (_that) {
case _EventDirectoryFeature() when $default != null:
return $default(_that.enabled,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventDirectoryFeature implements EventDirectoryFeature {
  const _EventDirectoryFeature({required this.enabled, this.options});
  factory _EventDirectoryFeature.fromJson(Map<String, dynamic> json) => _$EventDirectoryFeatureFromJson(json);

@override final  bool enabled;
@override final  EventDirectoryOptions? options;

/// Create a copy of EventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventDirectoryFeatureCopyWith<_EventDirectoryFeature> get copyWith => __$EventDirectoryFeatureCopyWithImpl<_EventDirectoryFeature>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventDirectoryFeatureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventDirectoryFeature&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.options, options) || other.options == options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,options);
}

@override
String toString() {
    return 'EventDirectoryFeature(enabled: $enabled, options: $options)';
}


}

/// @nodoc
abstract mixin class _$EventDirectoryFeatureCopyWith<$Res> implements $EventDirectoryFeatureCopyWith<$Res> {
  factory _$EventDirectoryFeatureCopyWith(_EventDirectoryFeature value, $Res Function(_EventDirectoryFeature) _then) = __$EventDirectoryFeatureCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, EventDirectoryOptions? options
});


@override $EventDirectoryOptionsCopyWith<$Res>? get options;

}
/// @nodoc
class __$EventDirectoryFeatureCopyWithImpl<$Res>
    implements _$EventDirectoryFeatureCopyWith<$Res> {
  __$EventDirectoryFeatureCopyWithImpl(this._self, this._then);

  final _EventDirectoryFeature _self;
  final $Res Function(_EventDirectoryFeature) _then;

/// Create a copy of EventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? options = freezed,}) {
  return _then(_EventDirectoryFeature(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as EventDirectoryOptions?,
  ));
}

/// Create a copy of EventDirectoryFeature
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventDirectoryOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $EventDirectoryOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// @nodoc
mixin _$EventDirectoryOptions {

 bool? get showPastEvents;
/// Create a copy of EventDirectoryOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventDirectoryOptionsCopyWith<EventDirectoryOptions> get copyWith => _$EventDirectoryOptionsCopyWithImpl<EventDirectoryOptions>(this as EventDirectoryOptions, _$identity);

  /// Serializes this EventDirectoryOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventDirectoryOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventDirectoryOptions&&(identical(other.showPastEvents, _this.showPastEvents) || other.showPastEvents == _this.showPastEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventDirectoryOptions;
  return Object.hash(runtimeType,_this.showPastEvents);
}

@override
String toString() {
  final _this = this as EventDirectoryOptions;
  return 'EventDirectoryOptions(showPastEvents: ${_this.showPastEvents})';
}


}

/// @nodoc
abstract mixin class $EventDirectoryOptionsCopyWith<$Res>  {
  factory $EventDirectoryOptionsCopyWith(EventDirectoryOptions value, $Res Function(EventDirectoryOptions) _then) = _$EventDirectoryOptionsCopyWithImpl;
@useResult
$Res call({
 bool? showPastEvents
});




}
/// @nodoc
class _$EventDirectoryOptionsCopyWithImpl<$Res>
    implements $EventDirectoryOptionsCopyWith<$Res> {
  _$EventDirectoryOptionsCopyWithImpl(this._self, this._then);

  final EventDirectoryOptions _self;
  final $Res Function(EventDirectoryOptions) _then;

/// Create a copy of EventDirectoryOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? showPastEvents = freezed,}) {
  return _then(EventDirectoryOptions(
showPastEvents: freezed == showPastEvents ? _self.showPastEvents : showPastEvents // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [EventDirectoryOptions].
extension EventDirectoryOptionsPatterns on EventDirectoryOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventDirectoryOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventDirectoryOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventDirectoryOptions value)  $default,){
final _that = this;
switch (_that) {
case _EventDirectoryOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventDirectoryOptions value)?  $default,){
final _that = this;
switch (_that) {
case _EventDirectoryOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? showPastEvents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventDirectoryOptions() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? showPastEvents)  $default,) {final _that = this;
switch (_that) {
case _EventDirectoryOptions():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? showPastEvents)?  $default,) {final _that = this;
switch (_that) {
case _EventDirectoryOptions() when $default != null:
return $default(_that.showPastEvents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventDirectoryOptions implements EventDirectoryOptions {
  const _EventDirectoryOptions({this.showPastEvents});
  factory _EventDirectoryOptions.fromJson(Map<String, dynamic> json) => _$EventDirectoryOptionsFromJson(json);

@override final  bool? showPastEvents;

/// Create a copy of EventDirectoryOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventDirectoryOptionsCopyWith<_EventDirectoryOptions> get copyWith => __$EventDirectoryOptionsCopyWithImpl<_EventDirectoryOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventDirectoryOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventDirectoryOptions&&(identical(other.showPastEvents, showPastEvents) || other.showPastEvents == showPastEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,showPastEvents);
}

@override
String toString() {
    return 'EventDirectoryOptions(showPastEvents: $showPastEvents)';
}


}

/// @nodoc
abstract mixin class _$EventDirectoryOptionsCopyWith<$Res> implements $EventDirectoryOptionsCopyWith<$Res> {
  factory _$EventDirectoryOptionsCopyWith(_EventDirectoryOptions value, $Res Function(_EventDirectoryOptions) _then) = __$EventDirectoryOptionsCopyWithImpl;
@override @useResult
$Res call({
 bool? showPastEvents
});




}
/// @nodoc
class __$EventDirectoryOptionsCopyWithImpl<$Res>
    implements _$EventDirectoryOptionsCopyWith<$Res> {
  __$EventDirectoryOptionsCopyWithImpl(this._self, this._then);

  final _EventDirectoryOptions _self;
  final $Res Function(_EventDirectoryOptions) _then;

/// Create a copy of EventDirectoryOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? showPastEvents = freezed,}) {
  return _then(_EventDirectoryOptions(
showPastEvents: freezed == showPastEvents ? _self.showPastEvents : showPastEvents // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
