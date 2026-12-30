// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

/// Application-wide constants.
library app_constants;

/// LLM model configuration constants.
class LLMConstants {
  LLMConstants._();

  /// Primary model identifier (Llama 3.2 3B, name without version/variant suffix).
  static const String modelIdentifier = 'llama-3.2-3b';

  /// Quantized model variant for mobile efficiency.
  static const String modelVariant = 'q4_k_m';

  /// Expected model filename on disk.
  static const String modelFileName = 'llama-3.2-3b-q4_k_m.gguf';

  /// Maximum tokens per inference request.
  static const int maxTokens = 512;

  /// Model context window size.
  static const int contextSize = 2048;

  /// Number of CPU threads for inference.
  static const int inferenceThreads = 4;

  /// Target inference latency in milliseconds.
  static const int targetLatencyMs = 3000;
}

/// Sentiment / emotion model constants.
class SentimentConstants {
  SentimentConstants._();

  /// DistilBERT ONNX model filename.
  static const String modelFileName = 'distilbert-sentiment.onnx';

  /// Number of emotion classes supported.
  static const int numClasses = 7;

  /// Minimum confidence threshold to surface a result.
  static const double confidenceThreshold = 0.6;
}

/// Local database constants.
class DatabaseConstants {
  DatabaseConstants._();

  /// SQLite database filename.
  static const String databaseName = 'human_comm.db';

  /// Current schema version.
  static const int schemaVersion = 1;

  /// Messages table name.
  static const String messagesTable = 'messages';

  /// Conversations table name.
  static const String conversationsTable = 'conversations';

  /// User profiles table name.
  static const String userProfilesTable = 'user_profiles';
}

/// Encryption configuration constants.
class EncryptionConstants {
  EncryptionConstants._();

  /// AES key length in bits.
  static const int keyBits = 256;

  /// Secure storage key for the AES encryption key.
  static const String storageKeyAlias = 'hca_aes_key_v1';

  /// Nonce length in bytes for AES-GCM (96-bit nonce).
  static const int ivLength = 12;
}

/// Performance budget constants.
class PerformanceConstants {
  PerformanceConstants._();

  /// Maximum inference latency in milliseconds.
  static const int maxInferenceLatencyMs = 3000;

  /// Maximum allowed peak RAM in megabytes.
  static const int maxPeakRamMb = 3072; // 3 GB

  /// Maximum battery drain percentage per hour.
  static const double maxBatteryDrainPerHour = 5.0;

  /// Minimum frames per second target.
  static const int targetFps = 60;

  /// App startup warm-up time limit in milliseconds.
  static const int startupTimeLimitMs = 2000;
}

/// API and network timeout constants.
class NetworkConstants {
  NetworkConstants._();

  /// Default HTTP connect timeout in seconds.
  static const int connectTimeoutSeconds = 10;

  /// Default HTTP receive timeout in seconds.
  static const int receiveTimeoutSeconds = 30;
}

/// Asset path constants.
class AssetPaths {
  AssetPaths._();

  /// Base path for ML model assets.
  static const String modelsDir = 'assets/models/';

  /// Base path for translation JSON assets.
  static const String translationsDir = 'assets/translations/';

  /// Base path for image assets.
  static const String imagesDir = 'assets/images/';
}

/// Shared-preferences keys.
class PreferenceKeys {
  PreferenceKeys._();

  static const String themeMode = 'pref_theme_mode';
  static const String onboardingComplete = 'pref_onboarding_complete';
  static const String adaptiveLearningEnabled = 'pref_adaptive_learning';
  static const String sentimentEnabled = 'pref_sentiment_enabled';
}
