import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/archive_actions.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/category.dart';
import '../cubit/category_form_cubit.dart';
import '../cubit/category_form_state.dart';
import 'category_style_pickers.dart';

/// Форма категории: тип (только у новой), имена ru/kk, значок, цвет;
/// «Сохранить», «В архив» или «Восстановить».
class CategoryFormBody extends StatefulWidget {
  const CategoryFormBody({super.key, required this.initial});

  final CategoryFormReady initial;

  @override
  State<CategoryFormBody> createState() => _CategoryFormBodyState();
}

class _CategoryFormBodyState extends State<CategoryFormBody> {
  late final TextEditingController _nameRu = TextEditingController(
    text: widget.initial.original?.nameRu ?? '',
  );
  late final TextEditingController _nameKk = TextEditingController(
    text: widget.initial.original?.nameKk ?? '',
  );

  @override
  void dispose() {
    _nameRu.dispose();
    _nameKk.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final CategoryFormCubit cubit = context.read<CategoryFormCubit>();
    final CategoryFormReady state = context.select(
      (CategoryFormCubit c) => c.state is CategoryFormReady
          ? c.state as CategoryFormReady
          : widget.initial,
    );
    final Category? original = state.original;
    final TextStyle? label = Theme.of(context).textTheme.labelLarge;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: <Widget>[
        SegmentedButton<EntryType>(
          segments: <ButtonSegment<EntryType>>[
            ButtonSegment<EntryType>(
              value: EntryType.expense,
              label: Text(l.entryExpense),
              icon: const Icon(Icons.south_west),
            ),
            ButtonSegment<EntryType>(
              value: EntryType.income,
              label: Text(l.entryIncome),
              icon: const Icon(Icons.north_east),
            ),
          ],
          selected: <EntryType>{state.type},
          onSelectionChanged: original == null
              ? (Set<EntryType> s) => cubit.setType(s.first)
              : null,
        ),
        if (original != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              l.catTypeFixed,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: context.skin.muted),
            ),
          ),
        const SizedBox(height: 16),
        _NameField(controller: _nameRu, label: l.catNameRu),
        const SizedBox(height: 12),
        _NameField(
          controller: _nameKk,
          label: l.catNameKk,
          error: state.nameMissing ? l.catEnterName : null,
        ),
        const SizedBox(height: 20),
        Text(l.catIcon, style: label),
        const SizedBox(height: 8),
        CategoryIconPicker(
          selected: state.iconCodePoint,
          color: context.skin.categoryColor(
            state.colorValue,
            fallback: Theme.of(context).colorScheme.primary,
          ),
          onPick: cubit.setIcon,
        ),
        const SizedBox(height: 20),
        Text(l.catColor, style: label),
        const SizedBox(height: 8),
        CategoryColorPicker(selected: state.colorValue, onPick: cubit.setColor),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: state.saving
              ? null
              : () => cubit.save(nameRu: _nameRu.text, nameKk: _nameKk.text),
          icon: const Icon(Icons.check),
          label: Text(l.save),
        ),
        if (original != null) ...<Widget>[
          const SizedBox(height: 10),
          ArchiveActions(
            isArchived: original.isArchived,
            archiveHint: l.catArchiveHint,
            archivedNote: l.catArchived,
            onArchive: cubit.archive,
            onRestore: cubit.restore,
          ),
        ],
      ],
    );
  }
}

class _NameField extends StatelessWidget {
  const _NameField({required this.controller, required this.label, this.error});

  final TextEditingController controller;
  final String label;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      textCapitalization: TextCapitalization.sentences,
      decoration: InputDecoration(
        labelText: label,
        errorText: error,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
