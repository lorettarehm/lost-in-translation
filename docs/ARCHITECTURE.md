# Architecture

## Overview

Lost in Translation follows **Clean Architecture** principles with three
clearly separated layers. Every dependency arrow points inward:

```
┌──────────────────────────────────┐
│        Presentation Layer         │  Flutter widgets, Riverpod providers,
│  (lib/presentation/)              │  GoRouter, Theme
└────────────────┬─────────────────┘
                 │ depends on
┌────────────────▼─────────────────┐
│          Domain Layer             │  Entities, use cases, repository
│  (lib/domain/)                    │  interfaces – pure Dart, no Flutter
└────────────────┬─────────────────┘
                 │ depends on
┌────────────────▼─────────────────┐
│           Data Layer              │  SQLite, AES-256 encryption,
│  (lib/data/)                      │  JSON file storage
└──────────────────────────────────┘

┌──────────────────────────────────┐
│            ML Layer               │  LLM inference, DistilBERT sentiment,
│  (lib/ml/)                        │  adaptive learning
└──────────────────────────────────┘

┌──────────────────────────────────┐
│          Services Layer           │  Battery, memory, performance,
│  (lib/services/)                  │  analytics (local-only), notifications
└──────────────────────────────────┘
```

---

## Clean Architecture Layers

### 1. Domain Layer (`lib/domain/`)

- **Entities**: Plain Dart classes (`Message`, `Conversation`,
  `SentimentResult`, `UserProfile`). Generated with `freezed` for immutability
  and value equality.
- **Repository interfaces**: Abstract `interface class` definitions
  (`MessageRepository`, `ConversationRepository`). The domain layer never
  imports Flutter or SQLite.
- **Use cases**: Single-responsibility classes (`SendMessage`,
  `GetConversations`, `AnalyzeSentiment`, `TranslateCommunication`).
  Each use case accepts a `Params` object and returns a typed result.

### 2. Data Layer (`lib/data/`)

- **Datasources**:
  - `DatabaseDatasource` – SQLite via `sqflite`. Schema is versioned; all
    DDL lives in `_onCreate` / `_onUpgrade` callbacks.
  - `EncryptionDatasource` – AES-256-CBC via `encrypt` package. Keys are
    generated once with `dart:math`'s `Random.secure()` and stored in the
    device's secure enclave via `flutter_secure_storage`.
  - `JsonStorageDatasource` – Reads/writes JSON files to the app documents
    directory for model manifests and feature flags.
- **Repository implementations**: Inject both a datasource and the encryption
  service; encrypt before writes, decrypt after reads.

### 3. Presentation Layer (`lib/presentation/`)

- **State management**: Riverpod 2 (`StateNotifierProvider`,
  `StateProvider`, `Provider`). All async work is done inside notifiers;
  the UI observes state objects.
- **Routing**: GoRouter with a top-level redirect that gates on onboarding
  completion stored in `SharedPreferences`.
- **Theming**: Four named themes: `lightTheme`, `darkTheme`,
  `highContrastTheme` (WCAG AAA), `sensoryFriendlyTheme` (reduced motion,
  muted colours). Theme mode is persisted.
- **Accessibility**: All interactive widgets include `Semantics` nodes.
  Touch targets meet the 44 × 44 dp minimum. Text scales between 0.85×
  and 2.0×.

---

## ML Pipeline

```
User input text
      │
      ▼
┌─────────────┐     ┌──────────────────┐
│  Sentiment   │────▶│  SentimentResult  │  shown as chip in UI
│  Analysis    │     └──────────────────┘
│ (DistilBERT) │
└─────────────┘

      │
      ▼
┌─────────────┐     ┌──────────────────┐
│  LLM Infer  │────▶│  Rewritten text   │  shown as assistant message
│ (Llama 3.2) │     └──────────────────┘
└─────────────┘

      │
      ▼
┌─────────────┐
│  Adaptive    │  Tracks patterns; adjusts prompt prefix
│  Learning    │
└─────────────┘
```

### LLM Inference

| Platform | Engine       | Model                     |
|----------|--------------|---------------------------|
| iOS      | llama.cpp    | Llama 3.2 3B Q4_K_M GGUF |
| Android  | ONNX Runtime | Llama 3.2 3B ONNX INT4   |

Current production code uses a **stub** (`StubLLMService`) that returns a
placeholder response. Integration with platform-specific native libraries
via Flutter's FFI / platform channels is the next step.

### Sentiment Analysis

DistilBERT fine-tuned on GoEmotions classifies text into 7 emotion labels.
The ONNX model is loaded via ONNX Runtime. Currently stubbed to return
`neutral` until the model file is bundled.

---

## Offline-First Design

1. **No network requirement**: all core features work without connectivity.
2. **Local-first writes**: messages are written to SQLite immediately.
3. **AES-256 encryption at rest**: every persisted string is encrypted before
   hitting the database.
4. **No telemetry**: `AnalyticsService` stores counts in memory only.

---

## Platform-Specific Implementations

- **iOS**: llama.cpp via Swift package / XCFramework.
- **Android**: ONNX Runtime for Android (`ort` AAR).
- Both platforms share the Dart domain and presentation layers 100%.
