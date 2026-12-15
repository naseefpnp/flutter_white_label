import 'package:client_config/src/models/build.dart';
import 'package:client_config/src/models/client.dart';
import 'package:client_config/src/models/runtime.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'client_config.freezed.dart';
part 'client_config.g.dart';

/// A parsed `client.json` (configuration spec §3.1), as written.
///
/// Obtain instances through `parseClientConfig`, which validates the
/// document first; `fromJson` alone does not validate.
@freezed
abstract class ClientConfig with _$ClientConfig {
  const factory ClientConfig({
    required String schemaVersion,
    required ClientInfo client,
    required BuildConfig build,
    required RuntimeSettings runtime,
  }) = _ClientConfig;

  factory ClientConfig.fromJson(Map<String, Object?> json) =>
      _$ClientConfigFromJson(json);
}
