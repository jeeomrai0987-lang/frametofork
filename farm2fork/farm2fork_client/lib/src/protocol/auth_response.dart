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
import 'package:farm2fork_client/src/protocol/protocol.dart' as _irukhhs1;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'user_dto.dart' as _iy6i0epc;

/// Response returned after successful authentication.
abstract class AuthResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuthResponse._({
    required this.token,
    required this.user,
  });

  factory AuthResponse({
    required String token,
    required _iy6i0epc.UserDto user,
  }) = _AuthResponseImpl;

  factory AuthResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthResponse(
      token: jsonSerialization['token'] as String,
      user: _irukhhs1.Protocol().deserialize<_iy6i0epc.UserDto>(
        jsonSerialization['user'],
      ),
    );
  }

  String token;

  _iy6i0epc.UserDto user;

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuthResponse copyWith({
    String? token,
    _iy6i0epc.UserDto? user,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuthResponse',
      'token': token,
      'user': user.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuthResponse',
      'token': token,
      'user': user.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AuthResponseImpl extends AuthResponse {
  _AuthResponseImpl({
    required String token,
    required _iy6i0epc.UserDto user,
  }) : super._(
         token: token,
         user: user,
       );

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuthResponse copyWith({
    String? token,
    _iy6i0epc.UserDto? user,
  }) {
    return AuthResponse(
      token: token ?? this.token,
      user: user ?? this.user.copyWith(),
    );
  }
}
