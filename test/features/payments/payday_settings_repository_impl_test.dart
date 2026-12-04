import 'package:aqsha/features/payments/data/payday_settings_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test(
    'по умолчанию — угадывать; свой день сохраняется и сбрасывается',
    () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final PaydaySettingsRepositoryImpl repo = PaydaySettingsRepositoryImpl(
        await SharedPreferences.getInstance(),
      );
      expect(repo.manualDay, isNull);

      final Future<void> changes = expectLater(
        repo.watch(),
        emitsInOrder(<Matcher>[isNull, equals(25), isNull]),
      );
      await repo.setManualDay(25);
      expect(repo.manualDay, 25);
      expect(
        PaydaySettingsRepositoryImpl(
          await SharedPreferences.getInstance(),
        ).manualDay,
        25,
      );
      await repo.setManualDay(null);
      await changes;
    },
  );
}
