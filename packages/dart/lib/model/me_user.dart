//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class MeUser {
  /// Returns a new [MeUser] instance.
  MeUser({
    required this.userId,
    required this.tenantId,
    required this.email,
    required this.name,
    required this.role,
    required this.authType,
    this.scopes = const [],
  });

  String userId;

  String tenantId;

  String email;

  String name;

  String role;

  MeUserAuthTypeEnum authType;

  List<String> scopes;

  @override
  bool operator ==(Object other) => identical(this, other) || other is MeUser &&
    other.userId == userId &&
    other.tenantId == tenantId &&
    other.email == email &&
    other.name == name &&
    other.role == role &&
    other.authType == authType &&
    _deepEquality.equals(other.scopes, scopes);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (userId.hashCode) +
    (tenantId.hashCode) +
    (email.hashCode) +
    (name.hashCode) +
    (role.hashCode) +
    (authType.hashCode) +
    (scopes.hashCode);

  @override
  String toString() => 'MeUser[userId=$userId, tenantId=$tenantId, email=$email, name=$name, role=$role, authType=$authType, scopes=$scopes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'userId'] = this.userId;
      json[r'tenantId'] = this.tenantId;
      json[r'email'] = this.email;
      json[r'name'] = this.name;
      json[r'role'] = this.role;
      json[r'authType'] = this.authType;
      json[r'scopes'] = this.scopes;
    return json;
  }

  /// Returns a new [MeUser] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MeUser? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "MeUser[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "MeUser[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MeUser(
        userId: mapValueOfType<String>(json, r'userId')!,
        tenantId: mapValueOfType<String>(json, r'tenantId')!,
        email: mapValueOfType<String>(json, r'email')!,
        name: mapValueOfType<String>(json, r'name')!,
        role: mapValueOfType<String>(json, r'role')!,
        authType: MeUserAuthTypeEnum.fromJson(json[r'authType'])!,
        scopes: json[r'scopes'] is Iterable
            ? (json[r'scopes'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<MeUser> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <MeUser>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MeUser.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MeUser> mapFromJson(dynamic json) {
    final map = <String, MeUser>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MeUser.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MeUser-objects as value to a dart map
  static Map<String, List<MeUser>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<MeUser>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MeUser.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'userId',
    'tenantId',
    'email',
    'name',
    'role',
    'authType',
    'scopes',
  };
}


class MeUserAuthTypeEnum {
  /// Instantiate a new enum with the provided [value].
  const MeUserAuthTypeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const jwt = MeUserAuthTypeEnum._(r'jwt');
  static const apiKey = MeUserAuthTypeEnum._(r'api_key');

  /// List of all possible values in this [enum][MeUserAuthTypeEnum].
  static const values = <MeUserAuthTypeEnum>[
    jwt,
    apiKey,
  ];

  static MeUserAuthTypeEnum? fromJson(dynamic value) => MeUserAuthTypeEnumTypeTransformer().decode(value);

  static List<MeUserAuthTypeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <MeUserAuthTypeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MeUserAuthTypeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [MeUserAuthTypeEnum] to String,
/// and [decode] dynamic data back to [MeUserAuthTypeEnum].
class MeUserAuthTypeEnumTypeTransformer {
  factory MeUserAuthTypeEnumTypeTransformer() => _instance ??= const MeUserAuthTypeEnumTypeTransformer._();

  const MeUserAuthTypeEnumTypeTransformer._();

  String encode(MeUserAuthTypeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a MeUserAuthTypeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  MeUserAuthTypeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'jwt': return MeUserAuthTypeEnum.jwt;
        case r'api_key': return MeUserAuthTypeEnum.apiKey;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [MeUserAuthTypeEnumTypeTransformer] instance.
  static MeUserAuthTypeEnumTypeTransformer? _instance;
}


