// Copyright 2024 Lost In Translation Contributors
// SPDX-License-Identifier: MIT

import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:encrypt/encrypt.dart' as enc;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/utils/logger.dart';

/// Provides AES-256-GCM authenticated encryption and decryption backed by
/// [flutter_secure_storage] for key persistence.
///
/// On first use a random 256-bit key is generated and stored securely.
/// Subsequent launches retrieve the same key for transparent decryption.
/// AES-GCM provides both confidentiality and integrity (AEAD), so tampered
/// ciphertexts are rejected automatically on decryption.
class EncryptionDatasource {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );

  enc.Key? _cachedKey;

  // -------------------------------------------------------------------------
  // Key management
  // -------------------------------------------------------------------------

  /// Returns the AES key, generating and persisting it if not yet stored.
  Future<enc.Key> _getOrCreateKey() async {
    if (_cachedKey != null) return _cachedKey!;

    try {
      final stored = await _storage.read(key: EncryptionConstants.storageKeyAlias);
      if (stored != null) {
        _cachedKey = enc.Key(base64.decode(stored));
        return _cachedKey!;
      }

      // Generate a new 256-bit key.
      final keyBytes = _secureRandomBytes(32);
      final keyB64 = base64.encode(keyBytes);
      await _storage.write(
        key: EncryptionConstants.storageKeyAlias,
        value: keyB64,
      );
      _cachedKey = enc.Key(keyBytes);
      AppLogger.instance.i('New AES-256 key generated and stored securely');
      return _cachedKey!;
    } catch (e) {
      throw EncryptionException('Failed to retrieve or create encryption key', e);
    }
  }

  /// Rotates the encryption key. All callers must re-encrypt existing data.
  Future<void> rotateKey() async {
    try {
      _cachedKey = null;
      await _storage.delete(key: EncryptionConstants.storageKeyAlias);
      await _getOrCreateKey();
      AppLogger.instance.i('AES key rotated successfully');
    } catch (e) {
      throw EncryptionException('Key rotation failed', e);
    }
  }

  // -------------------------------------------------------------------------
  // Encrypt / Decrypt
  // -------------------------------------------------------------------------

  /// Encrypts [plainText] with AES-256-GCM and returns a base64-encoded
  /// "<nonce>:<ciphertext+tag>" string. The GCM authentication tag is embedded
  /// in the ciphertext output, providing integrity protection.
  Future<String> encrypt(String plainText) async {
    try {
      final key = await _getOrCreateKey();
      final nonce = enc.IV(_secureRandomBytes(EncryptionConstants.ivLength));
      final encrypter =
          enc.Encrypter(enc.AES(key, mode: enc.AESMode.gcm, padding: null));
      final encrypted = encrypter.encrypt(plainText, iv: nonce);
      final combined = '${base64.encode(nonce.bytes)}:${encrypted.base64}';
      return combined;
    } catch (e) {
      throw EncryptionException('Encryption failed', e);
    }
  }

  /// Decrypts a value produced by [encrypt].
  ///
  /// Throws [EncryptionException] if the ciphertext has been tampered with
  /// (GCM authentication tag verification failure).
  Future<String> decrypt(String cipherText) async {
    try {
      final parts = cipherText.split(':');
      if (parts.length != 2) {
        throw EncryptionException('Invalid ciphertext format');
      }
      final key = await _getOrCreateKey();
      final nonce = enc.IV(base64.decode(parts[0]));
      final encrypter =
          enc.Encrypter(enc.AES(key, mode: enc.AESMode.gcm, padding: null));
      return encrypter.decrypt64(parts[1], iv: nonce);
    } catch (e) {
      if (e is EncryptionException) rethrow;
      throw EncryptionException('Decryption failed', e);
    }
  }

  // -------------------------------------------------------------------------
  // Helpers
  // -------------------------------------------------------------------------

  Uint8List _secureRandomBytes(int length) {
    final rng = Random.secure();
    return Uint8List.fromList(
      List<int>.generate(length, (_) => rng.nextInt(256)),
    );
  }
}
