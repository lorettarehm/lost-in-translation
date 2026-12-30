// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:human_communication_app/domain/entities/message.dart';
import 'package:human_communication_app/domain/repositories/message_repository.dart';
import 'package:human_communication_app/domain/usecases/send_message.dart';
import 'package:human_communication_app/core/errors/failures.dart';

@GenerateMocks([MessageRepository])
import 'send_message_test.mocks.dart';

void main() {
  late MockMessageRepository mockRepository;
  late SendMessage useCase;

  setUp(() {
    mockRepository = MockMessageRepository();
    useCase = SendMessage(mockRepository);
  });

  final testMessage = Message(
    id: 'msg-001',
    conversationId: 'conv-001',
    content: 'Hello world',
    role: 'user',
    createdAt: DateTime(2024, 1, 1),
  );

  group('SendMessage use case', () {
    test('returns message on success', () async {
      when(mockRepository.addMessage(testMessage))
          .thenAnswer((_) async => testMessage);

      final result = await useCase(SendMessageParams(message: testMessage));

      expect(result, testMessage);
      verify(mockRepository.addMessage(testMessage)).called(1);
    });

    test('throws ValidationFailure when content is empty', () async {
      final emptyMessage = testMessage.copyWith(content: '   ');

      expect(
        () => useCase(SendMessageParams(message: emptyMessage)),
        throwsA(isA<ValidationFailure>()),
      );

      verifyNever(mockRepository.addMessage(any));
    });

    test('propagates repository exception', () async {
      when(mockRepository.addMessage(testMessage))
          .thenThrow(Exception('DB error'));

      expect(
        () => useCase(SendMessageParams(message: testMessage)),
        throwsA(isA<Exception>()),
      );
    });
  });
}
