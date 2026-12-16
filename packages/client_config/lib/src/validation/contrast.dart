import 'dart:math' as math;

import 'package:client_config/src/models/branding.dart';
import 'package:client_config/src/validation/issue.dart';

/// Minimum contrast of each `on*` role against its base role (error).
const double minimumTextContrast = 4.5;

/// Minimum contrast of `primary` against `background` for non-text UI
/// (warning).
const double minimumUiContrast = 3;

/// A color parsed from `#RRGGBB` or `#AARRGGBB`.
final class _Rgba {
  const _Rgba(this.alpha, this.red, this.green, this.blue);

  final int alpha;
  final int red;
  final int green;
  final int blue;

  bool get isOpaque => alpha == 0xFF;

  /// WCAG relative luminance (sRGB, threshold 0.04045 as in WCAG 2.2).
  double get luminance {
    double channel(int value) {
      final c = value / 255;
      return c <= 0.04045
          ? c / 12.92
          : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
    }

    return 0.2126 * channel(red) +
        0.7152 * channel(green) +
        0.0722 * channel(blue);
  }
}

_Rgba _parse(String color) {
  final hex = color.substring(1);
  final value = int.parse(hex, radix: 16);
  return hex.length == 8
      ? _Rgba(
          value >> 24 & 0xFF,
          value >> 16 & 0xFF,
          value >> 8 & 0xFF,
          value & 0xFF,
        )
      : _Rgba(0xFF, value >> 16 & 0xFF, value >> 8 & 0xFF, value & 0xFF);
}

/// WCAG contrast ratio of two opaque colors (`#RRGGBB` or `#FFRRGGBB`),
/// from 1 to 21. Throws [ArgumentError] for translucent colors, whose
/// contrast depends on what is behind them.
double contrastRatio(String a, String b) {
  final first = _parse(a);
  final second = _parse(b);
  if (!first.isOpaque || !second.isOpaque) {
    throw ArgumentError('Contrast is only defined for opaque colors.');
  }
  final lighter = math.max(first.luminance, second.luminance);
  final darker = math.min(first.luminance, second.luminance);
  return (lighter + 0.05) / (darker + 0.05);
}

/// Checks the declared role pairs of one color scheme at [path]
/// (configuration spec §3.5). Pairs with a missing role are skipped: missing
/// roles are derived by the design system (D7). Pairs with a translucent
/// color cannot be checked reliably and produce `contrast-unchecked`.
void checkContrast(ColorRoles roles, String path, List<ConfigIssue> issues) {
  void pair(
    String baseName,
    String? base,
    String otherName,
    String? other, {
    required double minimum,
    required bool isError,
  }) {
    if (base == null || other == null) {
      return;
    }
    final at = '$path.$otherName';
    if (!_parse(base).isOpaque || !_parse(other).isOpaque) {
      issues.add(
        ConfigIssue.warning(
          path: at,
          code: IssueCode.contrastUnchecked,
          message:
              'Contrast of $otherName against $baseName was not checked: one '
              'of the colors is translucent (alpha below FF).',
        ),
      );
      return;
    }
    final ratio = contrastRatio(base, other);
    if (ratio < minimum) {
      final message =
          'Contrast of $otherName ($other) against $baseName ($base) is '
          '${ratio.toStringAsFixed(2)}:1; at least $minimum:1 is required.';
      issues.add(
        isError
            ? ConfigIssue.error(
                path: at,
                code: IssueCode.contrast,
                message: message,
              )
            : ConfigIssue.warning(
                path: at,
                code: IssueCode.contrast,
                message: message,
              ),
      );
    }
  }

  const text = minimumTextContrast;
  pair(
    'primary',
    roles.primary,
    'onPrimary',
    roles.onPrimary,
    minimum: text,
    isError: true,
  );
  pair(
    'secondary',
    roles.secondary,
    'onSecondary',
    roles.onSecondary,
    minimum: text,
    isError: true,
  );
  pair(
    'surface',
    roles.surface,
    'onSurface',
    roles.onSurface,
    minimum: text,
    isError: true,
  );
  pair(
    'error',
    roles.error,
    'onError',
    roles.onError,
    minimum: text,
    isError: true,
  );
  pair(
    'primary',
    roles.primary,
    'background',
    roles.background,
    minimum: minimumUiContrast,
    isError: false,
  );
}
