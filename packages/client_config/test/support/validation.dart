import 'package:client_config/client_config.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

/// (path, code) of every error in [result].
List<(String, String)> errorsOf(ConfigParseResult<Object?> result) => [
  for (final issue in result.errors) (issue.path, issue.code),
];

/// (path, code) of every warning in [result].
List<(String, String)> warningsOf(ConfigParseResult<Object?> result) => [
  for (final issue in result.warnings) (issue.path, issue.code),
];

/// The validated configuration of [json], failing the test if invalid.
ValidatedClientConfig validatedJson(Map<String, Object?> json) =>
    switch (parseClientConfigJson(json)) {
      ConfigParseSuccess(:final value) => value,
      ConfigParseFailure(:final issues) => fail('$issues'),
    };

/// The validated configuration of fixture [name].
ValidatedClientConfig validatedFixture(String name) =>
    validatedJson(fixture(name));

/// The value of a successful [result], failing the test otherwise.
T successValue<T>(ConfigParseResult<T> result) => switch (result) {
  ConfigParseSuccess(:final value) => value,
  ConfigParseFailure(:final issues) => fail('$issues'),
};
