import 'dart:async';

import 'package:client_config/client_config.dart';
import 'package:flutter/services.dart';
import 'package:flutter_white_label/app/bootstrap/startup_assertion.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';
import 'package:flutter_white_label/core/config/runtime_config_loader.dart';

/// The configuration gate of startup: the only path from the bundled file
/// to the rest of startup.
///
/// Loads and validates the runtime configuration ([loadRuntimeConfig]),
/// then checks it against the [compiled] variant ([checkVariantAgreement]).
/// Exactly one continuation runs:
/// - [onReady] with the validated configuration, only if both steps pass.
///   Later startup work (DI registration, router, data access) belongs in
///   it, so it cannot run for an invalid or mismatched configuration.
/// - [onFailure] otherwise, with the failure to show in the configuration
///   error app. No configuration is passed on.
Future<T> runStartupConfigGate<T>({
  required BuildVariant compiled,
  required FutureOr<T> Function(RuntimeConfig config) onReady,
  required FutureOr<T> Function(ConfigFailure failure) onFailure,
  AssetBundle? bundle,
}) async {
  switch (await loadRuntimeConfig(bundle: bundle)) {
    case RuntimeConfigLoadFailed(:final failure):
      return onFailure(failure);
    case final RuntimeConfigLoaded loaded:
      switch (checkVariantAgreement(loaded, compiled)) {
        case StartupAssertionFailed(:final failure):
          return onFailure(failure);
        case StartupAssertionPassed():
          return onReady(loaded.config);
      }
  }
}
