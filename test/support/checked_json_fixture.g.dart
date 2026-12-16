// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checked_json_fixture.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckedJsonFixture _$CheckedJsonFixtureFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CheckedJsonFixture', json, ($checkedConvert) {
      final val = CheckedJsonFixture(
        id: $checkedConvert('id', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        note: $checkedConvert('note', (v) => v as String?),
      );
      return val;
    });
