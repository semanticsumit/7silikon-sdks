//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class IceServer {
  /// Returns a new [IceServer] instance.
  IceServer({
    this.urls = const [],
    this.username,
    this.credential,
  });

  List<String> urls;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? username;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? credential;

  @override
  bool operator ==(Object other) => identical(this, other) || other is IceServer &&
    _deepEquality.equals(other.urls, urls) &&
    other.username == username &&
    other.credential == credential;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (urls.hashCode) +
    (username == null ? 0 : username!.hashCode) +
    (credential == null ? 0 : credential!.hashCode);

  @override
  String toString() => 'IceServer[urls=$urls, username=$username, credential=$credential]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'urls'] = this.urls;
    if (this.username != null) {
      json[r'username'] = this.username;
    } else {
      json[r'username'] = null;
    }
    if (this.credential != null) {
      json[r'credential'] = this.credential;
    } else {
      json[r'credential'] = null;
    }
    return json;
  }

  /// Returns a new [IceServer] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static IceServer? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "IceServer[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "IceServer[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return IceServer(
        urls: json[r'urls'] is Iterable
            ? (json[r'urls'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        username: mapValueOfType<String>(json, r'username'),
        credential: mapValueOfType<String>(json, r'credential'),
      );
    }
    return null;
  }

  static List<IceServer> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <IceServer>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = IceServer.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, IceServer> mapFromJson(dynamic json) {
    final map = <String, IceServer>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = IceServer.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of IceServer-objects as value to a dart map
  static Map<String, List<IceServer>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<IceServer>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = IceServer.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'urls',
  };
}

