//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CreateApiKeyRequest {
  /// Returns a new [CreateApiKeyRequest] instance.
  CreateApiKeyRequest({
    required this.name,
    this.scopes = const [],
    this.expiresInDays,
  });

  String name;

  List<CreateApiKeyRequestScopesEnum> scopes;

  int? expiresInDays;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CreateApiKeyRequest &&
    other.name == name &&
    _deepEquality.equals(other.scopes, scopes) &&
    other.expiresInDays == expiresInDays;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name.hashCode) +
    (scopes.hashCode) +
    (expiresInDays == null ? 0 : expiresInDays!.hashCode);

  @override
  String toString() => 'CreateApiKeyRequest[name=$name, scopes=$scopes, expiresInDays=$expiresInDays]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'name'] = this.name;
      json[r'scopes'] = this.scopes;
    if (this.expiresInDays != null) {
      json[r'expiresInDays'] = this.expiresInDays;
    } else {
      json[r'expiresInDays'] = null;
    }
    return json;
  }

  /// Returns a new [CreateApiKeyRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CreateApiKeyRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "CreateApiKeyRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "CreateApiKeyRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CreateApiKeyRequest(
        name: mapValueOfType<String>(json, r'name')!,
        scopes: CreateApiKeyRequestScopesEnum.listFromJson(json[r'scopes']),
        expiresInDays: mapValueOfType<int>(json, r'expiresInDays'),
      );
    }
    return null;
  }

  static List<CreateApiKeyRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CreateApiKeyRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CreateApiKeyRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CreateApiKeyRequest> mapFromJson(dynamic json) {
    final map = <String, CreateApiKeyRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CreateApiKeyRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CreateApiKeyRequest-objects as value to a dart map
  static Map<String, List<CreateApiKeyRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CreateApiKeyRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CreateApiKeyRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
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


