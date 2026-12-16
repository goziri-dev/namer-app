/// App-wide layout and UI constants.
///
/// Dart is used instead of JSON because breakpoints are compile-time values
/// read synchronously in [LayoutBuilder]. A JSON file would need asset
/// loading and parsing, lose type safety, and could fail at runtime.
abstract final class AppSettings {
  /// Minimum width at which the desktop home layout is shown.
  static const double desktopBreakpoint = 600;
}
