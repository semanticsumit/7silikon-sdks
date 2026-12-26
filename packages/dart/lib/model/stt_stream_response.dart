//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SttStreamResponse {
  /// Returns a new [SttStreamResponse] instance.
  SttStreamResponse({
    required this.ok,
    required this.wsUrl,
    required this.protocol,
    required this.recommendedChunkMs,
    required this.encoding,
  });

  bool ok;

  String wsUrl;

  String protocol;

  int recommendedChunkMs;

  String encoding;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SttStreamResponse &&
    other.ok == ok &&
    other.wsUrl == wsUrl &&
    other.protocol == protocol &&
    other.recommendedChunkMs == recommendedChunkMs &&
    other.encoding == encoding;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ok.hashCode) +
    (wsUrl.hashCode) +
    (protocol.hashCode) +
    (recommendedChunkMs.hashCode) +
    (encoding.hashCode);

  @override
  String toString() => 'SttStreamResponse[ok=$ok, wsUrl=$wsUrl, protocol=$protocol, recommendedChunkMs=$recommendedChunkMs, encoding=$encoding]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'ok'] = this.ok;
      json[r'wsUrl'] = this.wsUrl;
      json[r'protocol'] = this.protocol;
      json[r'recommendedChunkMs'] = this.recommendedChunkMs;
      json[r'encoding'] = this.encoding;
    return json;
  }

  /// Returns a new [SttStreamResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SttStreamResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "SttStreamResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "SttStreamResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SttStreamResponse(
        ok: mapValueOfType<bool>(json, r'ok')!,
        wsUrl: mapValueOfType<String>(json, r'wsUrl')!,
        protocol: mapValueOfType<String>(json, r'protocol')!,
        recommendedChunkMs: mapValueOfType<int>(json, r'recommendedChunkMs')!,
        encoding: mapValueOfType<String>(json, r'encoding')!,
      );
    }
    return null;
  }

  static List<SttStreamResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SttStreamResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SttStreamResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SttStreamResponse> mapFromJson(dynamic json) {
    final map = <String, SttStreamResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SttStreamResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SttStreamResponse-objects as value to a dart map
  static Map<String, List<SttStreamResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SttStreamResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SttStreamResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'ok',
    'wsUrl',
    'protocol',
    'recommendedChunkMs',
    'encoding',
  };
}

