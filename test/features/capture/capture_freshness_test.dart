import 'package:aqsha/features/capture/domain/capture_freshness.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final DateTime now = DateTime(2026, 12, 3, 18, 20);

  test('автозаписей не было → never', () {
    final CaptureFreshness f = CaptureFreshness.of(null, now: now);
    expect(f.health, CaptureHealth.never);
    expect(f.ago, isNull);
  });

  test('2 минуты назад → recent, ago = 2 мин', () {
    final CaptureFreshness f = CaptureFreshness.of(
      now.subtract(const Duration(minutes: 2)),
      now: now,
    );
    expect(f.health, CaptureHealth.recent);
    expect(f.ago, const Duration(minutes: 2));
  });

  test('ровно на границе staleAfter ещё recent', () {
    final CaptureFreshness f = CaptureFreshness.of(
      now.subtract(CaptureFreshness.staleAfter),
      now: now,
    );
    expect(f.health, CaptureHealth.recent);
  });

  test('старше staleAfter → stale', () {
    final CaptureFreshness f = CaptureFreshness.of(
      now.subtract(CaptureFreshness.staleAfter + const Duration(minutes: 1)),
      now: now,
    );
    expect(f.health, CaptureHealth.stale);
  });

  test('дата из будущего (часы сбиты) → ago = 0', () {
    final CaptureFreshness f = CaptureFreshness.of(
      now.add(const Duration(minutes: 5)),
      now: now,
    );
    expect(f.health, CaptureHealth.recent);
    expect(f.ago, Duration.zero);
  });
}
