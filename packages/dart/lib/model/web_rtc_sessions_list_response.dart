//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebRtcSessionsListResponse {
  /// Returns a new [WebRtcSessionsListResponse] instance.
  WebRtcSessionsListResponse({
    required this.ok,
    required this.agentId,
    this.sessions = const [],
  });

  bool ok;

  String agentId;

  List<WebRtcSessionSummary> sessions;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebRtcSessionsListResponse &&
    other.ok == ok &&
    other.agentId == agentId &&
    _deepEquality.equals(other.sessions, sessions);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ok.hashCode) +
    (agentId.hashCode) +
    (sessions.hashCode);

  @override
  String toString() => 'WebRtcSessionsListResponse[ok=$ok, agentId=$agentId, sessions=$sessions]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'ok'] = this.ok;
      json[r'agentId'] = this.agentId;
      json[r'sessions'] = this.sessions;
    return json;
  }

  /// Returns a new [WebRtcSessionsListResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebRtcSessionsListResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "WebRtcSessionsListResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "WebRtcSessionsListResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebRtcSessionsListResponse(
        ok: mapValueOfType<bool>(json, r'ok')!,
        agentId: mapValueOfType<String>(json, r'agentId')!,
        sessions: WebRtcSessionSummary.listFromJson(json[r'sessions']),
      );
    }
    return null;
  }

  static List<WebRtcSessionsListResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebRtcSessionsListResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebRtcSessionsListResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebRtcSessionsListResponse> mapFromJson(dynamic json) {
    final map = <String, WebRtcSessionsListResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebRtcSessionsListResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebRtcSessionsListResponse-objects as value to a dart map
  static Map<String, List<WebRtcSessionsListResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebRtcSessionsListResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebRtcSessionsListResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'ok',
    'agentId',
    'sessions',
  };
}

