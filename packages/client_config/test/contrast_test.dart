import 'package:client_config/client_config.dart';
import 'package:client_config/src/validation/contrast.dart';
import 'package:test/test.dart';

List<(String, String, IssueSeverity)> _check(ColorRoles roles) {
  final issues = <ConfigIssue>[];
  checkContrast(roles, 'c', issues);
  return [for (final i in issues) (i.path, i.code, i.severity)];
}

void main() {
  group('contrastRatio (WCAG)', () {
    test('reference values', () {
      expect(contrastRatio('#000000', '#FFFFFF'), closeTo(21, 1e-9));
      expect(contrastRatio('#FFFFFF', '#FFFFFF'), closeTo(1, 1e-9));
      // Well-known boundary greys against white.
      expect(contrastRatio('#767676', '#FFFFFF'), closeTo(4.54, 0.01));
      expect(contrastRatio('#777777', '#FFFFFF'), closeTo(4.48, 0.01));
    });

    test('is symmetric and case-insensitive', () {
      expect(
        contrastRatio('#0b3d91', '#FFFFFF'),
        contrastRatio('#FFFFFF', '#0B3D91'),
      );
    });

    test('#FFRRGGBB equals #RRGGBB', () {
      expect(
        contrastRatio('#FF0B3D91', '#FFFFFFFF'),
        contrastRatio('#0B3D91', '#FFFFFF'),
      );
    });

    test('translucent colors have no defined contrast', () {
      expect(() => contrastRatio('#800B3D91', '#FFFFFF'), throwsArgumentError);
    });
  });

  group('checkContrast', () {
    test('4.5:1 boundary for text pairs', () {
      expect(
        _check(const ColorRoles(primary: '#FFFFFF', onPrimary: '#767676')),
        isEmpty,
      );
      expect(
        _check(const ColorRoles(primary: '#FFFFFF', onPrimary: '#777777')),
        [('c.onPrimary', IssueCode.contrast, IssueSeverity.error)],
      );
    });

    test('3:1 boundary for primary against background is a warning', () {
      // #949494 on white ≈ 3.03; #959595 ≈ 2.99.
      expect(
        _check(
          const ColorRoles(
            primary: '#949494',
            onPrimary: '#000000',
            background: '#FFFFFF',
          ),
        ),
        isEmpty,
      );
      expect(
        _check(
          const ColorRoles(
            primary: '#959595',
            onPrimary: '#000000',
            background: '#FFFFFF',
          ),
        ),
        [('c.background', IssueCode.contrast, IssueSeverity.warning)],
      );
    });

    test('all four text pairs are checked', () {
      const low = '#777777';
      const base = '#FFFFFF';
      expect(
        _check(
          const ColorRoles(
            primary: base,
            onPrimary: low,
            secondary: base,
            onSecondary: low,
            surface: base,
            onSurface: low,
            error: base,
            onError: low,
          ),
        ).map((i) => i.$1),
        ['c.onPrimary', 'c.onSecondary', 'c.onSurface', 'c.onError'],
      );
    });

    test('pairs with a missing role are skipped (derived later, D7)', () {
      expect(
        _check(
          const ColorRoles(
            primary: '#0B3D91',
            onPrimary: '#FFFFFF',
            secondary: '#FFFFFF',
            onSurface: '#FFFFFF',
            background: '#FFFFFF',
          ),
        ),
        isEmpty,
      );
    });

    test('translucent colors produce contrast-unchecked warnings only', () {
      expect(
        _check(
          const ColorRoles(
            primary: '#800B3D91',
            onPrimary: '#777777',
            background: '#FFFFFF',
          ),
        ),
        [
          ('c.onPrimary', IssueCode.contrastUnchecked, IssueSeverity.warning),
          ('c.background', IssueCode.contrastUnchecked, IssueSeverity.warning),
        ],
      );
    });
  });
}
