import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';
import '../services/crypto_service.dart';
import '../services/seed_service.dart';

/// Authentication endpoint for Farm2Fork dashboard users.
class AuthEndpoint extends Endpoint {
  /// Authenticates a user by email/password and returns a 12h HS256 JWT.
  Future<AuthResponse> login(
    Session session,
    String email,
    String password,
  ) async {
    // Ensure demo data exists on first boot so freshly deployed instances work immediately.
    await SeedService.seedIfEmpty(session);

    final normalized = email.trim().toLowerCase();
    final user = await F2fUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(normalized),
    );
    final storedHash = user?.passwordHash;
    if (user == null ||
        storedHash == null ||
        !(await CryptoService.verifyPassword(password, storedHash))) {
      throw ApiException(
        message: 'Incorrect email or password',
        statusCode: 401,
      );
    }

    final token = CryptoService.signJwt(session, user.id!);
    return AuthResponse(token: token, user: AuthService.toDto(user));
  }

  /// Returns the currently authenticated user profile.
  Future<UserDto> me(Session session, String token) async {
    final user = await AuthService.requireUser(session, token);
    return AuthService.toDto(user);
  }
}
