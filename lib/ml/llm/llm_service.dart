// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/exceptions.dart';
import '../../core/utils/logger.dart';
import '../../domain/entities/sentiment_result.dart';

/// Abstract interface for on-device LLM inference.
abstract interface class LLMService {
  /// Loads the model into memory. Must be called before [infer].
  Future<void> loadModel();

  /// Releases model resources from memory.
  Future<void> unloadModel();

  /// Returns `true` if the model is loaded and ready for inference.
  bool get isLoaded;

  /// Runs inference on [prompt] and returns the generated text.
  ///
  /// Target latency: < 3 000 ms (see [PerformanceConstants]).
  Future<String> infer(String prompt);
}

/// Stub LLM implementation used when no model file is present.
///
/// Returns a canned response so the UI remains functional.
/// Replace with platform-specific llama.cpp (iOS) or ONNX (Android) bindings.
class StubLLMService implements LLMService {
  bool _loaded = false;

  @override
  Future<void> loadModel() async {
    AppLogger.instance.w('StubLLMService: no real model loaded');
    _loaded = true;
  }

  @override
  Future<void> unloadModel() async => _loaded = false;

  @override
  bool get isLoaded => _loaded;

  @override
  Future<String> infer(String prompt) async {
    // Simulate inference latency.
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return 'This is a placeholder response from the LLM stub. '
        'Install the Llama 3.2 3B model to enable real inference.';
  }
}

/// Riverpod provider for [LLMService].
final llmServiceProvider = Provider<LLMService>((ref) {
  final service = StubLLMService();
  // Model loading is deferred; callers should await loadModel() before infer().
  return service;
});
