// Production-variant entrypoint (ADR-041; mobile_architecture.md §7.1).
//
// Must never import, directly or transitively, lib/main_mock.dart,
// lib/mock/** or any *_mock_datasource.dart; the import-boundary checker
// enforces this (rule production-excludes-mock, ADR-046). Production
// startup has no mock registration seam: see runProductionApp.
import 'package:flutter_white_label/app/bootstrap/bootstrap.dart';

Future<void> main() => runProductionApp();
