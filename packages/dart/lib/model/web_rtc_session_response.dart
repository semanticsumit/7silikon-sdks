//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebRtcSessionResponse {
  /// Returns a new [WebRtcSessionResponse] instance.
  WebRtcSessionResponse({
    required this.ok,
    required this.sessionId,
    required this.roomName,
    required this.token,
    required this.serverUrl,
    required this.expiresInSeconds,
    required this.maxSessionSeconds,
    this.iceServers = const [],
    this.widgetConfig = const {},
  });

  bool ok;

  String sessionId;

  String roomName;

  String token;

  String serverUrl;

  int expiresInSeconds;

  int maxSessionSeconds;

  List<IceServer> iceServers;

  Map<String, Object> widgetConfig;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebRtcSessionResponse &&
    other.ok == ok &&
    other.sessionId == sessionId &&
    other.roomName == roomName &&
    other.token == token &&
    other.serverUrl == serverUrl &&
    other.expiresInSeconds == expiresInSeconds &&
    other.maxSessionSeconds == maxSessionSeconds &&
    _deepEquality.equals(other.iceServers, iceServers) &&
    _deepEquality.equals(other.widgetConfig, widgetConfig);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ok.hashCode) +
    (sessionId.hashCode) +
    (roomName.hashCode) +
    (token.hashCode) +
    (serverUrl.hashCode) +
    (expiresInSeconds.hashCode) +
    (maxSessionSeconds.hashCode) +
    (iceServers.hashCode) +
    (widgetConfig.hashCode);

  @override
  String toString() => 'WebRtcSessionResponse[ok=$ok, sessionId=$sessionId, roomName=$roomName, token=$token, serverUrl=$serverUrl, expiresInSeconds=$expiresInSeconds, maxSessionSeconds=$maxSessionSeconds, iceServers=$iceServers, widgetConfig=$widgetConfig]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'ok'] = this.ok;
      json[r'sessionId'] = this.sessionId;
      json[r'roomName'] = this.roomName;
      json[r'token'] = this.token;
      json[r'serverUrl'] = this.serverUrl;
      json[r'expiresInSeconds'] = this.expiresInSeconds;
      json[r'maxSessionSeconds'] = this.maxSessionSeconds;
      json[r'iceServers'] = this.iceServers;
      json[r'widgetConfig'] = this.widgetConfig;
    return json;
  }

  /// Returns a new [WebRtcSessionResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebRtcSessionResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "WebRtcSessionResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "WebRtcSessionResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebRtcSessionResponse(
        ok: mapValueOfType<bool>(json, r'ok')!,
        sessionId: mapValueOfType<String>(json, r'sessionId')!,
        roomName: mapValueOfType<String>(json, r'roomName')!,
        token: mapValueOfType<String>(json, r'token')!,
        serverUrl: mapValueOfType<String>(json, r'serverUrl')!,
        expiresInSeconds: mapValueOfType<int>(json, r'expiresInSeconds')!,
        maxSessionSeconds: mapValueOfType<int>(json, r'maxSessionSeconds')!,
        iceServers: IceServer.listFromJson(json[r'iceServers']),
        widgetConfig: mapCastOfType<String, Object>(json, r'widgetConfig') ?? const {},
      );
    }
    return null;
  }

  static List<WebRtcSessionResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebRtcSessionResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebRtcSessionResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebRtcSessionResponse> mapFromJson(dynamic json) {
    final map = <String, WebRtcSessionResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebRtcSessionResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebRtcSessionResponse-objects as value to a dart map
  static Map<String, List<WebRtcSessionResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebRtcSessionResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebRtcSessionResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'ok',
    'sessionId',
    'roomName',
    'token',
    'serverUrl',
    'expiresInSeconds',
    'maxSessionSeconds',
  };
}

