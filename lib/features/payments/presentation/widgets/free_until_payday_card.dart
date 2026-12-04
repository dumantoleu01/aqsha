import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/money/money.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/free_until_payday.dart';
import '../cubit/free_money_cubit.dart';
import '../cubit/free_money_state.dart';
import 'obligations_bar.dart';

/// Главная (D3): «Свободно до зарплаты · 25 дек.» крупно, «≈ N ₸ в день ·
/// 13 дней», полоса «свободно / платежи до зарплаты» и «На счетах …  ·
/// Платежи до 25-го −…». Тап — список платежей.
class FreeUntilPaydayCard extends StatelessWidget {
  const FreeUntilPaydayCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FreeMoneyCubit, FreeMoneyState>(
      builder: (BuildContext context, FreeMoneyState state) => switch (state) {
        FreeMoneyLoading() => const SizedBox.shrink(),
        FreeMoneyLoaded(:final FreeUntilPayday free) => Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: InkWell(
            onTap: () => context.push(AppRoutes.payments),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 13, 14, 12),
              child: _Content(free: free),
            ),
          ),
        ),
      },
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.free});

  final FreeUntilPayday free;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final TextStyle? muted = text.labelMedium?.copyWith(
      color: skin.muted,
      fontWeight: FontWeight.w600,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(l.freeUntilPayday(shortDayMonth(free.payday, lang)), style: muted),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            Money(free.freeMinor).roundedToMajor().format(),
            style: skin.display(
              text.displaySmall!.copyWith(
                fontSize: 34,
                fontWeight: FontWeight.w700,
                height: 1.12,
                color: free.freeMinor < 0 ? skin.error : skin.ink,
              ),
            ),
          ),
        ),
        Text(
          l.freePerDay(
            Money(free.perDayMinor).roundedToMajor().format(),
            free.daysLeft,
          ),
          style: text.labelLarge?.copyWith(
            color: skin.accent,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        ObligationsBar(free: free),
        const SizedBox(height: 10),
        Divider(height: 1, color: skin.line),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            Expanded(
              child: _Figure(
                label: l.freeOnAccounts,
                amount: Money(free.balanceMinor).format(),
              ),
            ),
            _Figure(
              label: l.freePaymentsUntil(free.payday.day),
              amount: Money(-free.obligationsMinor).formatSigned(),
              end: true,
            ),
          ],
        ),
      ],
    );
  }
}

/// Подпись и сумма под полосой.
class _Figure extends StatelessWidget {
  const _Figure({required this.label, required this.amount, this.end = false});

  final String label;
  final String amount;
  final bool end;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: end
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: text.labelSmall?.copyWith(
            color: skin.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          amount,
          style: skin.amount(
            text.labelLarge!.copyWith(
              color: skin.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
