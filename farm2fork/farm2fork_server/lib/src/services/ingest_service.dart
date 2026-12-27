import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'crypto_service.dart';
import 'ledger_service.dart';

/// Shared sensor ingestion pipeline used by both Serverpod RPC and REST routes.
class IngestService {
  static Future<IngestResult> ingest(
    Session session, {
    required String deviceId,
    required String apiKey,
    required double temperature,
    required double humidity,
    required double ethylene,
    double? latitude,
    double? longitude,
    DateTime? recordedAt,
  }) async {
    if (deviceId.trim().isEmpty || apiKey.trim().isEmpty) {
      throw ApiException(
        message: 'Device credentials required',
        statusCode: 401,
      );
    }

    final device = await Device.db.findFirstRow(
      session,
      where: (t) => t.deviceId.equals(deviceId.trim()),
    );
    final suppliedHash = CryptoService.sha256Hex(apiKey);
    final storedHash = device?.apiKeyHash;
    if (device == null ||
        storedHash == null ||
        !CryptoService.constantTimeEquals(suppliedHash, storedHash)) {
      throw ApiException(
        message: 'Invalid device credentials',
        statusCode: 401,
      );
    }

    if (!temperature.isFinite || !humidity.isFinite || !ethylene.isFinite) {
      throw ApiException(
        message: 'temperature, humidity and ethylene must be finite numbers',
        statusCode: 400,
      );
    }
    if (humidity < 0 || humidity > 100) {
      throw ApiException(
        message: 'humidity must be between 0 and 100',
        statusCode: 400,
      );
    }

    final now = DateTime.now().toUtc();
    final timestamp = (recordedAt ?? now).toUtc();
    final payload = <String, dynamic>{
      'deviceId': device.deviceId,
      'temperature': temperature,
      'humidity': humidity,
      'ethylene': ethylene,
      'latitude': latitude,
      'longitude': longitude,
      'recordedAt': timestamp.toIso8601String(),
    };
    final encrypted = await CryptoService.encryptJson(session, payload);
    final isAlert =
        temperature > 8 || temperature < 0 || humidity > 90 || ethylene > 5;

    final inserted = await Reading.db.insertRow(
      session,
      Reading(
        deviceId: device.deviceId,
        temperature: temperature,
        humidity: humidity,
        ethylene: ethylene,
        latitude: latitude,
        longitude: longitude,
        recordedAt: timestamp,
        receivedAt: now,
        alert: isAlert,
        encryptedPayload: encrypted,
      ),
    );

    final ledgerEntry = await LedgerService.appendLedger(session, inserted);
    inserted.ledgerHash = ledgerEntry.hash;
    await Reading.db.updateRow(session, inserted);

    device.status = 'online';
    device.lastSeen = now;
    await Device.db.updateRow(session, device);

    return IngestResult(
      message: 'Reading secured and recorded',
      readingId: inserted.id!,
      ledgerHash: ledgerEntry.hash,
    );
  }
}
