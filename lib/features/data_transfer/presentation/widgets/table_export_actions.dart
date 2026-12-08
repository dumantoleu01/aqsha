import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/table_file_gateway.dart';
import '../cubit/table_export_cubit.dart';
import '../workbook_label_texts.dart';

/// «Поделиться» и «Сохранить» — поровну по ширине карточки.
class TableExportActions extends StatelessWidget {
  const TableExportActions({super.key, required this.busy});

  final bool busy;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Row(
      children: <Widget>[
        Expanded(
          child: Builder(
            builder: (BuildContext button) => FilledButton.tonalIcon(
              onPressed: busy ? null : () => _export(button, share: true),
              icon: const Icon(Icons.ios_share_rounded, size: 18),
              label: Text(l.dataExportShare, maxLines: 1),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: FilledButton.icon(
            onPressed: busy ? null : () => _export(context),
            icon: const Icon(Icons.save_alt_rounded, size: 18),
            label: Text(l.dataExportSave, maxLines: 1),
          ),
        ),
      ],
    );
  }

  /// Подписи — на языке интерфейса; [share] — от кнопки [context]
  /// всплывает окно на iPad.
  static void _export(BuildContext context, {bool share = false}) {
    final String lang = Localizations.localeOf(context).languageCode;
    context.read<TableExportCubit>().export(
      workbookLabels(AppLocalizations.of(context), lang),
      share: share,
      anchor: share ? _anchor(context) : null,
    );
  }

  static ShareAnchor? _anchor(BuildContext context) {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return null;
    final Offset at = box.localToGlobal(Offset.zero);
    return (
      left: at.dx,
      top: at.dy,
      width: box.size.width,
      height: box.size.height,
    );
  }
}
