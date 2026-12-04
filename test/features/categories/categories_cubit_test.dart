import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:aqsha/features/categories/presentation/cubit/categories_state.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late CategoriesRepositoryImpl repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = CategoriesRepositoryImpl(db);
  });
  tearDown(() => db.close());

  Matcher archivedIds(Set<int> ids) => isA<CategoriesLoaded>().having(
    (CategoriesLoaded s) => s.archived.map((Category c) => c.id).toSet(),
    'архив',
    ids,
  );

  test(
    'архив — отдельным списком; «Восстановить» возвращает категорию',
    () async {
      final int toi = await repo.createCategory(
        nameKk: 'Той',
        nameRu: 'Той',
        type: EntryType.expense,
      );
      final CategoriesCubit cubit = CategoriesCubit(repo);
      final Future<void> states = expectLater(
        cubit.stream,
        emitsInOrder(<Matcher>[
          archivedIds(<int>{}),
          emitsThrough(archivedIds(<int>{toi})),
          emitsThrough(archivedIds(<int>{})),
        ]),
      );
      await cubit.stream.first;
      await cubit.archive(toi);
      await cubit.stream.firstWhere(
        (CategoriesState s) => s is CategoriesLoaded && s.archived.isNotEmpty,
      );
      await cubit.restore(toi);
      await states;

      final CategoriesLoaded s = cubit.state as CategoriesLoaded;
      expect(s.categories.any((Category c) => c.id == toi), isTrue);
      await cubit.close();
    },
  );
}
