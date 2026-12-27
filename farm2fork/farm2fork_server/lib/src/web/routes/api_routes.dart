import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../../services/ingest_service.dart';

/// REST health check endpoint at `GET /api/health`.
class HealthApiRoute extends Route {
  HealthApiRoute() : super(methods: {Method.get});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    return _jsonResponse(
      200,
      {'status': 'ok', 'service': 'Farm2Fork Serverpod API'},
    );
  }
}

/// REST IoT sensor ingestion endpoint at `POST /api/ingest`.
/// Accepts `x-device-key` header (or `apiKey` JSON field), compatible with
/// the existing Node.js `simulator/index.js` and ESP32/gateway clients.
class IngestApiRoute extends Route {
  IngestApiRoute() : super(methods: {Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    try {
      final rawBody = await request.readAsString();
      final decoded = jsonDecode(rawBody);
      if (decoded is! Map<String, dynamic>) {
        return _jsonResponse(400, {'message': 'JSON object body required'});
      }

      final deviceId = decoded['deviceId']?.toString() ?? '';
      final headerKey = request.headers['x-device-key']?.firstOrNull;
      final apiKey = (headerKey != null && headerKey.isNotEmpty)
          ? headerKey
          : (decoded['apiKey']?.toString() ?? '');

      final temperature = _toDouble(decoded['temperature']);
      final humidity = _toDouble(decoded['humidity']);
      final ethylene = _toDouble(decoded['ethylene']);
      if (temperature == null || humidity == null || ethylene == null) {
        return _jsonResponse(
          400,
          {'message': 'temperature, humidity and ethylene must be numbers'},
        );
      }

      final latitude = _toOptionalDouble(decoded['latitude']);
      final longitude = _toOptionalDouble(decoded['longitude']);
      DateTime? recordedAt;
      if (decoded['recordedAt'] != null) {
        recordedAt = DateTime.tryParse(decoded['recordedAt'].toString());
        if (recordedAt == null) {
          return _jsonResponse(
            400,
            {'message': 'Invalid recordedAt timestamp'},
          );
        }
      }

      final result = await IngestService.ingest(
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

      return _jsonResponse(201, {
        'message': result.message,
        'readingId': result.readingId,
        'ledgerHash': result.ledgerHash,
      });
    } on ApiException catch (e) {
      return _jsonResponse(e.statusCode, {'message': e.message});
    } catch (e, stack) {
      session.log('REST ingest failed: $e', level: LogLevel.error, stackTrace: stack);
      return _jsonResponse(
        500,
        {'message': 'Ingestion failed', 'detail': e.toString()},
      );
    }
  }
}

double? _toDouble(dynamic value) {
  if (value is num) {
    final d = value.toDouble();
    return d.isFinite ? d : null;
  }
  if (value is String) {
    final d = double.tryParse(value);
    return (d != null && d.isFinite) ? d : null;
  }
  return null;
}

double? _toOptionalDouble(dynamic value) {
  if (value == null) return null;
  return _toDouble(value);
}

Response _jsonResponse(int statusCode, Map<String, dynamic> body) {
  return Response(
    statusCode,
    body: Body.fromString(
      jsonEncode(body),
      mimeType: MimeType.json,
    ),
  );
}
