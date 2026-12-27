/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:farm2fork_client/src/protocol/auth_response.dart' as _ieafacea;
import 'package:farm2fork_client/src/protocol/dashboard_summary.dart'
    as _i1pr7kjr;
import 'package:farm2fork_client/src/protocol/device.dart' as _iikc2hiw;
import 'package:farm2fork_client/src/protocol/device_create_result.dart'
    as _igfh5jql;
import 'package:farm2fork_client/src/protocol/greetings/greeting.dart'
    as _irbn04lu;
import 'package:farm2fork_client/src/protocol/ingest_result.dart' as _i1u0h05n;
import 'package:farm2fork_client/src/protocol/ledger_entry.dart' as _is4xu1kp;
import 'package:farm2fork_client/src/protocol/ledger_verification.dart'
    as _i07pnzqh;
import 'package:farm2fork_client/src/protocol/reading.dart' as _ixejwsqw;
import 'package:farm2fork_client/src/protocol/seed_result.dart' as _i2euhoem;
import 'package:farm2fork_client/src/protocol/user_dto.dart' as _iid3pedo;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Authentication endpoint for Farm2Fork dashboard users.
/// {@category Endpoint}
class EndpointAuth extends _isc.EndpointRef {
  EndpointAuth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auth';

  /// Authenticates a user by email/password and returns a 12h HS256 JWT.
  _ida.Future<_ieafacea.AuthResponse> login(
    String email,
    String password,
  ) => caller.callServerEndpoint<_ieafacea.AuthResponse>(
    'auth',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Returns the currently authenticated user profile.
  _ida.Future<_iid3pedo.UserDto> me(String token) =>
      caller.callServerEndpoint<_iid3pedo.UserDto>(
        'auth',
        'me',
        {'token': token},
      );
}

/// Dashboard aggregation endpoint.
/// {@category Endpoint}
class EndpointDashboard extends _isc.EndpointRef {
  EndpointDashboard(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dashboard';

  /// Returns counts, device list, and latest sensor reading for the overview screen.
  _ida.Future<_i1pr7kjr.DashboardSummary> summary(String token) =>
      caller.callServerEndpoint<_i1pr7kjr.DashboardSummary>(
        'dashboard',
        'summary',
        {'token': token},
      );
}

/// IoT device management endpoint.
/// {@category Endpoint}
class EndpointDevice extends _isc.EndpointRef {
  EndpointDevice(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'device';

  /// Lists all registered IoT sensor nodes.
  _ida.Future<List<_iikc2hiw.Device>> list(String token) =>
      caller.callServerEndpoint<List<_iikc2hiw.Device>>(
        'device',
        'list',
        {'token': token},
      );

  /// Registers a new IoT device and returns its plaintext API key once.
  _ida.Future<_igfh5jql.DeviceCreateResult> create(
    String token, {
    required String deviceId,
    required String name,
    String? location,
  }) => caller.callServerEndpoint<_igfh5jql.DeviceCreateResult>(
    'device',
    'create',
    {
      'token': token,
      'deviceId': deviceId,
      'name': name,
      'location': location,
    },
  );
}

/// Sensor ingestion endpoint authenticated by per-device API key.
/// {@category Endpoint}
class EndpointIngest extends _isc.EndpointRef {
  EndpointIngest(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ingest';

  _ida.Future<_i1u0h05n.IngestResult> submitReading({
    required String deviceId,
    required String apiKey,
    required double temperature,
    required double humidity,
    required double ethylene,
    double? latitude,
    double? longitude,
    DateTime? recordedAt,
  }) => caller.callServerEndpoint<_i1u0h05n.IngestResult>(
    'ingest',
    'submitReading',
    {
      'deviceId': deviceId,
      'apiKey': apiKey,
      'temperature': temperature,
      'humidity': humidity,
      'ethylene': ethylene,
      'latitude': latitude,
      'longitude': longitude,
      'recordedAt': recordedAt,
    },
  );
}

/// Immutable SHA-256 hash-chain ledger endpoint.
/// {@category Endpoint}
class EndpointLedger extends _isc.EndpointRef {
  EndpointLedger(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ledger';

  _ida.Future<List<_is4xu1kp.LedgerEntry>> list(
    String token, {
    required int limit,
  }) => caller.callServerEndpoint<List<_is4xu1kp.LedgerEntry>>(
    'ledger',
    'list',
    {
      'token': token,
      'limit': limit,
    },
  );

  _ida.Future<_i07pnzqh.LedgerVerification> verify(String token) =>
      caller.callServerEndpoint<_i07pnzqh.LedgerVerification>(
        'ledger',
        'verify',
        {'token': token},
      );
}

/// Sensor readings query endpoint.
/// {@category Endpoint}
class EndpointReading extends _isc.EndpointRef {
  EndpointReading(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'reading';

  _ida.Future<List<_ixejwsqw.Reading>> list(
    String token, {
    String? deviceId,
    required int limit,
  }) => caller.callServerEndpoint<List<_ixejwsqw.Reading>>(
    'reading',
    'list',
    {
      'token': token,
      'deviceId': deviceId,
      'limit': limit,
    },
  );
}

/// Safe idempotent demo initializer endpoint.
/// {@category Endpoint}
class EndpointSeed extends _isc.EndpointRef {
  EndpointSeed(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'seed';

  /// Initializes demo admin user, device, and 12 readings if DB is empty.
  _ida.Future<_i2euhoem.SeedResult> initializeDemo() =>
      caller.callServerEndpoint<_i2euhoem.SeedResult>(
        'seed',
        'initializeDemo',
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_irbn04lu.Greeting> hello(String name) =>
      caller.callServerEndpoint<_irbn04lu.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointAuth auth = EndpointAuth(this);

  late final EndpointDashboard dashboard = EndpointDashboard(this);

  late final EndpointDevice device = EndpointDevice(this);

  late final EndpointIngest ingest = EndpointIngest(this);

  late final EndpointLedger ledger = EndpointLedger(this);

  late final EndpointReading reading = EndpointReading(this);

  late final EndpointSeed seed = EndpointSeed(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'auth': auth,
    'dashboard': dashboard,
    'device': device,
    'ingest': ingest,
    'ledger': ledger,
    'reading': reading,
    'seed': seed,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
