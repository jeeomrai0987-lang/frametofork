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

/// User account for Farm2Fork dashboard authentication.
abstract class F2fUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  F2fUser._({
    this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.createdAt,
  });

  factory F2fUser({
    int? id,
    required String name,
    required String email,
    required String role,
    required DateTime createdAt,
  }) = _F2fUserImpl;

  factory F2fUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return F2fUser(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      email: jsonSerialization['email'] as String,
      role: jsonSerialization['role'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String email;

  String role;

  DateTime createdAt;

  /// Returns a shallow copy of this [F2fUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  F2fUser copyWith({
    int? id,
    String? name,
    String? email,
    String? role,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'F2fUser',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'role': role,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'F2fUser',
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'role': role,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _F2fUserImpl extends F2fUser {
  _F2fUserImpl({
    int? id,
    required String name,
    required String email,
    required String role,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         email: email,
         role: role,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [F2fUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  F2fUser copyWith({
    Object? id = _Undefined,
    String? name,
    String? email,
    String? role,
    DateTime? createdAt,
  }) {
    return F2fUser(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
