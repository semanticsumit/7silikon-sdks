//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SttTranscribeResponse {
  /// Returns a new [SttTranscribeResponse] instance.
  SttTranscribeResponse({
    required this.ok,
    required this.model,
    required this.language,
    this.result = const {},
  });

  bool ok;

  String model;

  String language;

  Map<String, Object> result;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SttTranscribeResponse &&
    other.ok == ok &&
    other.model == model &&
    other.language == language &&
    _deepEquality.equals(other.result, result);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ok.hashCode) +
    (model.hashCode) +
    (language.hashCode) +
    (result.hashCode);

  @override
  String toString() => 'SttTranscribeResponse[ok=$ok, model=$model, language=$language, result=$result]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'ok'] = this.ok;
      json[r'model'] = this.model;
      json[r'language'] = this.language;
      json[r'result'] = this.result;
    return json;
  }

  /// Returns a new [SttTranscribeResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SttTranscribeResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "SttTranscribeResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "SttTranscribeResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SttTranscribeResponse(
        ok: mapValueOfType<bool>(json, r'ok')!,
        model: mapValueOfType<String>(json, r'model')!,
        language: mapValueOfType<String>(json, r'language')!,
        result: mapCastOfType<String, Object>(json, r'result')!,
      );
    }
    return null;
  }

  static List<SttTranscribeResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SttTranscribeResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SttTranscribeResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SttTranscribeResponse> mapFromJson(dynamic json) {
    final map = <String, SttTranscribeResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SttTranscribeResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SttTranscribeResponse-objects as value to a dart map
  static Map<String, List<SttTranscribeResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SttTranscribeResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SttTranscribeResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'ok',
    'model',
    'language',
    'result',
  };
}

