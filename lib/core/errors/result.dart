import 'package:flutter_white_label/core/errors/app_failure.dart';

/// The outcome of a repository call (mobile_architecture.md §5): a value
/// ([Success]) or an [AppFailure] ([Failure]).
///
/// A small sealed type without a functional-programming dependency; callers
/// use a `switch`:
///
/// ```dart
/// switch (result) {
///   case Success(:final value): …
///   case Failure(:final failure): …
/// }
/// ```
///
/// Value equality: two results are equal when they are the same kind with
/// the same type argument and equal contents.
sealed class Result<T> {
  const Result();
}

/// A successful outcome holding [value].
final class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;

  @override
  bool operator ==(Object other) =>
      other is Success<T> &&
      other.runtimeType == runtimeType &&
      other.value == value;

  @override
  int get hashCode => Object.hash(runtimeType, value);

  @override
  String toString() => 'Success($value)';
}

/// A failed outcome holding [failure].
final class Failure<T> extends Result<T> {
  const Failure(this.failure);

  final AppFailure failure;

  @override
  bool operator ==(Object other) =>
      other is Failure<T> &&
      other.runtimeType == runtimeType &&
      other.failure == failure;

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() => 'Failure($failure)';
}
