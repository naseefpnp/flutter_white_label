/// Picks the text of a configured localized string (locale → text) for
/// [localeTag] (a BCP 47 tag such as `en-GB`): an exact match, else
/// [defaultLocale], which validation guarantees is present (configuration
/// spec §3.6). Full localization support is deferred (Step 4 decision D7).
String localizedText(
  Map<String, String> texts, {
  required String? localeTag,
  required String defaultLocale,
}) =>
    texts[localeTag] ?? texts[defaultLocale] ?? texts.values.firstOrNull ?? '';
