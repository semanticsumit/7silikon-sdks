//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class OutboundCallResponse {
  /// Returns a new [OutboundCallResponse] instance.
  OutboundCallResponse({
    required this.ok,
    required this.callId,
    required this.roomName,
    required this.fromDid,
    required this.to,
    required this.agentId,
    required this.status,
  });

  bool ok;

  String callId;

  String roomName;

  String fromDid;

  String to;

  String agentId;

  String status;

  @override
  bool operator ==(Object other) => identical(this, other) || other is OutboundCallResponse &&
    other.ok == ok &&
    other.callId == callId &&
    other.roomName == roomName &&
    other.fromDid == fromDid &&
    other.to == to &&
    other.agentId == agentId &&
    other.status == status;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ok.hashCode) +
    (callId.hashCode) +
    (roomName.hashCode) +
    (fromDid.hashCode) +
    (to.hashCode) +
    (agentId.hashCode) +
    (status.hashCode);

  @override
  String toString() => 'OutboundCallResponse[ok=$ok, callId=$callId, roomName=$roomName, fromDid=$fromDid, to=$to, agentId=$agentId, status=$status]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'ok'] = this.ok;
      json[r'callId'] = this.callId;
      json[r'roomName'] = this.roomName;
      json[r'fromDid'] = this.fromDid;
      json[r'to'] = this.to;
      json[r'agentId'] = this.agentId;
      json[r'status'] = this.status;
    return json;
  }

  /// Returns a new [OutboundCallResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static OutboundCallResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "OutboundCallResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "OutboundCallResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return OutboundCallResponse(
        ok: mapValueOfType<bool>(json, r'ok')!,
        callId: mapValueOfType<String>(json, r'callId')!,
        roomName: mapValueOfType<String>(json, r'roomName')!,
        fromDid: mapValueOfType<String>(json, r'fromDid')!,
        to: mapValueOfType<String>(json, r'to')!,
        agentId: mapValueOfType<String>(json, r'agentId')!,
        status: mapValueOfType<String>(json, r'status')!,
      );
    }
    return null;
  }

  static List<OutboundCallResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <OutboundCallResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OutboundCallResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, OutboundCallResponse> mapFromJson(dynamic json) {
    final map = <String, OutboundCallResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = OutboundCallResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of OutboundCallResponse-objects as value to a dart map
  static Map<String, List<OutboundCallResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<OutboundCallResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = OutboundCallResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'ok',
    'callId',
    'roomName',
    'fromDid',
    'to',
    'agentId',
    'status',
  };
}

