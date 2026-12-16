import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/router/blocking_gate.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';

/// A [BlockingGate] for router tests, on [cubit] or a new cubit. Disposed
/// (and a cubit it created closed) after the test; register the router's
/// own tear-down afterwards so the router is disposed first.
BlockingGate testBlockingGate([BlockingCubit? cubit]) {
  final owned = cubit == null;
  final source = cubit ?? BlockingCubit();
  final gate = BlockingGate(source);
  addTearDown(() async {
    gate.dispose();
    if (owned) await source.close();
  });
  return gate;
}
