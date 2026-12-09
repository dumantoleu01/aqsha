import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../cubit/statement_import_cubit.dart';

/// Операций не нашли: «Выбрать PDF» ещё раз и текст PDF, чтобы прислать
/// его разработчику для настройки разбора.
class StatementRawTextView extends StatelessWidget {
  const StatementRawTextView({super.key, required this.rawText});

  final String rawText;

  /// Больше на экран не выводим — телефон начинает тормозить.
  static const int _shownChars = 4000;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String raw = rawText.trim();
    return ListView(
      padding: const EdgeInsets.all(24),
      children: <Widget>[
        Text(l.impEmpty, textAlign: TextAlign.center),
        const SizedBox(height: 16),
        Center(
          child: OutlinedButton(
            onPressed: context.read<StatementImportCubit>().pick,
            child: Text(l.impPickFile),
          ),
        ),
        const SizedBox(height: 24),
        Text(l.impRawHint, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: raw.isEmpty ? null : () => _copy(context, raw, l),
            icon: const Icon(Icons.copy, size: 18),
            label: Text(l.impCopyText),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SelectableText(
            raw.isEmpty
                ? '— (${l.impNoText})'
                : (raw.length > _shownChars
                      ? raw.substring(0, _shownChars)
                      : raw),
            style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
          ),
        ),
      ],
    );
  }

  void _copy(BuildContext context, String raw, AppLocalizations l) {
    Clipboard.setData(ClipboardData(text: raw));
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l.impCopied)));
  }
}
