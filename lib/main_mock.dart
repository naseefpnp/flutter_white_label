// Mock-variant entrypoint (ADR-041; mobile_architecture.md §7.1).
//
// Mock side: only this file, lib/mock/** and *_mock_datasource.dart files
// may reference mock code. It reuses the shared startup steps and adds the
// mock-only parts itself: mock registrations and the persistent "DEMO"
// indicator (ADR-039). The production entrypoint never depends on this
// file.
import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/app/app_widget.dart';
import 'package:flutter_white_label/app/bootstrap/bootstrap.dart';
import 'package:flutter_white_label/app/bootstrap/platform_services.dart';
import 'package:flutter_white_label/app/di/data_source_policy.dart';
import 'package:flutter_white_label/app/di/service_locator.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(await buildMockApp());
}

/// The root widget of the mock variant: [WhiteLabelApp] with the demo
/// indicator after a successful startup and mock registrations, otherwise
/// the configuration error app (with details: mock builds are never
/// production releases).
Future<Widget> buildMockApp({
  AssetBundle? bundle,
  GetIt Function() createLocator = createServiceLocator,
  PlatformServices platform = const PlatformServices(),
  StartupLogSink logSink = developerStartupLog,
}) async {
  const compiled = BuildVariant.mock;
  switch (await startUp(
    compiled: compiled,
    bundle: bundle,
    createLocator: createLocator,
    platform: platform,
    logSink: logSink,
  )) {
    case StartupFailed(:final failure):
      logStartupFailure(failure, compiled, sink: logSink);
      return buildConfigErrorApp(failure, compiled);
    case StartupReady(:final locator):
      registerMockServices(locator, locator<DataSourcePolicy>());
      return WhiteLabelApp(locator: locator, showDemoIndicator: true);
  }
}

/// The mock-only registration seam (mobile_architecture.md §7.3): replaces
/// remote registrations with mock ones for the modules [policy] marks as
/// `mock`. Runs after the foundation services and, from later steps, after
/// the feature registrations it overrides.
///
/// Empty in Phase 1 step 4: the mock engine, `MockBackend` and mock
/// registrations (lib/mock/registrations/) are Phase 1 step 6.
void registerMockServices(GetIt locator, DataSourcePolicy policy) {}
