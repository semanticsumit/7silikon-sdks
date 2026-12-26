//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class TtsVoice {
  /// Returns a new [TtsVoice] instance.
  TtsVoice({
    required this.id,
    required this.name,
    required this.gender,
    required this.language,
    required this.model,
    required this.builtin,
    this.previewUrl,
  });

  String id;

  String name;

  String gender;

  String language;

  String model;

  bool builtin;

  String? previewUrl;

  @override
  bool operator ==(Object other) => identical(this, other) || other is TtsVoice &&
    other.id == id &&
    other.name == name &&
    other.gender == gender &&
    other.language == language &&
    other.model == model &&
    other.builtin == builtin &&
    other.previewUrl == previewUrl;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (name.hashCode) +
    (gender.hashCode) +
    (language.hashCode) +
    (model.hashCode) +
    (builtin.hashCode) +
    (previewUrl == null ? 0 : previewUrl!.hashCode);

  @override
  String toString() => 'TtsVoice[id=$id, name=$name, gender=$gender, language=$language, model=$model, builtin=$builtin, previewUrl=$previewUrl]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'name'] = this.name;
      json[r'gender'] = this.gender;
      json[r'language'] = this.language;
      json[r'model'] = this.model;
      json[r'builtin'] = this.builtin;
    if (this.previewUrl != null) {
      json[r'previewUrl'] = this.previewUrl;
    } else {
      json[r'previewUrl'] = null;
    }
    return json;
  }

  /// Returns a new [TtsVoice] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static TtsVoice? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "TtsVoice[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "TtsVoice[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return TtsVoice(
        id: mapValueOfType<String>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        gender: mapValueOfType<String>(json, r'gender')!,
        language: mapValueOfType<String>(json, r'language')!,
        model: mapValueOfType<String>(json, r'model')!,
        builtin: mapValueOfType<bool>(json, r'builtin')!,
        previewUrl: mapValueOfType<String>(json, r'previewUrl'),
      );
    }
    return null;
  }

  static List<TtsVoice> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TtsVoice>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TtsVoice.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, TtsVoice> mapFromJson(dynamic json) {
    final map = <String, TtsVoice>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = TtsVoice.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of TtsVoice-objects as value to a dart map
  static Map<String, List<TtsVoice>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<TtsVoice>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = TtsVoice.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'name',
    'gender',
    'language',
    'model',
    'builtin',
  };
}

