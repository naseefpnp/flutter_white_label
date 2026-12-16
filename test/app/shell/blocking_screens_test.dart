import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/shell/blocking_screens.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _pump(WidgetTester tester, BlockingState state) =>
    tester.pumpWidget(MaterialApp(home: BlockingScreen(state: state)));

void _expectNoActions() {
  expect(find.byType(ButtonStyleButton), findsNothing);
  expect(find.byType(IconButton), findsNothing);
  expect(find.byType(InkWell), findsNothing);
  expect(find.byType(BackButton), findsNothing);
}

void main() {
  group('app disabled', () {
    testWidgets('shows the supplied message', (tester) async {
      await _pump(tester, const AppDisabled(message: 'Closed for the season.'));
      expect(find.byType(AppDisabledScreen), findsOneWidget);
      expect(find.text(AppDisabledScreen.title), findsOneWidget);
      expect(find.text('Closed for the season.'), findsOneWidget);
      expect(find.text(AppDisabledScreen.defaultMessage), findsNothing);
      _expectNoActions();
    });

    testWidgets('shows default text without a message', (tester) async {
      for (final message in [null, '', '   ']) {
        await _pump(tester, AppDisabled(message: message));
        expect(find.text(AppDisabledScreen.defaultMessage), findsOneWidget);
      }
    });

    testWidgets('renders markup as plain text', (tester) async {
      const markup = '<b>Closed</b> <a href="https://x.example">here</a>';
      await _pump(tester, const AppDisabled(message: markup));
      expect(find.text(markup), findsOneWidget);
    });
  });

  group('update required', () {
    testWidgets('shows a valid store URL as selectable text', (tester) async {
      const url = 'https://apps.apple.com/app/id0000000000';
      await _pump(tester, const UpdateRequired(storeUrl: url));
      expect(find.byType(UpdateRequiredScreen), findsOneWidget);
      expect(find.text(UpdateRequiredScreen.title), findsOneWidget);
      expect(find.text(UpdateRequiredScreen.instructions), findsOneWidget);
      final link = tester.widget<SelectableText>(find.byType(SelectableText));
      expect(link.data, url);
      _expectNoActions();
    });

    testWidgets('shows no link for a missing or invalid URL', (tester) async {
      for (final url in [
        null,
        '',
        'http://apps.apple.com/app/id0',
        'not a url',
        'https://',
        'market://details?id=x',
      ]) {
        await _pump(tester, UpdateRequired(storeUrl: url));
        expect(find.text(UpdateRequiredScreen.instructions), findsOneWidget);
        expect(find.byType(SelectableText), findsNothing, reason: '$url');
        if (url != null && url.isNotEmpty) {
          expect(find.textContaining(url), findsNothing, reason: url);
        }
        _expectNoActions();
      }
    });
  });

  group('maintenance', () {
    testWidgets('shows the supplied message', (tester) async {
      await _pump(tester, const Maintenance(message: 'Back at 10:00 UTC.'));
      expect(find.byType(MaintenanceScreen), findsOneWidget);
      expect(find.text(MaintenanceScreen.title), findsOneWidget);
      expect(find.text('Back at 10:00 UTC.'), findsOneWidget);
      _expectNoActions();
    });

    testWidgets('shows default text without a message', (tester) async {
      await _pump(tester, const Maintenance());
      expect(find.text(MaintenanceScreen.defaultMessage), findsOneWidget);
      expect(find.textContaining('Retry'), findsNothing);
    });
  });
}
