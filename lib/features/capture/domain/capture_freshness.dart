/// Состояние автозаписи по самой свежей записи.
enum CaptureHealth {
  /// Недавно была автозапись — значит, автоматизация работает.
  recent,

  /// Автозаписи давно не было — стоит проверить автоматизацию.
  stale,

  /// Автозаписей ещё не было.
  never,
}

/// Насколько свежая последняя автозапись (плашка в «Новых оплатах»).
final class CaptureFreshness {
  const CaptureFreshness._(this.health, this.ago);

  /// После этого срока без автозаписей показываем нейтральную подсказку.
  static const Duration staleAfter = Duration(days: 3);

  final CaptureHealth health;

  /// Сколько прошло с последней автозаписи; `null` — её не было.
  final Duration? ago;

  factory CaptureFreshness.of(DateTime? latest, {required DateTime now}) {
    if (latest == null) {
      return const CaptureFreshness._(CaptureHealth.never, null);
    }
    final Duration diff = now.difference(latest);
    final Duration ago = diff.isNegative ? Duration.zero : diff;
    return CaptureFreshness._(
      ago > staleAfter ? CaptureHealth.stale : CaptureHealth.recent,
      ago,
    );
  }
}
