# Roadmap

## MVP — Weeks 1–12

### Core Infrastructure ✅
- [x] Clean Architecture project scaffold
- [x] AES-256 encrypted SQLite storage
- [x] Riverpod state management
- [x] GoRouter navigation with onboarding gate
- [x] WCAG 2.1 AA accessible themes (light, dark, high-contrast, sensory-friendly)
- [x] CI/CD workflows (test, coverage, security scan, deploy)

### Core Features
- [ ] On-device LLM integration (llama.cpp iOS / ONNX Android)
- [ ] Llama 3.2 3B model download & validation UI
- [ ] DistilBERT sentiment analysis (ONNX)
- [ ] Communication rewriting (formal / empathetic / simplified styles)
- [ ] Conversation history with full-text search
- [ ] Local notifications for conversation reminders

### Quality
- [ ] 80%+ test coverage across all layers
- [ ] TalkBack / VoiceOver manual testing on real devices
- [ ] Performance benchmarks (latency, RAM, battery) documented

---

## Phase 2 — Weeks 13–26

### Advanced Communication Features
- [ ] Tone calibration slider (aggressive ↔ gentle)
- [ ] Template library for common difficult conversations
- [ ] Emotion coaching: explain *why* a rewrite helps
- [ ] Multi-turn context awareness in LLM prompts

### Personalisation
- [ ] Adaptive learning from user message history
- [ ] User-defined vocabulary and style preferences
- [ ] Pattern recognition dashboard (optional, privacy-opt-in)

### Internationalisation
- [ ] Complete i18n for EN and ES
- [ ] RTL layout support (Arabic, Hebrew)
- [ ] LLM prompt localisation

### Platform
- [ ] iPad / tablet layout (side-by-side conversation + input)
- [ ] macOS desktop build
- [ ] Keyboard-first navigation for desktop

---

## Phase 3 — Weeks 27+

### Scale & Polish
- [ ] Model update OTA (delta downloads, integrity verification)
- [ ] Key rotation UI with re-encryption progress indicator
- [ ] Conversation export (encrypted archive)
- [ ] Companion watchOS / Wear OS glance
- [ ] Voice input (on-device speech-to-text)
- [ ] Augmentative and Alternative Communication (AAC) symbol support

### Community
- [ ] Plugin API for third-party communication style packs
- [ ] Shared template library (opt-in, privacy-preserving)

---

## Versioning

This project follows [Semantic Versioning](https://semver.org/).  
See [CHANGELOG.md](../CHANGELOG.md) for release notes.
