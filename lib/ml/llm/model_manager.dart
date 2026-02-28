// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/constants/app_constants.dart';
import '../../core/errors/exceptions.dart';
import '../../core/utils/logger.dart';

/// Manages model files on disk: existence checks, integrity validation,
/// download-progress tracking, and cleanup.
class ModelManager {
  /// Returns the absolute path where [modelFileName] should be stored.
  Future<String> modelPath(String modelFileName) async {
    final dir = await getApplicationDocumentsDirectory();
    return p.join(dir.path, 'models', modelFileName);
  }

  /// Returns `true` if the model file exists and has a non-zero size.
  Future<bool> isModelAvailable(String modelFileName) async {
    final path = await modelPath(modelFileName);
    final file = File(path);
    if (!file.existsSync()) return false;
    final size = await file.length();
    return size > 0;
  }

  /// Deletes the model file to free disk space.
  Future<void> deleteModel(String modelFileName) async {
    try {
      final path = await modelPath(modelFileName);
      final file = File(path);
      if (file.existsSync()) {
        await file.delete();
        AppLogger.instance.i('Deleted model: $modelFileName');
      }
    } catch (e) {
      throw ModelNotFoundException('Failed to delete model $modelFileName', e);
    }
  }

  /// Returns the file size in bytes, or `0` if not found.
  Future<int> modelSizeBytes(String modelFileName) async {
    final path = await modelPath(modelFileName);
    final file = File(path);
    if (!file.existsSync()) return 0;
    return file.length();
  }
}

/// Riverpod provider for [ModelManager].
final modelManagerProvider = Provider<ModelManager>((_) => ModelManager());
