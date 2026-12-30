// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/utils/logger.dart';

/// Provides typed CRUD access to the local SQLite database.
///
/// The database is lazily initialised on first access and kept open for the
/// lifetime of the app to avoid repeated open/close overhead.
class DatabaseDatasource {
  Database? _db;

  /// Returns the open [Database], initialising it if necessary.
  Future<Database> get database async {
    _db ??= await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final path = p.join(dir.path, DatabaseConstants.databaseName);

      AppLogger.instance.i('Opening database at $path');

      return await openDatabase(
        path,
        version: DatabaseConstants.schemaVersion,
        onConfigure: (db) async {
          await db.execute('PRAGMA foreign_keys = ON');
        },
        onCreate: _onCreate,
        onUpgrade: _onUpgrade,
      );
    } catch (e, st) {
      AppLogger.instance.e('Failed to initialise database', e, st);
      throw DatabaseException('Failed to initialise database', e);
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    AppLogger.instance.d('Creating database schema v$version');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${DatabaseConstants.conversationsTable} (
        id TEXT PRIMARY KEY,
        title_encrypted TEXT NOT NULL,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL,
        metadata TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${DatabaseConstants.messagesTable} (
        id TEXT PRIMARY KEY,
        conversation_id TEXT NOT NULL,
        content_encrypted TEXT NOT NULL,
        role TEXT NOT NULL,
        created_at INTEGER NOT NULL,
        sentiment_label TEXT,
        sentiment_score REAL,
        metadata TEXT,
        FOREIGN KEY (conversation_id)
          REFERENCES ${DatabaseConstants.conversationsTable}(id)
          ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS ${DatabaseConstants.userProfilesTable} (
        id TEXT PRIMARY KEY,
        display_name_encrypted TEXT,
        preferences_encrypted TEXT,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL
      )
    ''');

    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_messages_conv '
      'ON ${DatabaseConstants.messagesTable}(conversation_id)',
    );
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    AppLogger.instance.i('Upgrading database from v$oldVersion to v$newVersion');
    // Future migration scripts go here.
  }

  // -------------------------------------------------------------------------
  // Generic CRUD helpers
  // -------------------------------------------------------------------------

  /// Inserts or replaces a row in [table].
  Future<void> upsert(String table, Map<String, dynamic> row) async {
    try {
      final db = await database;
      await db.insert(table, row, conflictAlgorithm: ConflictAlgorithm.replace);
    } catch (e, st) {
      AppLogger.instance.e('upsert failed on $table', e, st);
      throw DatabaseException('upsert failed on $table', e);
    }
  }

  /// Queries all rows from [table] matching optional [where] clause.
  Future<List<Map<String, dynamic>>> queryAll(
    String table, {
    String? where,
    List<dynamic>? whereArgs,
    String? orderBy,
    int? limit,
  }) async {
    try {
      final db = await database;
      return db.query(
        table,
        where: where,
        whereArgs: whereArgs,
        orderBy: orderBy,
        limit: limit,
      );
    } catch (e, st) {
      AppLogger.instance.e('query failed on $table', e, st);
      throw DatabaseException('query failed on $table', e);
    }
  }

  /// Deletes rows from [table] matching [where] clause.
  Future<int> delete(
    String table, {
    required String where,
    required List<dynamic> whereArgs,
  }) async {
    try {
      final db = await database;
      return db.delete(table, where: where, whereArgs: whereArgs);
    } catch (e, st) {
      AppLogger.instance.e('delete failed on $table', e, st);
      throw DatabaseException('delete failed on $table', e);
    }
  }

  /// Closes the database connection.
  Future<void> close() async {
    await _db?.close();
    _db = null;
  }
}
