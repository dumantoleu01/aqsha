import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:aqsha/features/feedback/data/worker_feedback_repository.dart';
import 'package:aqsha/features/feedback/domain/device_details.dart';
import 'package:aqsha/features/feedback/domain/feedback_kind.dart';
import 'package:aqsha/features/feedback/domain/feedback_message.dart';
import 'package:aqsha/features/feedback/domain/feedback_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

/// Сервер-заглушка: запоминает запрос и отвечает [status] или падает [error].
class _FakeWorker implements HttpClientAdapter {
  _FakeWorker({this.status = 204, this.error});

  final int status;
  final Object? error;
  RequestOptions? request;
  Map<String, dynamic>? body;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    request = options;
    final List<int> bytes = await requestStream!
        .expand((Uint8List chunk) => chunk)
        .toList();
    body = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    if (error != null) throw error!;
    return ResponseBody.fromString('', status);
  }

  @override
  void close({bool force = false}) {}
}

class _FixedDevice implements DeviceDetailsSource {
  @override
  Future<DeviceDetails> read() async => const DeviceDetails(
    model: 'iPhone 15 Pro',
    system: 'iOS 26.1',
    appVersion: '1.0.0 (12)',
  );
}

WorkerFeedbackRepository _repository(_FakeWorker worker) =>
    WorkerFeedbackRepository(
      Dio(BaseOptions(baseUrl: 'https://feedback.test'))
        ..httpClientAdapter = worker,
      _FixedDevice(),
    );

const FeedbackMessage _bug = FeedbackMessage(
  kind: FeedbackKind.bug,
  text: 'Не грузится выписка Kaspi',
  contact: '@aidos',
  language: 'kk',
);

void main() {
  test('отзыв уходит POST-ом на /feedback с данными устройства', () async {
    final _FakeWorker worker = _FakeWorker();

    await _repository(worker).send(_bug);

    expect(worker.request!.method, 'POST');
    expect(worker.request!.uri.toString(), 'https://feedback.test/feedback');
    expect(worker.body, <String, dynamic>{
      'kind': 'bug',
      'text': 'Не грузится выписка Kaspi',
      'contact': '@aidos',
      'language': 'kk',
      'device': 'iPhone 15 Pro',
      'system': 'iOS 26.1',
      'appVersion': '1.0.0 (12)',
    });
  });

  test('без контакта — contact: null', () async {
    final _FakeWorker worker = _FakeWorker();

    await _repository(worker).send(
      const FeedbackMessage(
        kind: FeedbackKind.other,
        text: 'Спасибо!',
        language: 'ru',
      ),
    );

    expect(worker.body!['kind'], 'other');
    expect(worker.body!.containsKey('contact'), isTrue);
    expect(worker.body!['contact'], isNull);
  });

  test('сервер ответил ошибкой → FeedbackNotSent', () async {
    final _FakeWorker worker = _FakeWorker(status: 500);

    await expectLater(
      _repository(worker).send(_bug),
      throwsA(isA<FeedbackNotSent>()),
    );
  });

  test('нет интернета → FeedbackNotSent', () async {
    final _FakeWorker worker = _FakeWorker(
      error: const SocketException('Failed host lookup'),
    );

    await expectLater(
      _repository(worker).send(_bug),
      throwsA(isA<FeedbackNotSent>()),
    );
  });
}
