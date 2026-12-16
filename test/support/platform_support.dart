import 'package:flutter_white_label/app/bootstrap/platform_services.dart';

import 'fake_http_adapter.dart';
import 'memory_key_value_store.dart';
import 'network_support.dart';
import 'session_support.dart';

/// [PlatformServices] for tests: in-memory secure storage, a fake HTTP
/// adapter (no socket), the fixed test clock and a fixed app version. No
/// platform plugin is used.
PlatformServices testPlatformServices({
  MemoryKeyValueStore? storage,
  FakeHttpAdapter? adapter,
  void Function()? onSecureStoreCreated,
}) => PlatformServices(
  secureStore: () {
    onSecureStoreCreated?.call();
    return storage ?? MemoryKeyValueStore();
  },
  httpAdapter: adapter ?? FakeHttpAdapter(),
  clock: FakeClock(),
  appVersion: FakeAppVersion(),
);
