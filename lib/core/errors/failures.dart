// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

/// Sealed class hierarchy representing domain-level failures.
///
/// Each failure carries an optional [message] and [stackTrace] for
/// logging while keeping domain logic free of raw exceptions.
sealed class Failure {
  const Failure({this.message, this.stackTrace});

  /// Human-readable description of the failure.
  final String? message;

  /// Original stack trace, if available.
  final StackTrace? stackTrace;

  @override
  String toString() => '$runtimeType(message: $message)';
}

/// Failure originating from the local SQLite database.
final class DatabaseFailure extends Failure {
  const DatabaseFailure({super.message, super.stackTrace});
}

/// Failure originating from AES encryption / decryption operations.
final class EncryptionFailure extends Failure {
  const EncryptionFailure({super.message, super.stackTrace});
}

/// Failure originating from on-device LLM inference.
final class LLMInferenceFailure extends Failure {
  const LLMInferenceFailure({super.message, super.stackTrace});
}

/// Failure originating from the sentiment analysis pipeline.
final class SentimentAnalysisFailure extends Failure {
  const SentimentAnalysisFailure({super.message, super.stackTrace});
}

/// Failure related to network connectivity or remote requests.
final class NetworkFailure extends Failure {
  const NetworkFailure({super.message, super.stackTrace});
}

/// Failure caused by invalid or unexpected input data.
final class ValidationFailure extends Failure {
  const ValidationFailure({super.message, super.stackTrace});
}

/// Failure when a requested resource cannot be found.
final class NotFoundFailure extends Failure {
  const NotFoundFailure({super.message, super.stackTrace});
}

/// Failure when an ML model file is missing or corrupted.
final class ModelNotFoundFailure extends Failure {
  const ModelNotFoundFailure({super.message, super.stackTrace});
}

/// Failure when a memory or battery performance budget is exceeded.
final class PerformanceBudgetFailure extends Failure {
  const PerformanceBudgetFailure({super.message, super.stackTrace});
}

/// Catch-all failure for unexpected errors.
final class UnknownFailure extends Failure {
  const UnknownFailure({super.message, super.stackTrace});
}
