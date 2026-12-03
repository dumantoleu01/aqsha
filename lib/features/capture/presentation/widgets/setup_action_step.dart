import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import 'setup_step_parts.dart';

/// Шаг 3: действие «Записать в Aqsha» с полями из «Ввода команды»
/// и отдельный блок для iOS 27 (автоматизация «Уведомление»).
class SetupActionStep extends StatelessWidget {
  const SetupActionStep({super.key, required this.stepLabel});

  /// Имена действий в «Командах» — заданы в Swift (`CaptureIntents.swift`)
  /// и не переводятся: пользователь ищет их ровно так.
  static const String recordPaymentAction = 'Записать в Aqsha';
  static const String recordPushAction = 'Записать пуш банка в Aqsha';

  final String stepLabel;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SetupStepHeader(
          stepLabel: stepLabel,
          title: l.wzActionTitle,
          body: l.wzActionBody,
        ),
        const SizedBox(height: 16),
        _ActionMock(
          action: recordPaymentAction,
          fields: <String>[l.wzFieldAmount, l.wzFieldMerchant, l.wzFieldCard],
          input: l.wzShortcutInput,
        ),
        const SizedBox(height: 20),
        SetupNote(
          icon: Icons.notifications_active_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l.wzIos27Title,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(l.wzIos27Body),
              const SizedBox(height: 12),
              _ActionMock(
                action: recordPushAction,
                fields: <String>[l.wzFieldApp, l.wzFieldTitle, l.wzFieldText],
                input: l.wzShortcutInput,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Мини-копия действия в редакторе «Команд»: поле → «Ввод команды».
class _ActionMock extends StatelessWidget {
  const _ActionMock({
    required this.action,
    required this.fields,
    required this.input,
  });

  /// Имя действия — как его видно в «Командах» (задано в Swift).
  final String action;
  final List<String> fields;
  final String input;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _title(context),
          for (final String field in fields) _field(context, field),
        ],
      ),
    );
  }

  Widget _title(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Row(
      children: <Widget>[
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: scheme.primary,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Icon(Icons.savings, size: 15, color: scheme.onPrimary),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            action,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }

  /// Поле действия → «Ввод команды».
  Widget _field(BuildContext context, String field) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: 8, left: 34),
      child: Row(
        children: <Widget>[
          Text(field, style: text.bodyMedium),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Text(
              input,
              style: text.labelMedium?.copyWith(
                color: scheme.onPrimaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
