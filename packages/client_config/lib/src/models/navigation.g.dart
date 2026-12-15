// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'navigation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NavigationConfig _$NavigationConfigFromJson(Map<String, dynamic> json) =>
    _NavigationConfig(
      style: $enumDecode(_$NavigationStyleEnumMap, json['style']),
      items: (json['items'] as List<dynamic>)
          .map((e) => NavigationItemConfig.fromJson(e as Map<String, dynamic>))
          .toList(),
      eventShell: json['eventShell'] == null
          ? null
          : NavigationShell.fromJson(
              json['eventShell'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$NavigationConfigToJson(_NavigationConfig instance) =>
    <String, dynamic>{
      'style': _$NavigationStyleEnumMap[instance.style]!,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'eventShell': ?instance.eventShell?.toJson(),
    };

const _$NavigationStyleEnumMap = {
  NavigationStyle.bottomTabs: 'bottomTabs',
  NavigationStyle.drawer: 'drawer',
};

_NavigationShell _$NavigationShellFromJson(Map<String, dynamic> json) =>
    _NavigationShell(
      style: $enumDecode(_$NavigationStyleEnumMap, json['style']),
      items: (json['items'] as List<dynamic>)
          .map((e) => NavigationItemConfig.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NavigationShellToJson(_NavigationShell instance) =>
    <String, dynamic>{
      'style': _$NavigationStyleEnumMap[instance.style]!,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_NavigationItemConfig _$NavigationItemConfigFromJson(
  Map<String, dynamic> json,
) => _NavigationItemConfig(
  destination: json['destination'] as String,
  label: Map<String, String>.from(json['label'] as Map),
  icon: json['icon'] as String,
);

Map<String, dynamic> _$NavigationItemConfigToJson(
  _NavigationItemConfig instance,
) => <String, dynamic>{
  'destination': instance.destination,
  'label': instance.label,
  'icon': instance.icon,
};
