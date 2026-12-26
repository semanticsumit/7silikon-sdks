//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebRtcSessionRequest {
  /// Returns a new [WebRtcSessionRequest] instance.
  WebRtcSessionRequest({
    this.userId,
    this.userName,
    this.language,
    this.maxSessionSeconds,
    this.customVars = const {},
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userName;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? language;

  /// Minimum value: 30
  /// Maximum value: 3600
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? maxSessionSeconds;

  Map<String, Object> customVars;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebRtcSessionRequest &&
    other.userId == userId &&
    other.userName == userName &&
    other.language == language &&
    other.maxSessionSeconds == maxSessionSeconds &&
    _deepEquality.equals(other.customVars, customVars);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (userId == null ? 0 : userId!.hashCode) +
    (userName == null ? 0 : userName!.hashCode) +
    (language == null ? 0 : language!.hashCode) +
    (maxSessionSeconds == null ? 0 : maxSessionSeconds!.hashCode) +
    (customVars.hashCode);

  @override
  String toString() => 'WebRtcSessionRequest[userId=$userId, userName=$userName, language=$language, maxSessionSeconds=$maxSessionSeconds, customVars=$customVars]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.userId != null) {
      json[r'userId'] = this.userId;
    } else {
      json[r'userId'] = null;
    }
    if (this.userName != null) {
      json[r'userName'] = this.userName;
    } else {
      json[r'userName'] = null;
    }
    if (this.language != null) {
      json[r'language'] = this.language;
    } else {
      json[r'language'] = null;
    }
    if (this.maxSessionSeconds != null) {
      json[r'maxSessionSeconds'] = this.maxSessionSeconds;
    } else {
      json[r'maxSessionSeconds'] = null;
    }
      json[r'customVars'] = this.customVars;
    return json;
  }

  /// Returns a new [WebRtcSessionRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebRtcSessionRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "WebRtcSessionRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "WebRtcSessionRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebRtcSessionRequest(
        userId: mapValueOfType<String>(json, r'userId'),
        userName: mapValueOfType<String>(json, r'userName'),
        language: mapValueOfType<String>(json, r'language'),
        maxSessionSeconds: mapValueOfType<int>(json, r'maxSessionSeconds'),
        customVars: mapCastOfType<String, Object>(json, r'customVars') ?? const {},
      );
    }
    return null;
  }

  static List<WebRtcSessionRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebRtcSessionRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebRtcSessionRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebRtcSessionRequest> mapFromJson(dynamic json) {
    final map = <String, WebRtcSessionRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebRtcSessionRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebRtcSessionRequest-objects as value to a dart map
  static Map<String, List<WebRtcSessionRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebRtcSessionRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebRtcSessionRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

