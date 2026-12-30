# Privacy Policy

## TL;DR

> **Everything stays on your device. Always.**

---

## 1. Data We Collect

**None.** Lost in Translation does not collect, transmit, or store any user
data on external servers. There is no backend, no analytics pipeline, and no
third-party SDKs that phone home.

All data lives exclusively in your device's local storage.

---

## 2. What Is Stored Locally

| Data type | Where | Encrypted? |
|---|---|---|
| Conversation messages | SQLite (`human_comm.db`) | ✅ AES-256-CBC |
| Conversation metadata | SQLite | ✅ AES-256-CBC |
| User preferences | `SharedPreferences` | ❌ (non-sensitive) |
| Encryption key | Device secure enclave | ✅ OS-managed |
| LLM model weights | App documents directory | ❌ (public weights) |

---

## 3. Encryption Approach

- **Algorithm**: AES-256-CBC with a random IV per record.
- **Key management**: A 256-bit key is generated on first launch using
  `dart:math`'s `Random.secure()` (CSPRNG). The key is stored in the
  device's trusted execution environment via `flutter_secure_storage`
  (Keychain on iOS, EncryptedSharedPreferences on Android).
- **Key rotation**: The `EncryptionDatasource.rotateKey()` method can be
  called to generate and store a new key. Callers must re-encrypt all
  existing data after rotation.
- **No plaintext at rest**: Every user-generated string is encrypted before
  being written to SQLite.

---

## 4. Third-Party Services

| Service | Used for | Data shared |
|---|---|---|
| None | — | None |

The app does **not** use Firebase, Amplitude, Sentry, Crashlytics, or any
other third-party analytics or crash-reporting service.

---

## 5. GDPR Compliance

Because no personal data is transmitted to any server, the app is inherently
compliant with the data minimisation principle of GDPR (Article 5(1)(c)).

**Right to erasure (Article 17)**: Users can delete all their data from
*Settings → Delete all data*. This deletes the SQLite database, clears
`SharedPreferences`, and removes the encryption key from the secure enclave.

---

## 6. Children's Privacy

The app does not target children under 13 and does not knowingly collect
any information from children.

---

## 7. Data Deletion Process

1. Open the app.
2. Navigate to **Settings**.
3. Tap **Delete all data**.
4. Confirm the deletion prompt.

All SQLite records, cached files, preferences, and the encryption key are
permanently deleted. This action cannot be undone.

---

## 8. Changes to This Policy

If the privacy approach changes in a future release, we will update this
document and note the change in `CHANGELOG.md`. The app version badge in
`README.md` links to the corresponding release notes.

---

## 9. Contact

If you have privacy-related questions or concerns, open an issue using the
**Security Vulnerability** template and select "Low" severity, or email
`privacy@your-org.example.com` (replace with real address).
