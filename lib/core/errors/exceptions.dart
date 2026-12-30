// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

/// Custom exception classes used in data and infrastructure layers.
///
/// These are caught at repository boundaries and converted to [Failure]
/// objects before surfacing to the domain or presentation layers.
library exceptions;

/// Base class for all application exceptions.
abstract class AppException implements Exception {
  const AppException(this.message, [this.cause]);

  /// Descriptive message for the exception.
  final String message;

  /// Underlying cause, if any.
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message${cause != null ? ' (cause: $cause)' : ''}';
}

/// Thrown when a database operation fails.
class DatabaseException extends AppException {
  const DatabaseException(super.message, [super.cause]);
}

/// Thrown when encryption or decryption fails.
class EncryptionException extends AppException {
  const EncryptionException(super.message, [super.cause]);
}

/// Thrown when LLM model inference fails.
class LLMInferenceException extends AppException {
  const LLMInferenceException(super.message, [super.cause]);
}

/// Thrown when an ML model file is missing or invalid.
class ModelNotFoundException extends AppException {
  const ModelNotFoundException(super.message, [super.cause]);
}

/// Thrown when sentiment analysis pipeline fails.
class SentimentException extends AppException {
  const SentimentException(super.message, [super.cause]);
}

/// Thrown when input validation fails.
class ValidationException extends AppException {
  const ValidationException(super.message, [super.cause]);
}

/// Thrown when a network operation fails or device is offline.
class NetworkException extends AppException {
  const NetworkException(super.message, [super.cause]);
}

/// Thrown when a resource is not found.
class NotFoundException extends AppException {
  const NotFoundException(super.message, [super.cause]);
}

/// Thrown when a performance budget (RAM or battery) is exceeded.
class PerformanceBudgetException extends AppException {
  const PerformanceBudgetException(super.message, [super.cause]);
}
