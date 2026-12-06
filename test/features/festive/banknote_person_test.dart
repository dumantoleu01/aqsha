import 'package:aqsha/features/festive/domain/banknote_person.dart';
import 'package:aqsha/features/festive/presentation/banknote_person_texts.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('семь портретов банкнот 1993 года: 1, 3, 5, 10, 20, 50, 100 ₸', () {
    expect(
      banknotePersons.map((BanknotePerson p) => p.denomination),
      <int>[1, 3, 5, 10, 20, 50, 100],
    );
    expect(banknotePersons.map((BanknotePerson p) => p.order), <int>[
      1,
      2,
      3,
      4,
      5,
      6,
      7,
    ]);
  });

  test('каждый день — своя личность, 16 декабря — Абылай хан', () {
    expect(personOfDay(DateTime(2026, 12, 10)).order, 1);
    expect(personOfDay(DateTime(2026, 12, 14, 23, 59)).order, 5);
    expect(personOfDay(DateTime(2026, 12, 16, 8)).order, 7);
    expect(personOfDay(DateTime(2026, 12, 17)).order, 1);
    // До начала отсчёта — тоже по кругу.
    expect(personOfDay(DateTime(2026, 12, 9)).order, 7);
    final Set<int> week = <int>{
      for (int d = 0; d < 7; d++)
        personOfDay(DateTime(2027, 3, 1).add(Duration(days: d))).order,
    };
    expect(week, hasLength(7));
  });

  test('у каждой личности есть имя, годы, роль и факт на kk и ru', () {
    for (final String lang in <String>['kk', 'ru']) {
      final AppLocalizations l = lookupAppLocalizations(Locale(lang));
      final Set<String> names = <String>{};
      for (final BanknotePerson p in banknotePersons) {
        final PersonTexts t = personTexts(l, p);
        for (final String s in <String>[t.name, t.years, t.role, t.fact]) {
          expect(s.trim(), isNotEmpty, reason: '$lang/${p.order}');
        }
        names.add(t.name);
      }
      expect(names, hasLength(7), reason: lang);
    }
  });

  test('Абай на kk — Абай Құнанбайұлы, на ru — Абай Кунанбаев', () {
    final BanknotePerson abai = banknotePersons[4];
    expect(
      personTexts(lookupAppLocalizations(const Locale('kk')), abai).name,
      'Абай Құнанбайұлы',
    );
    expect(
      personTexts(lookupAppLocalizations(const Locale('ru')), abai).name,
      'Абай Кунанбаев',
    );
  });
}
