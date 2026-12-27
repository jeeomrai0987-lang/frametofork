import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';
import '../services/crypto_service.dart';

/// IoT device management endpoint.
class DeviceEndpoint extends Endpoint {
  /// Lists all registered IoT sensor nodes.
  Future<List<Device>> list(Session session, String token) async {
    await AuthService.requireUser(session, token);
    return Device.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Registers a new IoT device and returns its plaintext API key once.
  Future<DeviceCreateResult> create(
    Session session,
    String token, {
    required String deviceId,
    required String name,
    String? location,
  }) async {
    await AuthService.requireUser(session, token);

    final trimmedId = deviceId.trim();
    final trimmedName = name.trim();
    if (trimmedId.isEmpty || trimmedName.isEmpty) {
      throw ApiException(
        message: 'deviceId and name are required',
        statusCode: 400,
      );
    }

    final existing = await Device.db.findFirstRow(
      session,
      where: (t) => t.deviceId.equals(trimmedId),
    );
    if (existing != null) {
      throw ApiException(
        message: 'Device ID already exists',
        statusCode: 400,
      );
    }

    final apiKey = CryptoService.randomHex(24);
    final device = await Device.db.insertRow(
      session,
      Device(
        deviceId: trimmedId,
        name: trimmedName,
        location: (location != null && location.trim().isNotEmpty)
            ? location.trim()
            : 'Unspecified',
        apiKeyHash: CryptoService.sha256Hex(apiKey),
        status: 'offline',
        battery: 100,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    return DeviceCreateResult(device: device, apiKey: apiKey);
  }
}
