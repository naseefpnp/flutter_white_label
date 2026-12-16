import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/app/router/app_router.dart';
import 'package:flutter_white_label/app/router/blocking_gate.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The application root after successful startup.
///
/// A neutral Material app (branding and the design system follow in
/// Phase 2) whose routes come from the configured navigation
/// ([buildAppRouter]), gated by the blocking state ([BlockingGate]).
/// Everything it needs comes from [locator]; it is only built once startup
/// has succeeded, so the router is never constructed for an invalid
/// configuration.
class WhiteLabelApp extends StatefulWidget {
  const WhiteLabelApp({
    super.key,
    required this.locator,
    this.showDemoIndicator = false,
  });

  /// The service locator with at least the foundation services.
  final GetIt locator;

  /// The persistent "DEMO" indicator of the mock variant (ADR-039). Set
  /// only by the mock entrypoint; the production variant never sets it.
  final bool showDemoIndicator;

  @override
  State<WhiteLabelApp> createState() => _WhiteLabelAppState();
}

class _WhiteLabelAppState extends State<WhiteLabelApp> {
  late final RuntimeConfig _config;

  /// Follows the locator's [BlockingCubit]; owned by this widget, unlike
  /// the cubit, which the locator owns and closes.
  late final BlockingGate _gate;

  /// Built once; blocking state changes reach it through [_gate].
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _config = widget.locator<RuntimeConfig>();
    _gate = BlockingGate(widget.locator<BlockingCubit>());
    _router = buildAppRouter(
      config: _config,
      scope: widget.locator<AppScope>(),
      gate: _gate,
    );
  }

  @override
  void dispose() {
    _router.dispose();
    _gate.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: _config.client.displayName,
      theme: ThemeData(useMaterial3: true),
      routerConfig: _router,
      // Above the navigator, so it stays on every route and cannot be
      // popped, dismissed or covered by navigation.
      builder: widget.showDemoIndicator
          ? (context, child) => DemoIndicator(child: child!)
          : null,
    );
  }
}

/// The mock variant's "DEMO" marker: a corner banner painted above all app
/// content. It has no interaction, so it cannot be dismissed.
class DemoIndicator extends StatelessWidget {
  const DemoIndicator({super.key, required this.child});

  static const String label = 'DEMO';

  /// Key of the non-interactive layer that paints the banner.
  static const Key layerKey = ValueKey('demo-indicator-layer');
  static const String semanticsLabel = 'Demo build with sample data';

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      textDirection: TextDirection.ltr,
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            key: layerKey,
            child: Semantics(
              container: true,
              label: semanticsLabel,
              child: const Banner(
                message: label,
                location: BannerLocation.topStart,
                textDirection: TextDirection.ltr,
                layoutDirection: TextDirection.ltr,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
