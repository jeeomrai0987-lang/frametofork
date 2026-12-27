import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'crypto_service.dart';

/// Helper for JWT authentication across Farm2Fork endpoints.
class AuthService {
  static Future<F2fUser> requireUser(Session session, String token) async {
    final cleaned = token.replaceFirst(RegExp(r'^Bearer\s+', caseSensitive: false), '').trim();
    if (cleaned.isEmpty) {
      throw ApiException(message: 'Authentication required', statusCode: 401);
    }
    final userId = CryptoService.verifyJwt(session, cleaned);
    if (userId == null) {
      throw ApiException(message: 'Invalid or expired token', statusCode: 401);
    }
    final user = await F2fUser.db.findById(session, userId);
    if (user == null) {
      throw ApiException(message: 'Invalid session', statusCode: 401);
    }
    return user;
  }

  static UserDto toDto(F2fUser user) {
    return UserDto(
      id: user.id,
      name: user.name,
      email: user.email,
      role: user.role,
    );
  }
}
