import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/payday_cubit.dart';
import '../cubit/payday_state.dart';
import 'payday_sheet.dart';

/// «Настройки → День зарплаты: 25-е · по доходам»; тап — свой день или
/// «угадывать».
class PaydayTile extends StatelessWidget {
  const PaydayTile({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<PaydayCubit>(
      create: (_) => getIt<PaydayCubit>(),
      child: BlocBuilder<PaydayCubit, PaydayState>(
        builder: (BuildContext context, PaydayState state) => ListTile(
          leading: const Icon(Icons.event_available_outlined),
          title: Text(l.setPayday),
          subtitle: switch (state) {
            PaydayLoading() => null,
            PaydayLoaded(:final int day, :final bool guessed) => Text(
              guessed ? l.setPaydayAuto(day) : l.setPaydayManual(day),
            ),
          },
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _pick(context, state),
        ),
      ),
    );
  }

  Future<void> _pick(BuildContext context, PaydayState state) async {
    final PaydayCubit cubit = context.read<PaydayCubit>();
    final PaydayChoice? choice = await showPaydaySheet(
      context,
      current: state is PaydayLoaded && !state.guessed ? state.day : null,
    );
    if (choice != null) await cubit.setDay(choice.day);
  }
}
