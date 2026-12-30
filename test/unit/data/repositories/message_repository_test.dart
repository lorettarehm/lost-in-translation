// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:human_communication_app/data/datasources/local/database_datasource.dart';
import 'package:human_communication_app/data/datasources/local/encryption_datasource.dart';
import 'package:human_communication_app/data/repositories/message_repository_impl.dart';
import 'package:human_communication_app/domain/entities/message.dart';

@GenerateMocks([DatabaseDatasource, EncryptionDatasource])
import 'message_repository_test.mocks.dart';

void main() {
  late MockDatabaseDatasource mockDb;
  late MockEncryptionDatasource mockEnc;
  late MessageRepositoryImpl repository;

  final testMessage = Message(
    id: 'msg-001',
    conversationId: 'conv-001',
    content: 'Test content',
    role: 'user',
    createdAt: DateTime(2024, 1, 1),
  );

  setUp(() {
    mockDb = MockDatabaseDatasource();
    mockEnc = MockEncryptionDatasource();
    repository = MessageRepositoryImpl(
      datasource: mockDb,
      encryption: mockEnc,
    );
  });

  group('MessageRepositoryImpl', () {
    group('addMessage', () {
      test('encrypts content before persisting', () async {
        when(mockEnc.encrypt(testMessage.content))
            .thenAnswer((_) async => 'encrypted::content');
        when(mockDb.upsert(any, any)).thenAnswer((_) async {});

        final result = await repository.addMessage(testMessage);

        expect(result, testMessage);
        verify(mockEnc.encrypt(testMessage.content)).called(1);
        verify(mockDb.upsert(any, any)).called(1);
      });
    });

    group('getMessagesForConversation', () {
      test('decrypts content after loading from DB', () async {
        when(mockDb.queryAll(
          any,
          where: anyNamed('where'),
          whereArgs: anyNamed('whereArgs'),
          orderBy: anyNamed('orderBy'),
        )).thenAnswer((_) async => [
              {
                'id': 'msg-001',
                'conversation_id': 'conv-001',
                'content_encrypted': 'encrypted::content',
                'role': 'user',
                'created_at': 1704067200000,
                'sentiment_label': null,
                'sentiment_score': null,
              }
            ]);
        when(mockEnc.decrypt('encrypted::content'))
            .thenAnswer((_) async => 'Test content');

        final messages =
            await repository.getMessagesForConversation('conv-001');

        expect(messages.length, 1);
        expect(messages.first.content, 'Test content');
      });
    });
  });
}
