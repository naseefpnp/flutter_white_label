import 'package:flutter_white_label/core/errors/app_failure.dart';
import 'package:flutter_white_label/core/errors/error_mapper.dart';
import 'package:flutter_white_label/core/errors/global_failure_handler.dart';
import 'package:flutter_white_label/core/errors/result.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';

/// Turns a data-source call into a [Result] (mobile_architecture.md §8):
/// a value becomes [Success]; a [DataSourceException] is passed to the
/// [GlobalFailureHandler], then mapped by the [ErrorMapper] to a [Failure].
///
/// Only [DataSourceException] is caught. Cancellation
/// (`RequestCancelledException`) and programming errors propagate
/// unchanged. Calls that need the session go through
/// `AuthenticatedExecutor`, which uses this guard for every other error.
final class RepositoryGuard {
  const RepositoryGuard({
    required this._handler,
    this._mapper = const ErrorMapper(),
  });

  final GlobalFailureHandler _handler;
  final ErrorMapper _mapper;

  Future<Result<T>> run<T>(Future<T> Function() call) async {
    try {
      return Success(await call());
    } on DataSourceException catch (error) {
      return Failure(failureOf(error));
    }
  }

  /// The failure for [error], after global handling.
  AppFailure failureOf(DataSourceException error) {
    _handler.observe(error);
    return _mapper.map(error);
  }
}
