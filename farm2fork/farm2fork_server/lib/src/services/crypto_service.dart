import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart';
import 'package:serverpod/serverpod.dart';

/// Cryptographic utilities for Farm2Fork:
/// - SHA-256 hashing & random API key generation
/// - AES-256-GCM encryption for sensor payloads
/// - PBKDF2-HMAC-SHA256 salted password hashing
/// - HS256 JWT signing & verification
class CryptoService {
  static final _aesGcm = AesGcm.with256bits();
  static final _pbkdf2 = Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: 100000,
    bits: 256,
  );
  static final _secureRandom = Random.secure();

  static String sha256Hex(String value) {
    return crypto.sha256.convert(utf8.encode(value)).toString();
  }

  static String randomHex(int byteLength) {
    final bytes = List<int>.generate(
      byteLength,
      (_) => _secureRandom.nextInt(256),
    );
    return _bytesToHex(bytes);
  }

  static bool constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  static List<int> _encryptionKeyBytes(Session session) {
    final raw =
        session.passwords['encryptionKey'] ??
        Platform.environment['ENCRYPTION_KEY'];
    if (raw != null && raw.isNotEmpty) {
      final bytes = utf8.encode(raw);
      if (bytes.length == 32) return bytes;
      return crypto.sha256.convert(bytes).bytes;
    }
    // Derive a stable deployment-specific 32-byte key from serviceSecret if no
    // explicit ENCRYPTION_KEY is configured yet.
    final fallbackSeed =
        session.passwords['serviceSecret'] ?? 'farm2fork-dev-encryption-seed';
    return crypto.sha256.convert(utf8.encode('enc:$fallbackSeed')).bytes;
  }

  static List<int> _jwtSecretBytes(Session session) {
    final raw =
        session.passwords['jwtSecret'] ?? Platform.environment['JWT_SECRET'];
    if (raw != null && raw.isNotEmpty) return utf8.encode(raw);
    final fallbackSeed =
        session.passwords['serviceSecret'] ?? 'farm2fork-dev-jwt-seed';
    return crypto.sha256.convert(utf8.encode('jwt:$fallbackSeed')).bytes;
  }

  /// Encrypts [data] as JSON using AES-256-GCM.
  /// Format: `ivHex:authTagHex:cipherTextHex` (compatible with MERN prototype).
  static Future<String> encryptJson(
    Session session,
    Map<String, dynamic> data,
  ) async {
    final secretKey = SecretKey(_encryptionKeyBytes(session));
    final nonce = List<int>.generate(12, (_) => _secureRandom.nextInt(256));
    final plainBytes = utf8.encode(jsonEncode(data));
    final secretBox = await _aesGcm.encrypt(
      plainBytes,
      secretKey: secretKey,
      nonce: nonce,
    );
    return [
      _bytesToHex(secretBox.nonce),
      _bytesToHex(secretBox.mac.bytes),
      _bytesToHex(secretBox.cipherText),
    ].join(':');
  }

  /// Hashes a password with PBKDF2-HMAC-SHA256 and a random 16-byte salt.
  /// Format: `saltHex:derivedKeyHex`.
  static Future<String> hashPassword(String password) async {
    final salt = List<int>.generate(16, (_) => _secureRandom.nextInt(256));
    final secretKey = await _pbkdf2.deriveKey(
      secretKey: SecretKey(utf8.encode(password)),
      nonce: salt,
    );
    final hashBytes = await secretKey.extractBytes();
    return '${_bytesToHex(salt)}:${_bytesToHex(hashBytes)}';
  }

  static Future<bool> verifyPassword(String password, String stored) async {
    final parts = stored.split(':');
    if (parts.length != 2) return false;
    final salt = _hexToBytes(parts[0]);
    final expectedHex = parts[1];
    final secretKey = await _pbkdf2.deriveKey(
      secretKey: SecretKey(utf8.encode(password)),
      nonce: salt,
    );
    final actualHex = _bytesToHex(await secretKey.extractBytes());
    return constantTimeEquals(actualHex, expectedHex);
  }

  /// Creates an HS256 JWT containing the user's [userId] with a 12h expiry.
  static String signJwt(Session session, int userId) {
    final nowSeconds = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
    final header = _base64UrlJson({'alg': 'HS256', 'typ': 'JWT'});
    final payload = _base64UrlJson({
      'id': userId,
      'iat': nowSeconds,
      'exp': nowSeconds + 12 * 3600,
    });
    final signingInput = '$header.$payload';
    final mac = crypto.Hmac(crypto.sha256, _jwtSecretBytes(session))
        .convert(utf8.encode(signingInput));
    final signature = base64UrlEncode(mac.bytes).replaceAll('=', '');
    return '$signingInput.$signature';
  }

  /// Verifies an HS256 JWT and returns the `id` claim if valid, else null.
  static int? verifyJwt(Session session, String token) {
    final parts = token.trim().split('.');
    if (parts.length != 3) return null;
    final signingInput = '${parts[0]}.${parts[1]}';
    final mac = crypto.Hmac(crypto.sha256, _jwtSecretBytes(session))
        .convert(utf8.encode(signingInput));
    final expectedSig = base64UrlEncode(mac.bytes).replaceAll('=', '');
    if (!constantTimeEquals(parts[2], expectedSig)) return null;
    try {
      final decoded = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      );
      if (decoded is! Map<String, dynamic>) return null;
      final exp = decoded['exp'];
      final id = decoded['id'];
      if (exp is! int || id is! int) return null;
      final nowSeconds = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
      if (exp <= nowSeconds) return null;
      return id;
    } catch (_) {
      return null;
    }
  }

  static String _base64UrlJson(Map<String, dynamic> map) {
    return base64UrlEncode(utf8.encode(jsonEncode(map))).replaceAll('=', '');
  }

  static String _bytesToHex(List<int> bytes) {
    final buffer = StringBuffer();
    for (final b in bytes) {
      buffer.write(b.toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }

  static List<int> _hexToBytes(String hex) {
    final result = <int>[];
    for (var i = 0; i < hex.length; i += 2) {
      result.add(int.parse(hex.substring(i, i + 2), radix: 16));
    }
    return result;
  }
}
