import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';

/// Acts on the app for the few API errors that concern the whole app
/// (api_contract.md §7.1), before the error is mapped to a failure:
///
/// * `app_version_unsupported` (426) → [UpdateRequired] (the store link
///   comes from bootstrap in Step 6);
/// * `client_app_disabled` (403) → [AppDisabled].
///
/// Like `ErrorMapper`, the code decides, whatever the status. Nothing else
/// blocks the app: `maintenance` and other 503s stay ordinary failures
/// (blocking on maintenance comes with bootstrap in Step 6), and
/// `client_app_unknown` stays an `AppConfigurationFailure`.
final class GlobalFailureHandler {
  const GlobalFailureHandler(this._blocking);

  final BlockingCubit _blocking;

  void observe(DataSourceException exception) {
    if (exception is! ApiException) return;
    switch (exception.code) {
      case 'app_version_unsupported':
        _blocking.block(const UpdateRequired());
      case 'client_app_disabled':
        _blocking.block(const AppDisabled());
    }
  }
}
