import '../../../l10n/app_localizations.dart';
import '../domain/banknote_person.dart';

/// Тексты личности на языке интерфейса.
typedef PersonTexts = ({String name, String years, String role, String fact});

/// Имя, годы, роль и факт о [person] из arb.
PersonTexts personTexts(AppLocalizations l, BanknotePerson person) =>
    switch (person.order) {
      1 => (
        name: l.person1Name,
        years: l.person1Years,
        role: l.person1Role,
        fact: l.person1Fact,
      ),
      2 => (
        name: l.person2Name,
        years: l.person2Years,
        role: l.person2Role,
        fact: l.person2Fact,
      ),
      3 => (
        name: l.person3Name,
        years: l.person3Years,
        role: l.person3Role,
        fact: l.person3Fact,
      ),
      4 => (
        name: l.person4Name,
        years: l.person4Years,
        role: l.person4Role,
        fact: l.person4Fact,
      ),
      5 => (
        name: l.person5Name,
        years: l.person5Years,
        role: l.person5Role,
        fact: l.person5Fact,
      ),
      6 => (
        name: l.person6Name,
        years: l.person6Years,
        role: l.person6Role,
        fact: l.person6Fact,
      ),
      _ => (
        name: l.person7Name,
        years: l.person7Years,
        role: l.person7Role,
        fact: l.person7Fact,
      ),
    };
