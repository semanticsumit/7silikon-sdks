//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SipGatewayNumbersResponse {
  /// Returns a new [SipGatewayNumbersResponse] instance.
  SipGatewayNumbersResponse({
    this.ok,
    this.numbers = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? ok;

  List<Map<String, Object>> numbers;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SipGatewayNumbersResponse &&
    other.ok == ok &&
    _deepEquality.equals(other.numbers, numbers);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ok == null ? 0 : ok!.hashCode) +
    (numbers.hashCode);

  @override
  String toString() => 'SipGatewayNumbersResponse[ok=$ok, numbers=$numbers]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.ok != null) {
      json[r'ok'] = this.ok;
    } else {
      json[r'ok'] = null;
    }
      json[r'numbers'] = this.numbers;
    return json;
  }

  /// Returns a new [SipGatewayNumbersResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SipGatewayNumbersResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "SipGatewayNumbersResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "SipGatewayNumbersResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SipGatewayNumbersResponse(
        ok: mapValueOfType<bool>(json, r'ok'),
        numbers: json[r'numbers'] is List
            ? (json[r'numbers'] as List)
                .whereType<Map>()
                .map((e) => e.cast<String, Object>())
                .toList()
            : const <Map<String, Object>>[],
      );
    }
    return null;
  }

  static List<SipGatewayNumbersResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SipGatewayNumbersResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SipGatewayNumbersResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SipGatewayNumbersResponse> mapFromJson(dynamic json) {
    final map = <String, SipGatewayNumbersResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SipGatewayNumbersResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SipGatewayNumbersResponse-objects as value to a dart map
  static Map<String, List<SipGatewayNumbersResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SipGatewayNumbersResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SipGatewayNumbersResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

