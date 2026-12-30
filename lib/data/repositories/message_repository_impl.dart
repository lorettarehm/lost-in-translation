// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import '../../core/constants/app_constants.dart';
import '../../core/errors/exceptions.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/message_repository.dart';
import '../datasources/local/database_datasource.dart';
import '../datasources/local/encryption_datasource.dart';

/// SQLite + AES-256 implementation of [MessageRepository].
class MessageRepositoryImpl implements MessageRepository {
  const MessageRepositoryImpl({
    required this.datasource,
    required this.encryption,
  });

  final DatabaseDatasource datasource;
  final EncryptionDatasource encryption;

  @override
  Future<Message> addMessage(Message message) async {
    try {
      final encryptedContent = await encryption.encrypt(message.content);
      await datasource.upsert(DatabaseConstants.messagesTable, {
        'id': message.id,
        'conversation_id': message.conversationId,
        'content_encrypted': encryptedContent,
        'role': message.role,
        'created_at': message.createdAt.millisecondsSinceEpoch,
        'sentiment_label': message.sentimentLabel,
        'sentiment_score': message.sentimentScore,
        'metadata': '{}',
      });
      return message;
    } catch (e, st) {
      AppLogger.instance.e('addMessage failed', e, st);
      throw DatabaseException('Failed to persist message', e);
    }
  }

  @override
  Future<List<Message>> getMessagesForConversation(String conversationId) async {
    try {
      final rows = await datasource.queryAll(
        DatabaseConstants.messagesTable,
        where: 'conversation_id = ?',
        whereArgs: [conversationId],
        orderBy: 'created_at ASC',
      );

      final messages = <Message>[];
      for (final row in rows) {
        final decrypted = await encryption.decrypt(
          row['content_encrypted'] as String,
        );
        messages.add(Message(
          id: row['id'] as String,
          conversationId: row['conversation_id'] as String,
          content: decrypted,
          role: row['role'] as String,
          createdAt: DateTime.fromMillisecondsSinceEpoch(row['created_at'] as int),
          sentimentLabel: row['sentiment_label'] as String?,
          sentimentScore: row['sentiment_score'] as double?,
        ));
      }
      return messages;
    } catch (e, st) {
      AppLogger.instance.e('getMessagesForConversation failed', e, st);
      throw DatabaseException('Failed to load messages', e);
    }
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    try {
      await datasource.delete(
        DatabaseConstants.messagesTable,
        where: 'id = ?',
        whereArgs: [messageId],
      );
    } catch (e, st) {
      AppLogger.instance.e('deleteMessage failed', e, st);
      throw DatabaseException('Failed to delete message', e);
    }
  }
}
