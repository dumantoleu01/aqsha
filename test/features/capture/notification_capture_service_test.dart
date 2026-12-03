import 'package:aqsha/features/capture/data/notification_capture_service.dart';
import 'package:aqsha/features/capture/domain/captured_payment.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notification_listener_service/notification_event.dart';

void main() {
  ServiceNotificationEvent event({
    String title = 'Kaspi Gold',
    String content = 'Покупка 3 500 ₸ в Magnum',
    DateTime? at,
  }) => ServiceNotificationEvent(
    id: 7,
    title: title,
    canReply: false,
    haveExtraPicture: false,
    hasRemoved: false,
    packageName: 'kz.kaspi.mobile',
    content: content,
    onGoing: false,
    timestamp: (at ?? DateTime(2026, 12, 3, 14, 32)).millisecondsSinceEpoch,
    appIcon: null,
    extrasPicture: null,
    largeIcon: null,
  );

  test(
    'пуш Android → CapturedPayment(kind: notification, app = packageName)',
    () {
      final CapturedPayment p = NotificationCaptureService.toPayment(event());
      expect(p.kind, CaptureKind.notification);
      expect(p.app, 'kz.kaspi.mobile');
      expect(p.title, 'Kaspi Gold');
      expect(p.body, 'Покупка 3 500 ₸ в Magnum');
      expect(p.createdAt, DateTime(2026, 12, 3, 14, 32));
      expect(p.categoryId, isNull);
      expect(p.remember, isFalse);
    },
  );

  test(
    'id стабилен для того же текста в тот же день (повторный пуш — дубль)',
    () {
      final String a = NotificationCaptureService.toPayment(event()).id;
      final String b = NotificationCaptureService.toPayment(
        event(at: DateTime(2026, 12, 3, 18)),
      ).id;
      final String c = NotificationCaptureService.toPayment(
        event(content: 'Покупка 900 ₸ в Small'),
      ).id;
      final String d = NotificationCaptureService.toPayment(
        event(at: DateTime(2026, 12, 4, 9)),
      ).id;
      expect(a, b);
      expect(a, isNot(c));
      expect(a, isNot(d));
    },
  );
}
