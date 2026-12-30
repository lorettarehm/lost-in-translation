# Design Decisions

This document records the key architectural and technical choices made during
the design of Lost in Translation, along with the reasoning behind each.

---

## 1. Why Offline-First?

**Decision**: The app functions fully without any network connectivity.

**Rationale**:
- Communication difficulties are often highest-stakes situations (healthcare,
  emergency, unfamiliar environments) where connectivity may be unreliable.
- Removes the privacy risk of transmitting sensitive conversations to a server.
- Eliminates latency introduced by round-trips to a remote API.
- Enables the app to work in airplane mode, rural areas, and
  privacy-sensitive contexts (hospitals, legal settings).

**Trade-off**: Model updates require an explicit download step rather than
being transparent to the user.

---

## 2. LLM Model Selection: Llama 3.2 3B

**Decision**: Use Meta's Llama 3.2 3B model (Q4_K_M quantisation).

**Rationale**:
- 3B parameters fits within a 3 GB RAM budget on mid-range phones.
- Q4_K_M quantisation reduces the on-disk footprint to ~2 GB while
  preserving most of the model's capabilities for short conversational tasks.
- Llama 3.2 has a permissive community licence for personal/research use.
- Strong multilingual capability compared to similarly sized alternatives.

**Alternatives considered**:
- **Phi-3 Mini (3.8B)**: Competitive quality but slightly larger.
- **Gemma 2B**: Good quality, but less multilingual coverage.
- **GPT-4 API**: Rejects offline-first requirement.

---

## 3. Platform-Specific Inference: llama.cpp vs ONNX

**Decision**:
- **iOS**: llama.cpp (via Swift Package / XCFramework), targeting the Apple
  Neural Engine (ANE) and Metal GPU acceleration.
- **Android**: ONNX Runtime for Android with NNAPI delegation for NPU/GPU
  acceleration.

**Rationale**:
- llama.cpp has mature Metal support for Apple Silicon; ANE gives the best
  performance/watt on iOS.
- ONNX Runtime is the most widely adopted ML inference runtime on Android,
  with broad hardware support and active maintenance.
- A single Dart `LLMService` interface abstracts both backends; the Dart/
  Flutter layer never knows which engine is running.

---

## 4. State Management: Riverpod 2

**Decision**: Use `flutter_riverpod` with `StateNotifierProvider` for complex
state and `Provider` for services and use cases.

**Rationale**:
- Compile-safe providers (no `context.watch` type errors at runtime).
- Easy testability: `ProviderContainer` with override list in unit tests.
- `riverpod_generator` reduces boilerplate for `@riverpod` annotated classes.
- Better than BLoC for this app size (less ceremony) while avoiding the
  limitations of `setState` or `ChangeNotifier`.

**Alternatives considered**:
- **BLoC**: More boilerplate for no significant benefit at this scale.
- **GetX**: Non-standard patterns, harder to test.
- **MobX**: Code generation overhead; less idiomatic in the Flutter ecosystem.

---

## 5. Database: SQLite (sqflite)

**Decision**: Use SQLite via the `sqflite` package for all structured data.

**Rationale**:
- SQLite is available on every supported platform with no native dependencies.
- ACID transactions guarantee data integrity even on unexpected termination.
- `sqflite` is the most mature Flutter SQLite wrapper with extensive
  documentation and community support.
- Schema versioning (`onUpgrade`) enables non-destructive migrations.

**Alternatives considered**:
- **Hive / Isar**: Faster for key-value access, but lack SQL querying and
  migration tooling.
- **Drift (formerly Moor)**: Excellent but adds significant code-generation
  complexity; overkill for the current schema.

---

## 6. Encryption: AES-256-CBC

**Decision**: All user-generated strings are AES-256-CBC encrypted with a
per-record random IV before being written to SQLite.

**Rationale**:
- AES-256 is the industry standard for symmetric encryption.
- CBC mode with a fresh IV per record prevents pattern analysis.
- `flutter_secure_storage` uses the device's hardware-backed key store
  (Android Keystore / iOS Secure Enclave), so the key cannot be extracted
  even on a rooted device without additional exploitation.

**Alternatives considered**:
- **AES-GCM**: Would also provide authentication; considered for v2.
- **libsodium**: Provides secretbox (XSalsa20-Poly1305); excellent but adds
  native dependency complexity for initial release.

---

## 7. Clean Architecture

**Decision**: Strict three-layer Clean Architecture (presentation → domain
→ data).

**Rationale**:
- The domain layer contains only pure Dart, making it testable without any
  Flutter or platform dependencies.
- Repository interfaces enable swapping data sources (e.g. replacing SQLite
  with an encrypted file store) without touching the domain or UI.
- Use cases enforce single responsibility and make the business logic explicit
  and documentable.
