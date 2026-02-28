// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/errors/exceptions.dart';
import '../../../core/utils/logger.dart';

/// Provides JSON file read/write for configuration and app data that does
/// not belong in SQLite (e.g. model manifests, feature flags).
class JsonStorageDatasource {
  /// Reads and decodes a JSON file at [fileName] inside the app documents dir.
  ///
  /// Returns `null` if the file does not exist.
  Future<Map<String, dynamic>?> read(String fileName) async {
    try {
      final file = await _fileFor(fileName);
      if (!file.existsSync()) return null;
      final content = await file.readAsString();
      return jsonDecode(content) as Map<String, dynamic>;
    } catch (e) {
      throw DatabaseException('JsonStorage read failed for $fileName', e);
    }
  }

  /// Encodes [data] as JSON and writes it to [fileName].
  Future<void> write(String fileName, Map<String, dynamic> data) async {
    try {
      final file = await _fileFor(fileName);
      await file.parent.create(recursive: true);
      await file.writeAsString(jsonEncode(data), flush: true);
      AppLogger.instance.d('JsonStorage wrote $fileName');
    } catch (e) {
      throw DatabaseException('JsonStorage write failed for $fileName', e);
    }
  }

  /// Deletes the file at [fileName] if it exists.
  Future<void> delete(String fileName) async {
    try {
      final file = await _fileFor(fileName);
      if (file.existsSync()) await file.delete();
    } catch (e) {
      throw DatabaseException('JsonStorage delete failed for $fileName', e);
    }
  }

  Future<File> _fileFor(String fileName) async {
    final dir = await getApplicationDocumentsDirectory();
    return File(p.join(dir.path, 'json_store', fileName));
  }
}
