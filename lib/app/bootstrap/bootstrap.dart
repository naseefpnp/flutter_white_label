import 'dart:developer' as developer;

import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/app/app_widget.dart';
import 'package:flutter_white_label/app/bootstrap/config_error_app.dart';
import 'package:flutter_white_label/app/bootstrap/startup_config_gate.dart';
import 'package:flutter_white_label/app/di/service_locator.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

// Startup (mobile_architecture.md §9), Phase 1 step 4 scope:
//
//   load + validate runtime_config.json   (loadRuntimeConfig)
//   → variant agreement                    (checkVariantAgreement)
//   → foundation service locator           (registerFoundationServices)
//   → app widget
//
// Each step is a separate function. The two variants have explicit paths:
// the production path is [buildProductionApp] / [runProductionApp] here;
// the mock path lives in lib/main_mock.dart (mock side), which reuses
// [startUp] and adds its own registrations afterwards. Nothing here accepts
// a mock registration, so production startup cannot be handed one.
// Networking (step 5), mock services (step 6), fonts and theme (Phase 2),
// token restore and the bootstrap call are added by later steps.

/// The outcome of [startUp].
sealed class StartupOutcome {
  const StartupOutcome();
}

/// Configuration valid for the compiled variant; foundation services are
/// registered in [locator].
final class StartupReady extends StartupOutcome {
  const StartupReady(this.locator);

  final GetIt locator;
}

/// Startup cannot continue. No service locator exists.
final class StartupFailed extends StartupOutcome {
  const StartupFailed(this.failure);

  final ConfigFailure failure;
}

/// Loads, validates and checks the runtime configuration for [compiled]
/// (`runStartupConfigGate`), then builds the foundation service locator
/// ([buildFoundation]). The locator is only created after both checks
/// pass; on failure nothing is created or registered.
///
/// [bundle] and [createLocator] are test seams.
Future<StartupOutcome> startUp({
  required BuildVariant compiled,
  AssetBundle? bundle,
  GetIt Function() createLocator = createServiceLocator,
}) => runStartupConfigGate<StartupOutcome>(
  compiled: compiled,
  bundle: bundle,
  onReady: (config) => buildFoundation(config, createLocator: createLocator),
  onFailure: StartupFailed.new,
);

/// A new service locator with the foundation services of [config].
///
/// `registerFoundationServices` rejects only configurations that skipped
/// validation; should it throw anyway, the locator is discarded and the
/// error becomes a controlled [StartupFailed].
StartupOutcome buildFoundation(
  RuntimeConfig config, {
  GetIt Function() createLocator = createServiceLocator,
}) {
  final locator = createLocator();
  try {
    registerFoundationServices(locator, config);
  } on StateError catch (error) {
    return StartupFailed(
      ConfigFailure(
        kind: ConfigFailureKind.unexpected,
        summary: 'Foundation services could not be registered: $error',
      ),
    );
  }
  return StartupReady(locator);
}

/// The configuration error app for [failure], with details only where
/// allowed for [compiled] (`configErrorDetailsVisible`).
Widget buildConfigErrorApp(ConfigFailure failure, BuildVariant compiled) =>
    ConfigErrorApp(
      failure: failure,
      showDetails: configErrorDetailsVisible(compiled: compiled),
    );

/// Signature of a diagnostic log sink (`dart:developer` `log` by default).
typedef StartupLogSink = void Function(String message);

/// The default [StartupLogSink]: `dart:developer` `log`, which reaches the
/// debugger and device logs but not the UI.
void developerStartupLog(String message) =>
    developer.log(message, name: 'white_label.startup', level: 1000);

/// Logs [failure]'s diagnostics where details are allowed (mock variant,
/// non-release builds; configuration spec §6, D9). Production release
/// builds log nothing. Diagnostics contain validation messages only; the
/// runtime configuration holds no secrets (configuration spec §1.1).
void logStartupFailure(
  ConfigFailure failure,
  BuildVariant compiled, {
  StartupLogSink sink = developerStartupLog,
}) {
  if (!configErrorDetailsVisible(compiled: compiled)) {
    return;
  }
  sink('Startup stopped (${compiled.name} variant): configuration error.');
  failure.diagnostics.forEach(sink);
}

// ---------------------------------------------------------------------------
// Production variant (lib/main.dart)
// ---------------------------------------------------------------------------

/// The root widget of the production variant: [WhiteLabelApp] after a
/// successful [startUp], otherwise the configuration error app. Never
/// shows the demo indicator and never registers mock services.
Future<Widget> buildProductionApp({
  AssetBundle? bundle,
  GetIt Function() createLocator = createServiceLocator,
  StartupLogSink logSink = developerStartupLog,
}) async {
  const compiled = BuildVariant.production;
  switch (await startUp(
    compiled: compiled,
    bundle: bundle,
    createLocator: createLocator,
  )) {
    case StartupFailed(:final failure):
      logStartupFailure(failure, compiled, sink: logSink);
      return buildConfigErrorApp(failure, compiled);
    case StartupReady(:final locator):
      return WhiteLabelApp(locator: locator);
  }
}

/// Starts the production variant.
Future<void> runProductionApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(await buildProductionApp());
}
