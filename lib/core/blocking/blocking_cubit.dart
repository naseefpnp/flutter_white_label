import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';

/// Owns the app's [BlockingState]. Starts at [NoBlocking] and changes only
/// when [block] or [clear] is called: nothing calls them in Phase 1 step 4
/// (Step 5 maps API errors to it, Step 6 the bootstrap result).
///
/// One instance per service locator (a foundation service); the locator
/// closes it.
class BlockingCubit extends Cubit<BlockingState> {
  BlockingCubit() : super(const NoBlocking());

  /// Sets [state]. An equivalent state emits nothing.
  void block(BlockingState state) {
    if (state != this.state) emit(state);
  }

  /// Returns to [NoBlocking]. Emits nothing if nothing is blocked.
  void clear() => block(const NoBlocking());
}
