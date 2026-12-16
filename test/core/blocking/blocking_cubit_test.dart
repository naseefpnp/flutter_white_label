import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';

void main() {
  test('starts at NoBlocking and activates nothing by itself', () async {
    final cubit = BlockingCubit();
    addTearDown(cubit.close);
    expect(cubit.state, const NoBlocking());

    final emitted = <BlockingState>[];
    final subscription = cubit.stream.listen(emitted.add);
    addTearDown(subscription.cancel);
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(emitted, isEmpty);
    expect(cubit.state, const NoBlocking());
  });

  blocTest<BlockingCubit, BlockingState>(
    'block emits each blocking state',
    build: BlockingCubit.new,
    act: (cubit) => cubit
      ..block(const AppDisabled(message: 'off'))
      ..block(const UpdateRequired(storeUrl: 'https://example.com'))
      ..block(const Maintenance()),
    expect: () => const [
      AppDisabled(message: 'off'),
      UpdateRequired(storeUrl: 'https://example.com'),
      Maintenance(),
    ],
  );

  blocTest<BlockingCubit, BlockingState>(
    'clear returns to NoBlocking',
    build: BlockingCubit.new,
    act: (cubit) => cubit
      ..block(const Maintenance())
      ..clear(),
    expect: () => const [Maintenance(), NoBlocking()],
  );

  blocTest<BlockingCubit, BlockingState>(
    'equivalent states emit nothing',
    build: BlockingCubit.new,
    act: (cubit) => cubit
      ..clear()
      ..block(const NoBlocking())
      // Non-const, so the emission check relies on value equality.
      ..block(AppDisabled(message: 'x'))
      ..block(AppDisabled(message: 'x'))
      ..clear()
      ..clear(),
    expect: () => const [AppDisabled(message: 'x'), NoBlocking()],
  );
}
