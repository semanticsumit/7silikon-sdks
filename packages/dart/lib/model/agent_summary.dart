//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AgentSummary {
  /// Returns a new [AgentSummary] instance.
  AgentSummary({
    required this.id,
    required this.name,
    this.role,
    required this.language,
    required this.direction,
    required this.status,
  });

  String id;

  String name;

  String? role;

  String language;

  String direction;

  String status;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AgentSummary &&
    other.id == id &&
    other.name == name &&
    other.role == role &&
    other.language == language &&
    other.direction == direction &&
    other.status == status;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (name.hashCode) +
    (role == null ? 0 : role!.hashCode) +
    (language.hashCode) +
    (direction.hashCode) +
    (status.hashCode);

  @override
  String toString() => 'AgentSummary[id=$id, name=$name, role=$role, language=$language, direction=$direction, status=$status]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'name'] = this.name;
    if (this.role != null) {
      json[r'role'] = this.role;
    } else {
      json[r'role'] = null;
    }
      json[r'language'] = this.language;
      json[r'direction'] = this.direction;
      json[r'status'] = this.status;
    return json;
  }

  /// Returns a new [AgentSummary] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AgentSummary? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "AgentSummary[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "AgentSummary[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AgentSummary(
        id: mapValueOfType<String>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        role: mapValueOfType<String>(json, r'role'),
        language: mapValueOfType<String>(json, r'language')!,
        direction: mapValueOfType<String>(json, r'direction')!,
        status: mapValueOfType<String>(json, r'status')!,
      );
    }
    return null;
  }

  static List<AgentSummary> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AgentSummary>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AgentSummary.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AgentSummary> mapFromJson(dynamic json) {
    final map = <String, AgentSummary>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AgentSummary.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AgentSummary-objects as value to a dart map
  static Map<String, List<AgentSummary>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AgentSummary>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AgentSummary.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'name',
    'language',
    'direction',
    'status',
  };
}

