import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../accounts/domain/account.dart';
import '../../domain/capture_bank_source.dart';

part 'capture_sources_state.freezed.dart';

@freezed
sealed class CaptureSourcesState with _$CaptureSourcesState {
  const factory CaptureSourcesState.loading() = CaptureSourcesLoading;

  const factory CaptureSourcesState.loaded({
    required List<Account> accounts,

    /// Банк → счёт; `null` — счёт подберётся автоматически.
    required Map<CaptureBankSource, int?> assigned,
  }) = CaptureSourcesLoaded;
}
