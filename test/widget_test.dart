// Smoke tests of both variants with the real bundled asset
// (assets/generated/runtime_config.json: the committed demo file). Replaces
// the Flutter counter template test.
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/app_widget.dart';
import 'package:flutter_white_label/app/bootstrap/bootstrap.dart';
import 'package:flutter_white_label/app/bootstrap/config_error_app.dart';
import 'package:flutter_white_label/main_mock.dart';

void main() {
  testWidgets('production variant stops at the error screen with the demo '
      'file', (tester) async {
    final app = await tester.runAsync(
      () => buildProductionApp(logSink: (_) {}),
    );
    await tester.pumpWidget(app!);
    expect(find.text(ConfigErrorApp.title), findsOneWidget);
    expect(find.byType(WhiteLabelApp), findsNothing);
  });

  testWidgets('mock variant starts with the demo file', (tester) async {
    final app = await tester.runAsync(buildMockApp);
    await tester.pumpWidget(app!);
    expect(find.byType(WhiteLabelApp), findsOneWidget);
    expect(find.text('Dev Sandbox'), findsOneWidget);
    expect(find.byType(DemoIndicator), findsOneWidget);
  });
}
