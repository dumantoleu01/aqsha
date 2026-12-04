import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/enums.dart';
import '../../../core/theme/skin_context.dart';
import '../../../core/ui/form_rows.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/category.dart';
import 'cubit/categories_cubit.dart';
import 'cubit/categories_state.dart';
import 'widgets/category_avatar.dart';

/// Категории расходов и доходов по вкладкам; внизу вкладки — «Архив».
/// Тап — правка категории.
class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<CategoriesCubit>(
      create: (_) => getIt<CategoriesCubit>(),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text(l.catTitle),
            bottom: TabBar(
              tabs: <Widget>[
                Tab(text: l.catExpenses),
                Tab(text: l.catIncomes),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => context.go('/settings/categories/new'),
            child: const Icon(Icons.add),
          ),
          body: BlocBuilder<CategoriesCubit, CategoriesState>(
            builder: (BuildContext context, CategoriesState state) =>
                switch (state) {
                  CategoriesLoading() => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  final CategoriesLoaded s => TabBarView(
                    children: <Widget>[
                      for (final EntryType t in <EntryType>[
                        EntryType.expense,
                        EntryType.income,
                      ])
                        _CategoryList(
                          items: s.categories.where(
                            (Category c) => c.type == t,
                          ),
                          archived: s.archived.where(
                            (Category c) => c.type == t,
                          ),
                        ),
                    ],
                  ),
                },
          ),
        ),
      ),
    );
  }
}

class _CategoryList extends StatelessWidget {
  const _CategoryList({required this.items, required this.archived});

  final Iterable<Category> items;
  final Iterable<Category> archived;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    if (items.isEmpty && archived.isEmpty) {
      return Center(child: Text(l.catEmpty));
    }
    return ListView(
      padding: const EdgeInsets.only(bottom: 96),
      children: <Widget>[
        for (final (int i, Category c) in items.indexed) ...<Widget>[
          if (i > 0) const Divider(height: 1),
          _CategoryTile(category: c),
        ],
        if (archived.isNotEmpty) ...<Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: FormSectionLabel(l.archiveSection),
          ),
          for (final Category c in archived) _CategoryTile(category: c),
        ],
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category});

  final Category category;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final bool archived = category.isArchived;
    return ListTile(
      onTap: () => context.push('/settings/categories/${category.id}'),
      leading: Opacity(
        opacity: archived ? 0.5 : 1,
        child: CategoryAvatar(
          iconCodePoint: category.iconCodePoint,
          colorValue: category.colorValue,
          size: 40,
          iconSize: 24,
          fallback: Theme.of(context).colorScheme.primary,
        ),
      ),
      title: Text(
        category.localizedName(lang),
        style: archived ? TextStyle(color: context.skin.muted) : null,
      ),
      trailing: archived
          ? IconButton(
              tooltip: l.restore,
              icon: const Icon(Icons.unarchive_outlined),
              onPressed: () =>
                  context.read<CategoriesCubit>().restore(category.id),
            )
          : Icon(Icons.chevron_right, color: context.skin.muted),
    );
  }
}
