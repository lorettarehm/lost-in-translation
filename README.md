# Lost in Translation

[![CI](https://github.com/your-org/lost-in-translation/actions/workflows/ci.yml/badge.svg)](https://github.com/your-org/lost-in-translation/actions/workflows/ci.yml)
[![Coverage](https://codecov.io/gh/your-org/lost-in-translation/branch/main/graph/badge.svg)](https://codecov.io/gh/your-org/lost-in-translation)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-0.1.0-blue)](CHANGELOG.md)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)

> An **offline-first**, privacy-focused mobile app that uses on-device LLM inference to help people communicate more clearly and with greater empathy.

## Overview

Lost in Translation is a production-ready Flutter application that provides on-device AI-powered communication assistance. All processing happens locally — no data ever leaves your device.

---

## Features

- 🤖 **On-device LLM (stub today)** — Llama 3.2 3B integration scaffolding is present, with a local stub response until model runtime wiring lands
- 💬 **Sentiment & Emotion Analysis (stub today)** — DistilBERT integration scaffolding is present, currently returning stubbed on-device results
- 🔒 **AES-256 Encryption** — all stored data encrypted at rest
- ♿ **Accessibility-First** — WCAG 2.1 AA, high-contrast & sensory-friendly themes
- 📵 **Offline-First** — fully functional without network connectivity
- 🌍 **Multilingual** — English and Spanish (extensible)
- 🔋 **Performance Budgets** — < 3 GB RAM, < 5% battery/hr, < 3 s inference

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter 3.x / Dart 3 |
| State Management | Riverpod 2 |
| Navigation | GoRouter |
| Local Database | SQLite (sqflite) |
| Encryption | AES-256-GCM (encrypt + flutter_secure_storage) |
| LLM Inference | llama.cpp (iOS) / ONNX Runtime (Android) |
| Sentiment Analysis | DistilBERT via ONNX |
| Code Generation | freezed, json_serializable, riverpod_generator |
| Testing | flutter_test, mockito, integration_test |
| CI/CD | GitHub Actions |

---

## Architecture

The project follows **Clean Architecture** with three layers:

```
Presentation  →  Domain  →  Data
(Flutter/Riverpod)  (Pure Dart)  (SQLite + AES-256)

ML Layer: LLM inference + DistilBERT sentiment
Services: Battery, Memory, Performance, Analytics (local-only)
```

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for full details.

---

## Getting Started

### Prerequisites

- Flutter stable channel (≥ 3.0)
- Dart ≥ 3.0

### Install & Run

```bash
git clone https://github.com/your-org/lost-in-translation.git
cd lost-in-translation

flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

### Generate Code

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## Testing

```bash
# Unit + widget tests
flutter test

# With coverage report
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html

# Integration tests
flutter test integration_test/
```

Coverage minimum: **80%**

---

## Performance Benchmarks

| Metric | Target | Status |
|---|---|---|
| LLM inference latency (p95) | < 3 000 ms | Stub (pending model) |
| Peak RAM | < 3 072 MB | Stub (pending model) |
| Battery drain | < 5 %/hr | Stub (pending hardware) |
| App startup | < 2 000 ms | ✅ |
| Frame rate | 60 fps | ✅ |

---

## Accessibility

- WCAG 2.1 Level AA compliant colour palettes
- Screen reader support (TalkBack / VoiceOver)
- Minimum 44 × 44 dp touch targets
- High-contrast and sensory-friendly themes
- Text scaling up to 200%

See [docs/ACCESSIBILITY.md](docs/ACCESSIBILITY.md) for full details.

---

## Privacy & Security

- **Zero telemetry** — no analytics, no crash reporting, no remote logging
- **AES-256-GCM** authenticated encryption for all stored data
- **Hardware-backed key storage** (Keychain / Android Keystore)
- **GDPR-compliant** data deletion via Settings

See [docs/PRIVACY.md](docs/PRIVACY.md) for full policy.

---

## Contributing

See [docs/CONTRIBUTING.md](docs/CONTRIBUTING.md) for setup, code style, testing requirements, and the PR process.

---

## Roadmap

See [docs/ROADMAP.md](docs/ROADMAP.md) for the planned feature timeline.

---

## License

This project is licensed under the MIT License — see [LICENSE](LICENSE) for details.

---

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for version history.

---

*Ever felt what you said is not what others hear? We're working on that.* 💬
