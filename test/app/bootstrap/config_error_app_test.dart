import 'package:client_config/client_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/bootstrap/config_error_app.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';
import 'package:flutter_white_label/core/config/runtime_config_loader.dart';
import 'package:get_it/get_it.dart';

import '../../support/runtime_config_sources.dart';

/// A real failure with client_config issues (duplicate key).
ConfigFailure _invalidFailure() {
  final text = demoRuntimeConfigText().replaceFirst(
    '"environment": "demo",',
    '"environment": "demo", "environment": "demo",',
  );
  return switch (parseLoadedRuntimeConfig(text)) {
    RuntimeConfigLoadFailed(:final failure) => failure,
    RuntimeConfigLoaded() => fail('expected a failure'),
  };
}

void main() {
  group('detail visibility (D9)', () {
    test('mock variant: details in every build mode', () {
      expect(
        configErrorDetailsVisible(
          compiled: BuildVariant.mock,
          releaseMode: true,
        ),
        isTrue,
      );
      // Tests run as a debug build: the default is kReleaseMode == false.
      expect(kReleaseMode, isFalse);
      expect(configErrorDetailsVisible(compiled: BuildVariant.mock), isTrue);
    });

    test('production variant: details only outside release builds', () {
      expect(
        configErrorDetailsVisible(
          compiled: BuildVariant.production,
          releaseMode: true,
        ),
        isFalse,
      );
      expect(
        configErrorDetailsVisible(compiled: BuildVariant.production),
        isTrue,
      );
    });
  });

  testWidgets('renders without any service locator registration', (
    tester,
  ) async {
    await GetIt.I.reset();
    await tester.pumpWidget(
      ConfigErrorApp(failure: _invalidFailure(), showDetails: false),
    );
    expect(find.text(ConfigErrorApp.title), findsOneWidget);
    expect(find.text(ConfigErrorApp.explanation), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('production release: neutral text only', (tester) async {
    final failure = _invalidFailure();
    await tester.pumpWidget(
      ConfigErrorApp(
        failure: failure,
        showDetails: configErrorDetailsVisible(
          compiled: BuildVariant.production,
          releaseMode: true,
        ),
      ),
    );
    expect(find.text(ConfigErrorApp.title), findsOneWidget);
    expect(find.textContaining(failure.summary), findsNothing);
    expect(find.textContaining('duplicate-key'), findsNothing);
    expect(find.textContaining('Configuration details'), findsNothing);
    expect(find.textContaining('runtime_config'), findsNothing);
  });

  testWidgets('debug or mock builds show every diagnostic line', (
    tester,
  ) async {
    final failure = _invalidFailure();
    await tester.pumpWidget(
      ConfigErrorApp(failure: failure, showDetails: true),
    );
    expect(find.text(ConfigErrorApp.title), findsOneWidget);
    expect(
      find.textContaining('Configuration details (invalidConfiguration)'),
      findsOneWidget,
    );
    for (final line in failure.diagnostics) {
      await tester.scrollUntilVisible(
        find.text(line),
        100,
        // The page's list; each SelectableText has its own Scrollable.
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(line), findsOneWidget);
    }
    expect(find.textContaining('duplicate-key'), findsWidgets);
  });

  testWidgets('variant mismatch details', (tester) async {
    final failure = ConfigFailure(
      kind: ConfigFailureKind.variantMismatch,
      summary: 'compiled production, configuration mock',
    );
    await tester.pumpWidget(
      ConfigErrorApp(failure: failure, showDetails: true),
    );
    expect(find.text(failure.summary), findsOneWidget);
  });

  testWidgets('meets basic accessibility guidelines', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      ConfigErrorApp(failure: _invalidFailure(), showDetails: true),
    );
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    expect(find.bySemanticsLabel('Error'), findsOneWidget);
    handle.dispose();
  });
}
