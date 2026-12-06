import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/banknote_person.dart';
import '../banknote_person_texts.dart';
import 'horn_ornament.dart';
import 'person_symbol_painter.dart';

/// «Личность дня» «Тәуелсіздік»: человек с банкноты 1993 года — символ
/// прорисовывается штрихом, имя, годы и роль, номинал, факт и полоса
/// орнамента. Стрелки листают остальных шестерых.
class PersonOfDayCard extends StatefulWidget {
  const PersonOfDayCard({super.key, required this.date});

  final DateTime date;

  @override
  State<PersonOfDayCard> createState() => _PersonOfDayCardState();
}

class _PersonOfDayCardState extends State<PersonOfDayCard> {
  /// На сколько пролистали от личности дня — чисто локальное состояние вида.
  int _shift = 0;

  BanknotePerson get _person {
    final int today = personOfDay(widget.date).order - 1;
    return banknotePersons[(today + _shift) % banknotePersons.length];
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens t = context.skin;
    final BanknotePerson person = _person;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 6, 6, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    l.personOfDay,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: t.muted,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l.personPrev,
                  icon: const Icon(Icons.chevron_left_rounded),
                  onPressed: () => setState(() => _shift--),
                ),
                IconButton(
                  tooltip: l.personNext,
                  icon: const Icon(Icons.chevron_right_rounded),
                  onPressed: () => setState(() => _shift++),
                ),
              ],
            ),
            AnimatedSwitcher(
              duration: AppMotion.of(context, AppMotion.medium),
              child: _PersonBody(
                key: ValueKey<int>(person.order),
                person: person,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10, right: 8),
              child: HornOrnament(color: t.ornament.withValues(alpha: 0.85)),
            ),
          ],
        ),
      ),
    );
  }
}

class _PersonBody extends StatelessWidget {
  const _PersonBody({super.key, required this.person});

  final BanknotePerson person;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens t = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final PersonTexts p = personTexts(l, person);
    final String note = l.personBanknote(
      Money.fromMajor(person.denomination).format(),
    );
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              ExcludeSemantics(child: _Symbol(symbol: person.symbol)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      p.name,
                      style: text.titleMedium?.copyWith(
                        color: t.ink,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '${p.years} · ${p.role}',
                      style: text.bodySmall?.copyWith(color: t.muted),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      note,
                      style: t.amount(
                        text.labelMedium!.copyWith(
                          color: t.accent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(p.fact, style: text.bodyMedium?.copyWith(color: t.ink)),
        ],
      ),
    );
  }
}

/// Символ прорисовывается штрихом за [AppMotion.draw].
class _Symbol extends StatelessWidget {
  const _Symbol({required this.symbol});

  final PersonSymbol symbol;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: AppMotion.of(context, AppMotion.draw),
      curve: AppMotion.emphasized,
      builder: (BuildContext context, double v, Widget? _) => CustomPaint(
        size: const Size.square(64),
        painter: PersonSymbolPainter(
          symbol: symbol,
          color: context.skin.ornament,
          progress: v,
        ),
      ),
    );
  }
}
