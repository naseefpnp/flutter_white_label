import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/router/blocking_gate.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';

const _blockingStates = <BlockingState>[
  AppDisabled(message: 'off'),
  UpdateRequired(storeUrl: 'https://example.com/app'),
  Maintenance(),
];

const _locations = [
  '/',
  '/events',
  '/me/notifications',
  '/events/evt-1',
  '/events/evt-1/sessions',
  '/select-event/sessions',
  '/me/cme',
  '/does/not/exist',
  '/membership?tab=2',
];

Uri _uri(String location) => Uri.parse(location);

/// A cubit and a gate on it, closed and disposed after the test.
(BlockingCubit, BlockingGate) _setUp() {
  final cubit = BlockingCubit();
  final gate = BlockingGate(cubit);
  addTearDown(() async {
    gate.dispose();
    await cubit.close();
  });
  return (cubit, gate);
}

/// Lets the cubit's stream deliver to the gate.
Future<void> _settle() => Future<void>.delayed(Duration.zero);

void main() {
  test('starts with the cubit state', () {
    final (_, gate) = _setUp();
    expect(gate.state, const NoBlocking());
    expect(gate.rememberedDestination, isNull);
  });

  test('unblocked: normal locations pass, /blocked goes home', () {
    final (_, gate) = _setUp();
    for (final location in _locations) {
      expect(gate.redirect(_uri(location)), isNull, reason: location);
    }
    expect(gate.redirect(_uri('/blocked')), '/');
  });

  for (final state in _blockingStates) {
    test('$state: every location goes to /blocked, /blocked stays', () async {
      final (cubit, gate) = _setUp();
      cubit.block(state);
      await _settle();
      expect(gate.state, state);

      for (final location in _locations) {
        expect(gate.redirect(_uri(location)), '/blocked', reason: location);
        // The redirect target itself is never redirected again.
        expect(gate.redirect(_uri('/blocked')), isNull);
      }
    });
  }

  test('remembers the latest destination, never /blocked', () async {
    final (cubit, gate) = _setUp();
    cubit.block(const Maintenance());
    await _settle();

    gate.redirect(_uri('/events/evt-1/sessions'));
    expect(gate.rememberedDestination, '/events/evt-1/sessions');
    gate.redirect(_uri('/membership?tab=2'));
    expect(gate.rememberedDestination, '/membership?tab=2');
    gate.redirect(_uri('/blocked'));
    gate.redirect(_uri('/blocked?x=1'));
    expect(gate.rememberedDestination, '/membership?tab=2');
  });

  test('releasing restores the destination once, then clears it', () async {
    final (cubit, gate) = _setUp();
    cubit.block(const AppDisabled());
    await _settle();
    gate.redirect(_uri('/me/notifications'));

    cubit.clear();
    await _settle();
    expect(gate.redirect(_uri('/blocked')), '/me/notifications');
    expect(gate.rememberedDestination, isNull);
    // The restored location continues to the other guards.
    expect(gate.redirect(_uri('/me/notifications')), isNull);
    // A later visit to /blocked goes home.
    expect(gate.redirect(_uri('/blocked')), '/');
  });

  test('releasing without a destination goes home', () async {
    final (cubit, gate) = _setUp();
    cubit.block(const Maintenance());
    await _settle();
    cubit.clear();
    await _settle();
    expect(gate.redirect(_uri('/blocked')), '/');
  });

  test('switching between blocking states keeps the destination', () async {
    final (cubit, gate) = _setUp();
    cubit.block(const Maintenance());
    await _settle();
    gate.redirect(_uri('/events'));
    cubit.block(const UpdateRequired());
    await _settle();
    expect(gate.redirect(_uri('/blocked')), isNull);
    expect(gate.rememberedDestination, '/events');
  });

  test('notifies once per actual state change', () async {
    final (cubit, gate) = _setUp();
    var notifications = 0;
    gate.addListener(() => notifications++);

    cubit.block(const Maintenance(message: 'a'));
    await _settle();
    expect(notifications, 1);

    cubit.block(const Maintenance(message: 'a'));
    await _settle();
    expect(notifications, 1);

    cubit.block(const Maintenance(message: 'b'));
    await _settle();
    expect(notifications, 2);

    cubit.clear();
    await _settle();
    cubit.clear();
    await _settle();
    expect(notifications, 3);
  });

  test('a cubit already blocking is followed from the start', () async {
    final cubit = BlockingCubit()..block(const AppDisabled());
    addTearDown(cubit.close);
    final gate = BlockingGate(cubit);
    addTearDown(gate.dispose);
    expect(gate.state, const AppDisabled());
    expect(gate.redirect(_uri('/')), '/blocked');
  });

  test('dispose cancels the subscription', () async {
    final cubit = BlockingCubit();
    addTearDown(cubit.close);
    final gate = BlockingGate(cubit)..dispose();

    // A disposed ChangeNotifier throws if notified; no notification
    // reaches it after the subscription is cancelled.
    cubit.block(const Maintenance());
    await _settle();
    expect(gate.state, const NoBlocking());
    expect(cubit.isClosed, isFalse);
  });

  test('the gate never closes the cubit', () async {
    final cubit = BlockingCubit();
    addTearDown(cubit.close);
    BlockingGate(cubit).dispose();
    expect(cubit.isClosed, isFalse);
  });
}
