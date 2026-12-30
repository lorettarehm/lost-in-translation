// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/local/database_datasource.dart';
import '../../data/datasources/local/encryption_datasource.dart';
import '../../data/datasources/local/json_storage_datasource.dart';
import '../../data/repositories/conversation_repository_impl.dart';
import '../../data/repositories/message_repository_impl.dart';
import '../../domain/repositories/conversation_repository.dart';
import '../../domain/repositories/message_repository.dart';

// ---------------------------------------------------------------------------
// Infrastructure providers
// ---------------------------------------------------------------------------

/// Provides an initialised [SharedPreferences] instance.
final sharedPreferencesProvider = FutureProvider<SharedPreferences>(
  (_) => SharedPreferences.getInstance(),
);

/// Provides the [DatabaseDatasource] singleton.
final databaseDatasourceProvider = Provider<DatabaseDatasource>(
  (ref) => DatabaseDatasource(),
);

/// Provides the [EncryptionDatasource] singleton.
final encryptionDatasourceProvider = Provider<EncryptionDatasource>(
  (ref) => EncryptionDatasource(),
);

/// Provides the [JsonStorageDatasource] singleton.
final jsonStorageDatasourceProvider = Provider<JsonStorageDatasource>(
  (ref) => JsonStorageDatasource(),
);

// ---------------------------------------------------------------------------
// Repository providers
// ---------------------------------------------------------------------------

/// Provides the [MessageRepository] implementation.
final messageRepositoryProvider = Provider<MessageRepository>(
  (ref) => MessageRepositoryImpl(
    datasource: ref.watch(databaseDatasourceProvider),
    encryption: ref.watch(encryptionDatasourceProvider),
  ),
);

/// Provides the [ConversationRepository] implementation.
final conversationRepositoryProvider = Provider<ConversationRepository>(
  (ref) => ConversationRepositoryImpl(
    datasource: ref.watch(databaseDatasourceProvider),
    encryption: ref.watch(encryptionDatasourceProvider),
  ),
);
