import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';
import 'package:flutter_white_label/core/errors/app_failure.dart';
import 'package:flutter_white_label/core/errors/global_failure_handler.dart';
import 'package:flutter_white_label/core/errors/repository_guard.dart';
import 'package:flutter_white_label/core/errors/result.dart';
import 'package:flutter_white_label/core/network/api_client.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';

void main() {
  late BlockingCubit blocking;
  late RepositoryGuard guard;

  setUp(() {
    blocking = BlockingCubit();
    guard = RepositoryGuard(handler: GlobalFailureHandler(blocking));
  });

  tearDown(() => blocking.close());

  Future<AppFailure> failureFor(DataSourceException error) async {
    final result = await guard.run<void>(() async => throw error);
    return (result as Failure<void>).failure;
  }

  group('GlobalFailureHandler', () {
    test('426 app_version_unsupported → UpdateRequiredFailure and the '
        'update screen', () async {
      final failure = await failureFor(
        ApiException(status: 426, code: 'app_version_unsupported'),
      );
      expect(failure, isA<UpdateRequiredFailure>());
      expect(blocking.state, const UpdateRequired());
    });

    test('403 client_app_disabled → AppDisabledFailure and the disabled '
        'screen', () async {
      final failure = await failureFor(
        ApiException(status: 403, code: 'client_app_disabled'),
      );
      expect(failure, isA<AppDisabledFailure>());
      expect(blocking.state, const AppDisabled());
    });

    for (final (name, error, type) in [
      (
        'maintenance',
        ApiException(status: 503, code: 'maintenance'),
        isA<ServiceUnavailableFailure>(),
      ),
      (
        'a plain 503',
        ApiException(status: 503),
        isA<ServiceUnavailableFailure>(),
      ),
      (
        'client_app_unknown',
        ApiException(status: 400, code: 'client_app_unknown'),
        isA<AppConfigurationFailure>(),
      ),
      ('a 500', ApiException(status: 500), isA<ServerFailure>()),
      (
        '426 without the code',
        ApiException(status: 426),
        isA<UnexpectedFailure>(),
      ),
      (
        'forbidden',
        ApiException(status: 403, code: 'forbidden'),
        isA<ForbiddenFailure>(),
      ),
      (
        'unauthenticated',
        ApiException(status: 401, code: 'unauthenticated'),
        isA<SessionExpiredFailure>(),
      ),
      (
        'a network failure',
        const NetworkException(NetworkErrorKind.connection),
        isA<NetworkFailure>(),
      ),
      (
        'an unexpected response',
        const UnexpectedResponseException('bad'),
        isA<UnexpectedResponseFailure>(),
      ),
    ]) {
      test('$name does not block the app', () async {
        final states = <BlockingState>[];
        final sub = blocking.stream.listen(states.add);
        expect(await failureFor(error), type);
        await pumpEventQueue();
        expect(blocking.state, const NoBlocking());
        expect(states, isEmpty);
        await sub.cancel();
      });
    }
  });

  group('RepositoryGuard', () {
    test('a value becomes Success', () async {
      expect(await guard.run(() async => 7), const Success(7));
    });

    test('keeps the request ID and code of the mapped failure', () async {
      final failure = await failureFor(
        ApiException(status: 404, code: 'not_found', requestId: 'r-1'),
      );
      expect(failure, isA<NotFoundFailure>());
      expect(failure.requestId, 'r-1');
    });

    test('cancellation is not a failure', () async {
      await expectLater(
        guard.run<void>(() async => throw const RequestCancelledException()),
        throwsA(isA<RequestCancelledException>()),
      );
    });

    test('programming errors propagate', () async {
      await expectLater(
        guard.run<void>(() async => throw ArgumentError('bug')),
        throwsArgumentError,
      );
    });
  });
}
