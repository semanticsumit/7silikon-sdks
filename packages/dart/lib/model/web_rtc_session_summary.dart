//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebRtcSessionSummary {
  /// Returns a new [WebRtcSessionSummary] instance.
  WebRtcSessionSummary({
    required this.sessionId,
    required this.roomName,
    required this.userId,
    this.userName,
    required this.status,
    required this.durationSeconds,
    this.summary,
    this.sentiment,
    this.startedAt,
    this.endedAt,
  });

  String sessionId;

  String roomName;

  String userId;

  String? userName;

  String status;

  int durationSeconds;

  String? summary;

  String? sentiment;

  DateTime? startedAt;

  DateTime? endedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebRtcSessionSummary &&
    other.sessionId == sessionId &&
    other.roomName == roomName &&
    other.userId == userId &&
    other.userName == userName &&
    other.status == status &&
    other.durationSeconds == durationSeconds &&
    other.summary == summary &&
    other.sentiment == sentiment &&
    other.startedAt == startedAt &&
    other.endedAt == endedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (sessionId.hashCode) +
    (roomName.hashCode) +
    (userId.hashCode) +
    (userName == null ? 0 : userName!.hashCode) +
    (status.hashCode) +
    (durationSeconds.hashCode) +
    (summary == null ? 0 : summary!.hashCode) +
    (sentiment == null ? 0 : sentiment!.hashCode) +
    (startedAt == null ? 0 : startedAt!.hashCode) +
    (endedAt == null ? 0 : endedAt!.hashCode);

  @override
  String toString() => 'WebRtcSessionSummary[sessionId=$sessionId, roomName=$roomName, userId=$userId, userName=$userName, status=$status, durationSeconds=$durationSeconds, summary=$summary, sentiment=$sentiment, startedAt=$startedAt, endedAt=$endedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'sessionId'] = this.sessionId;
      json[r'roomName'] = this.roomName;
      json[r'userId'] = this.userId;
    if (this.userName != null) {
      json[r'userName'] = this.userName;
    } else {
      json[r'userName'] = null;
    }
      json[r'status'] = this.status;
      json[r'durationSeconds'] = this.durationSeconds;
    if (this.summary != null) {
      json[r'summary'] = this.summary;
    } else {
      json[r'summary'] = null;
    }
    if (this.sentiment != null) {
      json[r'sentiment'] = this.sentiment;
    } else {
      json[r'sentiment'] = null;
    }
    if (this.startedAt != null) {
      json[r'startedAt'] = this.startedAt!.toUtc().toIso8601String();
    } else {
      json[r'startedAt'] = null;
    }
    if (this.endedAt != null) {
      json[r'endedAt'] = this.endedAt!.toUtc().toIso8601String();
    } else {
      json[r'endedAt'] = null;
    }
    return json;
  }

  /// Returns a new [WebRtcSessionSummary] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebRtcSessionSummary? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "WebRtcSessionSummary[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "WebRtcSessionSummary[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebRtcSessionSummary(
        sessionId: mapValueOfType<String>(json, r'sessionId')!,
        roomName: mapValueOfType<String>(json, r'roomName')!,
        userId: mapValueOfType<String>(json, r'userId')!,
        userName: mapValueOfType<String>(json, r'userName'),
        status: mapValueOfType<String>(json, r'status')!,
        durationSeconds: mapValueOfType<int>(json, r'durationSeconds')!,
        summary: mapValueOfType<String>(json, r'summary'),
        sentiment: mapValueOfType<String>(json, r'sentiment'),
        startedAt: mapDateTime(json, r'startedAt', r''),
        endedAt: mapDateTime(json, r'endedAt', r''),
      );
    }
    return null;
  }

  static List<WebRtcSessionSummary> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebRtcSessionSummary>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebRtcSessionSummary.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebRtcSessionSummary> mapFromJson(dynamic json) {
    final map = <String, WebRtcSessionSummary>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebRtcSessionSummary.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebRtcSessionSummary-objects as value to a dart map
  static Map<String, List<WebRtcSessionSummary>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebRtcSessionSummary>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebRtcSessionSummary.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'sessionId',
    'roomName',
    'userId',
    'status',
    'durationSeconds',
  };
}

