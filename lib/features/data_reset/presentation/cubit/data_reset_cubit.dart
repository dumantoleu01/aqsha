import 'dart:io';

import 'package:drift/drift.dart' show DriftWrappedException;
import 'package:drift/native.dart' show SqliteException;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/data_reset.dart';

enum DataResetStatus { idle, running, done, failed }

/// Кнопка «Сбросить все данные»: запускает сброс один раз и сообщает итог.
@injectable
class DataResetCubit extends Cubit<DataResetStatus> {
  DataResetCubit(this._reset) : super(DataResetStatus.idle);

  final DataReset _reset;

  Future<void> reset() async {
    if (state == DataResetStatus.running) return;
    emit(DataResetStatus.running);
    try {
      await _reset.resetAll();
      emit(DataResetStatus.done);
    } on SqliteException {
      emit(DataResetStatus.failed);
    } on DriftWrappedException {
      emit(DataResetStatus.failed);
    } on FileSystemException {
      emit(DataResetStatus.failed);
    }
  }
}
