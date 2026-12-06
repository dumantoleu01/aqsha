import 'package:aqsha/core/theme/app_skin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('новые стили читаются по имени — это контракт хранения', () {
    expect(AppSkin.fromName('qara'), AppSkin.qara);
    expect(AppSkin.fromName('janaJyl'), AppSkin.janaJyl);
    expect(AppSkin.fromName('tauelsizdik'), AppSkin.tauelsizdik);
  });

  test('праздничные — только «Жаңа жыл» и «Тәуелсіздік»', () {
    expect(
      AppSkin.values.where((AppSkin s) => s.isFestive),
      <AppSkin>[AppSkin.janaJyl, AppSkin.tauelsizdik],
    );
  });

  test('«живые» — «Қара» и праздничные, прежние стили — нет', () {
    expect(
      AppSkin.values.where((AppSkin s) => s.isLive),
      <AppSkin>[AppSkin.qara, AppSkin.janaJyl, AppSkin.tauelsizdik],
    );
  });

  test('«Қара» и «Жаңа жыл» всегда тёмные, остальные — в обеих яркостях', () {
    for (final AppSkin skin in AppSkin.values) {
      final bool darkOnly = skin == AppSkin.qara || skin == AppSkin.janaJyl;
      expect(
        skin.fixedBrightness,
        darkOnly ? Brightness.dark : isNull,
        reason: skin.name,
      );
      expect(
        skin.brightnessFor(Brightness.light),
        darkOnly ? Brightness.dark : Brightness.light,
        reason: skin.name,
      );
      expect(skin.brightnessFor(Brightness.dark), Brightness.dark);
    }
  });

  test('обычные стили в списке идут до праздничных', () {
    final int lastRegular = AppSkin.values.lastIndexWhere(
      (AppSkin s) => !s.isFestive,
    );
    final int firstFestive = AppSkin.values.indexWhere(
      (AppSkin s) => s.isFestive,
    );
    expect(lastRegular, lessThan(firstFestive));
  });
}
