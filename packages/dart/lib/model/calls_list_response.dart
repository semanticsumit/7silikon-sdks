//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CallsListResponse {
  /// Returns a new [CallsListResponse] instance.
  CallsListResponse({
    required this.ok,
    this.calls = const [],
  });

  bool ok;

  List<CallSummary> calls;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CallsListResponse &&
    other.ok == ok &&
    _deepEquality.equals(other.calls, calls);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ok.hashCode) +
    (calls.hashCode);

  @override
  String toString() => 'CallsListResponse[ok=$ok, calls=$calls]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'ok'] = this.ok;
      json[r'calls'] = this.calls;
    return json;
  }

  /// Returns a new [CallsListResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CallsListResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "CallsListResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "CallsListResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CallsListResponse(
        ok: mapValueOfType<bool>(json, r'ok')!,
        calls: CallSummary.listFromJson(json[r'calls']),
      );
    }
    return null;
  }

  static List<CallsListResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CallsListResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CallsListResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CallsListResponse> mapFromJson(dynamic json) {
    final map = <String, CallsListResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CallsListResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CallsListResponse-objects as value to a dart map
  static Map<String, List<CallsListResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CallsListResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CallsListResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'ok',
    'calls',
  };
}

