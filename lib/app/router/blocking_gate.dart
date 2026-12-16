import 'dart:async';

import 'package:flutter_white_label/app/router/app_routes.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';
import 'package:material_ui/material_ui.dart';

/// The navigation gate for blocking states (mobile_architecture.md §11:
/// blocking states come first in the guard order).
///
/// - A [Listenable] for `GoRouter.refreshListenable`: it follows the
///   [BlockingCubit] and notifies once per actual state change, so the
///   router re-runs its redirects without being rebuilt.
/// - [redirect], the first top-level redirect: while blocked, every
///   location except [AppPaths.blocked] goes there; once unblocked, the
///   blocked page returns to the remembered destination.
///
/// The remembered destination is the latest location the user tried to
/// reach while blocked. It lives only in this object (never persisted,
/// never in a URL) and is used once. The router applies all other guards
/// to it again, so it cannot bypass them.
///
/// Created once with the router and disposed after it. It does not own the
/// cubit (the service locator does).
final class BlockingGate extends ChangeNotifier {
  BlockingGate(BlockingCubit cubit) : _state = cubit.state {
    _subscription = cubit.stream.listen(_onState);
  }

  late final StreamSubscription<BlockingState> _subscription;
  BlockingState _state;
  String? _destination;

  /// The current blocking state.
  BlockingState get state => _state;

  /// The location to restore after unblocking; for tests and diagnostics.
  String? get rememberedDestination => _destination;

  void _onState(BlockingState state) {
    if (state == _state) return;
    _state = state;
    notifyListeners();
  }

  /// The redirect for [location], or null to continue with the other
  /// guards.
  String? redirect(Uri location) {
    final atBlocked = location.path == AppPaths.blocked;
    if (_state.isBlocking) {
      if (atBlocked) return null;
      _destination = location.toString();
      return AppPaths.blocked;
    }
    if (!atBlocked) return null;
    final destination = _destination ?? AppPaths.home;
    _destination = null;
    return destination;
  }

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
}
