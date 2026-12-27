import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/ingest_service.dart';

/// Sensor ingestion endpoint authenticated by per-device API key.
class IngestEndpoint extends Endpoint {
  Future<IngestResult> submitReading(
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
    return IngestService.ingest(
      session,
      deviceId: deviceId,
      apiKey: apiKey,
      temperature: temperature,
      humidity: humidity,
      ethylene: ethylene,
      latitude: latitude,
      longitude: longitude,
      recordedAt: recordedAt,
    );
  }
}
