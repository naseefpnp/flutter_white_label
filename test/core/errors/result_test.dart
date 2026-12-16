import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/errors/app_failure.dart';
import 'package:flutter_white_label/core/errors/result.dart';

/// An exhaustive switch with no default over a [Result].
String describe<T>(Result<T> result) => switch (result) {
  Success(:final value) => 'value $value',
  Failure(:final failure) => 'failure ${failure.code}',
};

void main() {
  test('Success holds its value', () {
    const result = Success<int>(42);
    expect(result.value, 42);
    expect(describe(result), 'value 42');
    expect(result.toString(), 'Success(42)');
  });

  test('Failure holds its failure', () {
    const failure = NotFoundFailure(code: 'not_found', status: 404);
    const Result<String> result = Failure(failure);
    expect(result, isA<Failure<String>>());
    expect((result as Failure<String>).failure, failure);
    expect(describe(result), 'failure not_found');
    expect(
      result.toString(),
      'Failure(NotFoundFailure(code: not_found, status: 404))',
    );
  });

  test('representative value types', () {
    final results = <Result<Object?>>[
      const Success<String>('text'),
      const Success<List<int>>([1, 2]),
      const Success<Map<String, int>>({'a': 1}),
      const Success<void>(null),
      const Success<int?>(null),
    ];
    for (final result in results) {
      expect(result, isA<Success<Object?>>());
    }
    expect(describe(const Success<List<int>>([1, 2])), 'value [1, 2]');
  });

  test('value equality', () {
    // Non-const instances, so equality is not identity.
    expect(Success<int>(1), Success<int>(1));
    expect(Success<int>(1).hashCode, Success<int>(1).hashCode);
    expect(
      Failure<int>(NotFoundFailure(code: 'not_found')),
      Failure<int>(NotFoundFailure(code: 'not_found')),
    );
    expect(
      Failure<int>(NotFoundFailure(code: 'not_found')).hashCode,
      Failure<int>(NotFoundFailure(code: 'not_found')).hashCode,
    );
  });

  test('different contents, kinds or type arguments are not equal', () {
    expect(const Success<int>(1), isNot(const Success<int>(2)));
    expect(
      const Failure<int>(NotFoundFailure()),
      isNot(const Failure<int>(ForbiddenFailure())),
    );
    // Equality is symmetric across type arguments.
    expect(const Success<int>(1), isNot(const Success<num>(1)));
    expect(const Success<num>(1), isNot(const Success<int>(1)));
    expect(
      const Failure<int>(ServerFailure()),
      isNot(const Failure<String>(ServerFailure())),
    );
    // A failure is never a success.
    expect(
      const Success<AppFailure>(ServerFailure()),
      isNot(const Failure<AppFailure>(ServerFailure())),
    );
  });

  test('Success<void> is usable for operations without a value', () {
    const Result<void> result = Success(null);
    expect(result, const Success<void>(null));
    expect(result, isNot(const Failure<void>(ServerFailure())));
  });
}
