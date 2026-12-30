# Contributing Guide

Thank you for helping improve Lost in Translation! 🎉

---

## Development Setup

### Prerequisites

| Tool | Minimum version |
|---|---|
| Flutter | stable channel (≥ 3.0) |
| Dart | ≥ 3.0 |
| Xcode | ≥ 15 (iOS builds) |
| Android Studio / SDK | API 24+ target |

### Getting Started

```bash
# 1. Fork and clone the repository
git clone https://github.com/your-org/lost-in-translation.git
cd lost-in-translation

# 2. Install dependencies
flutter pub get

# 3. Generate code (freezed, json_serializable, riverpod_generator, mockito)
dart run build_runner build --delete-conflicting-outputs

# 4. Copy environment file
cp .env.example .env

# 5. Run the app
flutter run
```

---

## Code Style

- Follow the [Effective Dart](https://dart.dev/guides/language/effective-dart)
  style guide.
- Run `dart format .` before committing.
- Run `flutter analyze` and fix all warnings/errors before opening a PR.
- Use `flutter_lints` rules (configured in `analysis_options.yaml`).
- Every public symbol must have a doc comment (`///`).
- Avoid `// ignore:` directives unless absolutely necessary; explain why.

---

## Architecture Guidelines

- Keep the **domain layer** free of Flutter imports. Pure Dart only.
- Use `freezed` for all entities and data models.
- Place business logic in **use cases**, not in providers or widgets.
- Providers should be thin – they delegate to use cases or services.
- Never make network calls; the app is strictly offline-first.

---

## Testing Requirements

All PRs must maintain **≥ 80% line coverage**.

```bash
# Run all tests with coverage
flutter test --coverage

# View report (requires lcov)
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

| Test type | Location | Framework |
|---|---|---|
| Unit tests | `test/unit/` | `flutter_test` + `mockito` |
| Widget tests | `test/widget/` | `flutter_test` |
| Integration tests | `test/integration/` | `integration_test` |

---

## PR Process

1. **Branch naming**: `feat/short-description`, `fix/short-description`,
   `chore/short-description`.
2. **Small PRs**: Prefer focused PRs over large, sprawling changes.
3. **Checklist before opening PR**:
   - [ ] `dart format .` has been run
   - [ ] `flutter analyze` passes with no warnings
   - [ ] All new code is covered by tests
   - [ ] Coverage is ≥ 80%
   - [ ] Accessibility: new widgets have `Semantics` nodes
   - [ ] No secrets or PII in the diff
4. **Description**: Explain *what* changed and *why*. Reference the issue
   number (e.g. `Closes #42`).
5. **Review**: At least one approval from a maintainer is required to merge.

---

## Issue Templates

Use the templates in `.github/ISSUE_TEMPLATE/`:

- **Bug report**: for reproducible defects.
- **Feature request**: for new capabilities.
- **Security vulnerability**: for security findings (read the private
  disclosure instructions in that template first).

---

## Commit Message Format

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <short description>

[optional body]

Co-authored-by: ...
```

Types: `feat`, `fix`, `chore`, `docs`, `test`, `refactor`, `perf`, `ci`.

---

## Code of Conduct

Be kind, inclusive, and constructive. We follow the
[Contributor Covenant](https://www.contributor-covenant.org/) Code of Conduct.
