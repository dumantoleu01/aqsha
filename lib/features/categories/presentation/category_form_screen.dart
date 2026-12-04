import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/category_form_cubit.dart';
import 'cubit/category_form_state.dart';
import 'widgets/category_form_body.dart';

/// Новая категория или правка [categoryId] (в том числе архивной).
class CategoryFormScreen extends StatelessWidget {
  const CategoryFormScreen({super.key, this.categoryId});

  /// `null` — новая категория.
  final int? categoryId;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<CategoryFormCubit>(
      // Другой id в той же странице маршрута — новая форма.
      key: ValueKey<int?>(categoryId),
      create: (_) => getIt<CategoryFormCubit>()..load(categoryId: categoryId),
      child: BlocConsumer<CategoryFormCubit, CategoryFormState>(
        listenWhen: (CategoryFormState a, CategoryFormState b) =>
            b is CategoryFormDone || b is CategoryFormNotFound,
        listener: _close,
        buildWhen: (CategoryFormState a, CategoryFormState b) =>
            a.runtimeType != b.runtimeType,
        builder: (BuildContext context, CategoryFormState state) => Scaffold(
          appBar: AppBar(
            title: Text(categoryId == null ? l.catNew : l.catEdit),
          ),
          body: switch (state) {
            final CategoryFormReady ready => CategoryFormBody(initial: ready),
            CategoryFormLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            CategoryFormDone() ||
            CategoryFormNotFound() => const SizedBox.shrink(),
          },
        ),
      ),
    );
  }

  void _close(BuildContext context, CategoryFormState state) {
    if (state is CategoryFormNotFound) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).catNotFound)),
      );
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/settings/categories');
    }
  }
}
