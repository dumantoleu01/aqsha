/// Где в начале выписки банк называет себя; `null` — не назван.
///
/// Смотрим только шапку и берём самое раннее упоминание: в деталях переводов
/// встречаются чужие банки («Перевод в АО "Народный Банк Казахстана"»).
int? bankMarkerAt(String text, RegExp marker) {
  final int? at = marker.firstMatch(text)?.start;
  return at != null && at < 800 ? at : null;
}
