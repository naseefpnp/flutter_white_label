import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/scope/event_scope.dart';
import 'package:flutter_white_label/core/scope/event_scope_provider.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('EventScope', () {
    test('keeps any non-empty ID as given, without format checks', () {
      for (final id in [
        '01JF3QA1B2C3D4E5F6G7H8J9KM',
        'evt-42',
        'lowercase',
        '7',
        'not a ULID or UUID',
      ]) {
        expect(EventScope(id).eventId, id);
      }
    });

    test('rejects an empty ID', () {
      expect(() => EventScope(''), throwsArgumentError);
    });

    test('has value equality', () {
      expect(EventScope('a'), EventScope('a'));
      expect(EventScope('a').hashCode, EventScope('a').hashCode);
      expect(EventScope('a'), isNot(EventScope('b')));
      expect(EventScope('a').toString(), 'EventScope(a)');
    });
  });

  group('EventScopeProvider', () {
    Future<BuildContext> pumpProbe(
      WidgetTester tester,
      Widget Function(Widget) wrap,
    ) async {
      late BuildContext captured;
      await tester.pumpWidget(
        wrap(
          Builder(
            builder: (context) {
              captured = context;
              return const SizedBox();
            },
          ),
        ),
      );
      return captured;
    }

    testWidgets('provides the scope below it', (tester) async {
      final context = await pumpProbe(
        tester,
        (child) => EventScopeProvider(scope: EventScope('evt-1'), child: child),
      );
      expect(EventScopeProvider.maybeOf(context), EventScope('evt-1'));
      expect(EventScopeProvider.of(context), EventScope('evt-1'));
    });

    testWidgets('has no scope outside an event', (tester) async {
      final context = await pumpProbe(tester, (child) => child);
      expect(EventScopeProvider.maybeOf(context), isNull);
      expect(() => EventScopeProvider.of(context), throwsStateError);
    });

    testWidgets('dependents rebuild when the event changes', (tester) async {
      final seen = <String>[];
      Widget app(String id) => EventScopeProvider(
        scope: EventScope(id),
        child: Builder(
          builder: (context) {
            seen.add(EventScopeProvider.of(context).eventId);
            return const SizedBox();
          },
        ),
      );
      await tester.pumpWidget(app('a'));
      await tester.pumpWidget(app('b'));
      expect(seen, ['a', 'b']);
    });
  });
}
