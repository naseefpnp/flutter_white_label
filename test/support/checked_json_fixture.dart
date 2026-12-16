import 'package:json_annotation/json_annotation.dart';

part 'checked_json_fixture.g.dart';

/// A test-only model generated with the root `build.yaml` options, to
/// verify checked mode (`CheckedFromJsonException`) and the response
/// parser against real generated code. Not an API contract model.
@JsonSerializable(createToJson: false)
final class CheckedJsonFixture {
  const CheckedJsonFixture({required this.id, required this.title, this.note});

  factory CheckedJsonFixture.fromJson(Map<String, Object?> json) =>
      _$CheckedJsonFixtureFromJson(json);

  final String id;
  final String title;
  final String? note;

  @override
  bool operator ==(Object other) =>
      other is CheckedJsonFixture &&
      other.id == id &&
      other.title == title &&
      other.note == note;

  @override
  int get hashCode => Object.hash(CheckedJsonFixture, id, title, note);

  @override
  String toString() => 'CheckedJsonFixture($id)';
}
