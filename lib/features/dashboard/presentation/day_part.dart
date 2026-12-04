/// Часть суток — для приветствия на дашборде «Дала».
enum DayPart {
  /// 5:00–11:59.
  morning,

  /// 12:00–17:59.
  day,

  /// 18:00–22:59.
  evening,

  /// 23:00–4:59.
  night;

  static DayPart of(DateTime time) => switch (time.hour) {
    >= 5 && < 12 => morning,
    >= 12 && < 18 => day,
    >= 18 && < 23 => evening,
    _ => night,
  };
}
