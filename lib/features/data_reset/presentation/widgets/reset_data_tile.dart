import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/router/app_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/data_reset_cubit.dart';

/// «Настройки → Сбросить все данные»: подтверждение, сброс и возврат на
/// приветствие — там заводится первый счёт.
class ResetDataTile extends StatelessWidget {
  const ResetDataTile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DataResetCubit>(
      create: (_) => getIt<DataResetCubit>(),
      child: BlocConsumer<DataResetCubit, DataResetStatus>(
        listener: _onStatus,
        builder: (BuildContext context, DataResetStatus status) =>
            _ResetTileBody(running: status == DataResetStatus.running),
      ),
    );
  }

  void _onStatus(BuildContext context, DataResetStatus status) {
    switch (status) {
      case DataResetStatus.done:
        onboardingCompleted = false;
        context.go('/onboarding');
      case DataResetStatus.failed:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).resetFailed)),
        );
      case DataResetStatus.idle:
      case DataResetStatus.running:
        break;
    }
  }
}

class _ResetTileBody extends StatelessWidget {
  const _ResetTileBody({required this.running});

  final bool running;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final Color danger = Theme.of(context).colorScheme.error;
    return ListTile(
      leading: Icon(Icons.delete_forever_outlined, color: danger),
      title: Text(l.resetTitle, style: TextStyle(color: danger)),
      subtitle: Text(l.resetHint),
      trailing: running
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : null,
      onTap: running ? null : () => _confirm(context, l, danger),
    );
  }

  Future<void> _confirm(
    BuildContext context,
    AppLocalizations l,
    Color danger,
  ) async {
    final DataResetCubit cubit = context.read<DataResetCubit>();
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        title: Text(l.resetConfirmTitle),
        content: Text(l.resetConfirmBody),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: danger),
            child: Text(l.resetConfirmAction),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await cubit.reset();
  }
}
