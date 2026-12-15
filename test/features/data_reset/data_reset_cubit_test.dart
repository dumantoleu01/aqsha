import 'dart:io';

import 'package:aqsha/features/data_reset/domain/data_reset.dart';
import 'package:aqsha/features/data_reset/presentation/cubit/data_reset_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeReset implements DataReset {
  _FakeReset({this.fail = false});

  final bool fail;
  int calls = 0;

  @override
  Future<void> resetAll() async {
    calls++;
    if (fail) throw const FileSystemException('locked');
  }
}

void main() {
  test('сброс: идёт → готово', () async {
    final _FakeReset reset = _FakeReset();
    final DataResetCubit cubit = DataResetCubit(reset);

    final Future<void> states = expectLater(
      cubit.stream,
      emitsInOrder(<DataResetStatus>[
        DataResetStatus.running,
        DataResetStatus.done,
      ]),
    );
    await cubit.reset();

    await states;
    expect(reset.calls, 1);
    await cubit.close();
  });

  test('ошибка сброса → failed', () async {
    final DataResetCubit cubit = DataResetCubit(_FakeReset(fail: true));

    final Future<void> states = expectLater(
      cubit.stream,
      emitsInOrder(<DataResetStatus>[
        DataResetStatus.running,
        DataResetStatus.failed,
      ]),
    );
    await cubit.reset();

    await states;
    await cubit.close();
  });

  test('повторное нажатие во время сброса игнорируется', () async {
    final _FakeReset reset = _FakeReset();
    final DataResetCubit cubit = DataResetCubit(reset);

    await Future.wait(<Future<void>>[cubit.reset(), cubit.reset()]);

    expect(reset.calls, 1);
    await cubit.close();
  });
}
