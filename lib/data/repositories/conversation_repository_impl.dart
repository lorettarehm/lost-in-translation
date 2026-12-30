// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import '../../core/constants/app_constants.dart';
import '../../core/errors/exceptions.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/conversation.dart';
import '../../domain/repositories/conversation_repository.dart';
import '../datasources/local/database_datasource.dart';
import '../datasources/local/encryption_datasource.dart';

/// SQLite + AES-256 implementation of [ConversationRepository].
class ConversationRepositoryImpl implements ConversationRepository {
  const ConversationRepositoryImpl({
    required this.datasource,
    required this.encryption,
  });

  final DatabaseDatasource datasource;
  final EncryptionDatasource encryption;

  @override
  Future<List<Conversation>> getConversations() async {
    try {
      final rows = await datasource.queryAll(
        DatabaseConstants.conversationsTable,
        orderBy: 'updated_at DESC',
      );

      final result = <Conversation>[];
      for (final row in rows) {
        final title = await encryption.decrypt(
          row['title_encrypted'] as String,
        );
        result.add(Conversation(
          id: row['id'] as String,
          title: title,
          createdAt: DateTime.fromMillisecondsSinceEpoch(row['created_at'] as int),
          updatedAt: DateTime.fromMillisecondsSinceEpoch(row['updated_at'] as int),
        ));
      }
      return result;
    } catch (e, st) {
      AppLogger.instance.e('getConversations failed', e, st);
      throw DatabaseException('Failed to load conversations', e);
    }
  }

  @override
  Future<Conversation> createConversation(Conversation conversation) async {
    try {
      final encTitle = await encryption.encrypt(conversation.title);
      await datasource.upsert(DatabaseConstants.conversationsTable, {
        'id': conversation.id,
        'title_encrypted': encTitle,
        'created_at': conversation.createdAt.millisecondsSinceEpoch,
        'updated_at': conversation.updatedAt.millisecondsSinceEpoch,
        'metadata': '{}',
      });
      return conversation;
    } catch (e, st) {
      AppLogger.instance.e('createConversation failed', e, st);
      throw DatabaseException('Failed to create conversation', e);
    }
  }

  @override
  Future<void> deleteConversation(String conversationId) async {
    try {
      await datasource.delete(
        DatabaseConstants.conversationsTable,
        where: 'id = ?',
        whereArgs: [conversationId],
      );
    } catch (e, st) {
      AppLogger.instance.e('deleteConversation failed', e, st);
      throw DatabaseException('Failed to delete conversation', e);
    }
  }

  @override
  Future<Conversation?> getConversationById(String id) async {
    try {
      final rows = await datasource.queryAll(
        DatabaseConstants.conversationsTable,
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );
      if (rows.isEmpty) return null;
      final row = rows.first;
      final title = await encryption.decrypt(row['title_encrypted'] as String);
      return Conversation(
        id: row['id'] as String,
        title: title,
        createdAt: DateTime.fromMillisecondsSinceEpoch(row['created_at'] as int),
        updatedAt: DateTime.fromMillisecondsSinceEpoch(row['updated_at'] as int),
      );
    } catch (e, st) {
      AppLogger.instance.e('getConversationById failed', e, st);
      throw DatabaseException('Failed to load conversation', e);
    }
  }
}
