import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/categories_repository.dart';
import '../../domain/category.dart';
import 'categories_state.dart';

/// Список категорий: активные и архивные; в архив и обратно.
@injectable
class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._repo) : super(const CategoriesState.loading()) {
    _subscriptions.addAll(<StreamSubscription<List<Category>>>[
      _repo.watchCategories().listen((List<Category> c) {
        _active = c;
        _publish();
      }),
      _repo.watchArchivedCategories().listen((List<Category> c) {
        _archived = c;
        _publish();
      }),
    ]);
  }

  final CategoriesRepository _repo;
  final List<StreamSubscription<List<Category>>> _subscriptions =
      <StreamSubscription<List<Category>>>[];
  List<Category>? _active;
  List<Category>? _archived;

  Future<void> archive(int id) => _repo.archiveCategory(id);

  Future<void> restore(int id) => _repo.restoreCategory(id);

  void _publish() {
    final List<Category>? active = _active;
    final List<Category>? archived = _archived;
    if (isClosed || active == null || archived == null) return;
    emit(CategoriesState.loaded(active, archived: archived));
  }

  @override
  Future<void> close() async {
    await Future.wait(
      _subscriptions.map((StreamSubscription<List<Category>> s) => s.cancel()),
    );
    return super.close();
  }
}
