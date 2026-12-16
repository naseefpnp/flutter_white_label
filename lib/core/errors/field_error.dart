/// Field errors of a `validation_failed` response (api_contract.md §7,
/// `errors`: field name → list of `{code, message}`), shared by
/// `ApiException` and `ValidationFailure`.
library;

/// One field error: a stable [code] and a user-safe [message].
final class FieldError {
  const FieldError({required this.code, required this.message});

  final String code;

  /// User-safe text; may repeat user input, so [toString] leaves it out.
  final String message;

  @override
  bool operator ==(Object other) =>
      other is FieldError && other.code == code && other.message == message;

  @override
  int get hashCode => Object.hash(FieldError, code, message);

  @override
  String toString() => 'FieldError(code: $code)';
}

/// An unmodifiable copy of [fieldErrors] (the map and every list).
Map<String, List<FieldError>> unmodifiableFieldErrors(
  Map<String, List<FieldError>> fieldErrors,
) => Map.unmodifiable({
  for (final MapEntry(:key, :value) in fieldErrors.entries)
    key: List<FieldError>.unmodifiable(value),
});

/// A flat list that is equal (element by element) for two maps exactly when
/// they hold the same fields with the same errors: fields compare
/// regardless of their order, each field's errors compare in order. Every
/// field contributes its name, its error count and its errors, so no two
/// different maps produce the same list.
List<Object?> fieldErrorsEqualityKey(
  Map<String, List<FieldError>> fieldErrors,
) => [
  for (final field in fieldErrors.keys.toList()..sort()) ...[
    field,
    fieldErrors[field]!.length,
    ...fieldErrors[field]!,
  ],
];

/// Field names and error codes, never messages, for `toString`; null when
/// there are none.
String? describeFieldErrors(Map<String, List<FieldError>> fieldErrors) {
  if (fieldErrors.isEmpty) {
    return null;
  }
  final fields = [
    for (final field in fieldErrors.keys.toList()..sort())
      '$field: [${fieldErrors[field]!.map((e) => e.code).join(', ')}]',
  ];
  return 'fieldErrors: {${fields.join(', ')}}';
}

/// Whether [a] and [b] have equal elements in the same order.
bool sameElements(List<Object?> a, List<Object?> b) {
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}
