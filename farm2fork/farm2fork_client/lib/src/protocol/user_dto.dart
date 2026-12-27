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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Public representation of a user account.
abstract class UserDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserDto._({
    this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  factory UserDto({
    int? id,
    required String name,
    required String email,
    required String role,
  }) = _UserDtoImpl;

  factory UserDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserDto(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      email: jsonSerialization['email'] as String,
      role: jsonSerialization['role'] as String,
    );
  }

  int? id;

  String name;

  String email;

  String role;

  /// Returns a shallow copy of this [UserDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserDto copyWith({
    int? id,
    String? name,
    String? email,
    String? role,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserDto',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'role': role,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserDto',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'role': role,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserDtoImpl extends UserDto {
  _UserDtoImpl({
    int? id,
    required String name,
    required String email,
    required String role,
  }) : super._(
         id: id,
         name: name,
         email: email,
         role: role,
       );

  /// Returns a shallow copy of this [UserDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserDto copyWith({
    Object? id = _Undefined,
    String? name,
    String? email,
    String? role,
  }) {
    return UserDto(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
    );
  }
}
