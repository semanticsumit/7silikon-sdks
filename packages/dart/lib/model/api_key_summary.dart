//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApiKeySummary {
  /// Returns a new [ApiKeySummary] instance.
  ApiKeySummary({
    required this.id,
    required this.name,
    required this.prefix,
    this.scopes = const [],
    this.expiresAt,
    this.lastUsedAt,
    this.revokedAt,
    this.createdAt,
  });

  String id;

  String name;

  String prefix;

  List<ApiKeySummaryScopesEnum> scopes;

  DateTime? expiresAt;

  DateTime? lastUsedAt;

  DateTime? revokedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  DateTime? createdAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApiKeySummary &&
    other.id == id &&
    other.name == name &&
    other.prefix == prefix &&
    _deepEquality.equals(other.scopes, scopes) &&
    other.expiresAt == expiresAt &&
    other.lastUsedAt == lastUsedAt &&
    other.revokedAt == revokedAt &&
    other.createdAt == createdAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (name.hashCode) +
    (prefix.hashCode) +
    (scopes.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (lastUsedAt == null ? 0 : lastUsedAt!.hashCode) +
    (revokedAt == null ? 0 : revokedAt!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode);

  @override
  String toString() => 'ApiKeySummary[id=$id, name=$name, prefix=$prefix, scopes=$scopes, expiresAt=$expiresAt, lastUsedAt=$lastUsedAt, revokedAt=$revokedAt, createdAt=$createdAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'name'] = this.name;
      json[r'prefix'] = this.prefix;
      json[r'scopes'] = this.scopes;
    if (this.expiresAt != null) {
      json[r'expiresAt'] = this.expiresAt!.toUtc().toIso8601String();
    } else {
      json[r'expiresAt'] = null;
    }
    if (this.lastUsedAt != null) {
      json[r'lastUsedAt'] = this.lastUsedAt!.toUtc().toIso8601String();
    } else {
      json[r'lastUsedAt'] = null;
    }
    if (this.revokedAt != null) {
      json[r'revokedAt'] = this.revokedAt!.toUtc().toIso8601String();
    } else {
      json[r'revokedAt'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt!.toUtc().toIso8601String();
    } else {
      json[r'createdAt'] = null;
    }
    return json;
  }

  /// Returns a new [ApiKeySummary] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApiKeySummary? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ApiKeySummary[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ApiKeySummary[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ApiKeySummary(
        id: mapValueOfType<String>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        prefix: mapValueOfType<String>(json, r'prefix')!,
        scopes: CreateApiKeyRequestScopesEnum.listFromJson(json[r'scopes']),
        expiresAt: mapDateTime(json, r'expiresAt', r''),
        lastUsedAt: mapDateTime(json, r'lastUsedAt', r''),
        revokedAt: mapDateTime(json, r'revokedAt', r''),
        createdAt: mapDateTime(json, r'createdAt', r''),
      );
    }
    return null;
  }

  static List<ApiKeySummary> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApiKeySummary>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApiKeySummary.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApiKeySummary> mapFromJson(dynamic json) {
    final map = <String, ApiKeySummary>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApiKeySummary.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApiKeySummary-objects as value to a dart map
  static Map<String, List<ApiKeySummary>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApiKeySummary>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApiKeySummary.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'name',
    'prefix',
    'scopes',
  };
}


class CreateApiKeyRequestScopesEnum {
  /// Instantiate a new enum with the provided [value].
  const CreateApiKeyRequestScopesEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const tts = CreateApiKeyRequestScopesEnum._(r'tts');
  static const stt = CreateApiKeyRequestScopesEnum._(r'stt');
  static const calls = CreateApiKeyRequestScopesEnum._(r'calls');
  static const agents = CreateApiKeyRequestScopesEnum._(r'agents');
  static const ingest = CreateApiKeyRequestScopesEnum._(r'ingest');

  /// List of all possible values in this [enum][CreateApiKeyRequestScopesEnum].
  static const values = <CreateApiKeyRequestScopesEnum>[
    tts,
    stt,
    calls,
    agents,
    ingest,
  ];

  static CreateApiKeyRequestScopesEnum? fromJson(dynamic value) => CreateApiKeyRequestScopesEnumTypeTransformer().decode(value);

  static List<CreateApiKeyRequestScopesEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateApiKeyRequestScopesEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateApiKeyRequestScopesEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [CreateApiKeyRequestScopesEnum] to String,
/// and [decode] dynamic data back to [CreateApiKeyRequestScopesEnum].
class CreateApiKeyRequestScopesEnumTypeTransformer {
  factory CreateApiKeyRequestScopesEnumTypeTransformer() => _instance ??= const CreateApiKeyRequestScopesEnumTypeTransformer._();

  const CreateApiKeyRequestScopesEnumTypeTransformer._();

  String encode(CreateApiKeyRequestScopesEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a CreateApiKeyRequestScopesEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  CreateApiKeyRequestScopesEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'tts': return CreateApiKeyRequestScopesEnum.tts;
        case r'stt': return CreateApiKeyRequestScopesEnum.stt;
        case r'calls': return CreateApiKeyRequestScopesEnum.calls;
        case r'agents': return CreateApiKeyRequestScopesEnum.agents;
        case r'ingest': return CreateApiKeyRequestScopesEnum.ingest;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [CreateApiKeyRequestScopesEnumTypeTransformer] instance.
  static CreateApiKeyRequestScopesEnumTypeTransformer? _instance;
}


