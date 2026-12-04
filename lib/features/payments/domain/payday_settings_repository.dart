/// День зарплаты: свой (1…31) или `null` — угадывать по доходам.
abstract interface class PaydaySettingsRepository {
  int? get manualDay;

  /// Текущее значение и все следующие.
  Stream<int?> watch();

  Future<void> setManualDay(int? day);
}
