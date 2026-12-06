import 'dart:convert';
import 'dart:io';

import 'package:aqsha/features/capture/data/capture_directory.dart';
import 'package:aqsha/features/capture/data/capture_inbox_source.dart';
import 'package:aqsha/features/capture/domain/captured_payment.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;
  late Directory inbox;
  late CaptureInboxSource source;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('aqsha_inbox_');
    inbox = Directory(p.join(root.path, 'capture_inbox'))..createSync();
    source = CaptureInboxSource(CaptureDirectory.fixed(root));
  });
  tearDown(() => root.delete(recursive: true));

  void writeFile(String name, String content) =>
      File(p.join(inbox.path, name)).writeAsStringSync(content);

  Map<String, Object?> walletJson(String id) => <String, Object?>{
    'id': id,
    'kind': 'wallet',
    'createdAt': '2026-12-03T14:32:05+05:00',
    'amount': 3500.0,
    'currency': 'KZT',
    'merchant': 'MAGNUM',
    'card': 'Kaspi Gold',
    'app': null,
    'title': null,
    'subtitle': null,
    'body': null,
    'categoryId': 12,
    'remember': true,
    'decidedBy': 'user',
    'note': 'бензин',
  };

  test('CapturedPayment читается ровно по контракту', () {
    final CapturedPayment p0 = CapturedPayment.fromJson(walletJson('A'));
    expect(p0.id, 'A');
    expect(p0.kind, CaptureKind.wallet);
    expect(p0.createdAt, DateTime.utc(2026, 12, 3, 9, 32, 5));
    expect(p0.amount, 3500.0);
    expect(p0.merchant, 'MAGNUM');
    expect(p0.card, 'Kaspi Gold');
    expect(p0.categoryId, 12);
    expect(p0.remember, isTrue);
    expect(p0.decidedBy, CaptureDecider.user);
    expect(p0.note, 'бензин');
  });

  test('целая сумма и отсутствующие необязательные поля допустимы', () {
    final CapturedPayment p0 = CapturedPayment.fromJson(<String, Object?>{
      'id': 'B',
      'kind': 'notification',
      'createdAt': '2026-12-03T14:32:05Z',
      'amount': 1500,
      'app': 'Kaspi.kz',
      'body': 'Покупка 1 500 ₸',
      'remember': false,
    });
    expect(p0.amount, 1500.0);
    expect(p0.kind, CaptureKind.notification);
    expect(p0.decidedBy, isNull);
    expect(p0.categoryId, isNull);
    expect(p0.note, isNull);
  });

  test('drain отдаёт файлы по имени и удаляет обработанные', () async {
    writeFile('200-b.json', jsonEncode(walletJson('second')));
    writeFile('100-a.json', jsonEncode(walletJson('first')));

    final List<String> seen = <String>[];
    final int count = await source.drain(
      (CapturedPayment c) async => seen.add(c.id),
    );

    expect(seen, <String>['first', 'second']);
    expect(count, 2);
    expect(inbox.listSync(), isEmpty);
  });

  test(
    'битый JSON пропускается и удаляется, остальные обрабатываются',
    () async {
      writeFile('100-bad.json', '{not json');
      writeFile('150-wrong.json', jsonEncode(<String, Object?>{'id': 1}));
      writeFile('200-ok.json', jsonEncode(walletJson('ok')));

      final List<String> seen = <String>[];
      await source.drain((CapturedPayment c) async => seen.add(c.id));

      expect(seen, <String>['ok']);
      expect(inbox.listSync(), isEmpty);
    },
  );

  test('не-json файлы (временные файлы Swift) не трогаются', () async {
    writeFile('300-x.json.tmp', 'partial');
    final int count = await source.drain((CapturedPayment c) async {});
    expect(count, 0);
    expect(inbox.listSync(), hasLength(1));
  });

  test('если обработчик упал — файл остаётся для повтора', () async {
    writeFile('100-a.json', jsonEncode(walletJson('a')));
    await expectLater(
      source.drain((CapturedPayment c) async => throw StateError('db')),
      throwsStateError,
    );
    expect(inbox.listSync(), hasLength(1));
  });

  test('нет папки входящих → 0 без ошибок', () async {
    await inbox.delete(recursive: true);
    expect(await source.drain((CapturedPayment c) async {}), 0);
  });
}
