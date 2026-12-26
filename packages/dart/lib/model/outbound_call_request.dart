//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class OutboundCallRequest {
  /// Returns a new [OutboundCallRequest] instance.
  OutboundCallRequest({
    required this.to,
    this.fromDid,
    required this.agentId,
    this.customerName,
    this.preferredLanguage,
    this.customVars = const {},
  });

  String to;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? fromDid;

  String agentId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? customerName;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? preferredLanguage;

  Map<String, Object> customVars;

  @override
  bool operator ==(Object other) => identical(this, other) || other is OutboundCallRequest &&
    other.to == to &&
    other.fromDid == fromDid &&
    other.agentId == agentId &&
    other.customerName == customerName &&
    other.preferredLanguage == preferredLanguage &&
    _deepEquality.equals(other.customVars, customVars);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (to.hashCode) +
    (fromDid == null ? 0 : fromDid!.hashCode) +
    (agentId.hashCode) +
    (customerName == null ? 0 : customerName!.hashCode) +
    (preferredLanguage == null ? 0 : preferredLanguage!.hashCode) +
    (customVars.hashCode);

  @override
  String toString() => 'OutboundCallRequest[to=$to, fromDid=$fromDid, agentId=$agentId, customerName=$customerName, preferredLanguage=$preferredLanguage, customVars=$customVars]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'to'] = this.to;
    if (this.fromDid != null) {
      json[r'fromDid'] = this.fromDid;
    } else {
      json[r'fromDid'] = null;
    }
      json[r'agentId'] = this.agentId;
    if (this.customerName != null) {
      json[r'customerName'] = this.customerName;
    } else {
      json[r'customerName'] = null;
    }
    if (this.preferredLanguage != null) {
      json[r'preferredLanguage'] = this.preferredLanguage;
    } else {
      json[r'preferredLanguage'] = null;
    }
      json[r'customVars'] = this.customVars;
    return json;
  }

  /// Returns a new [OutboundCallRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static OutboundCallRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "OutboundCallRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "OutboundCallRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return OutboundCallRequest(
        to: mapValueOfType<String>(json, r'to')!,
        fromDid: mapValueOfType<String>(json, r'fromDid'),
        agentId: mapValueOfType<String>(json, r'agentId')!,
        customerName: mapValueOfType<String>(json, r'customerName'),
        preferredLanguage: mapValueOfType<String>(json, r'preferredLanguage'),
        customVars: mapCastOfType<String, Object>(json, r'customVars') ?? const {},
      );
    }
    return null;
  }

  static List<OutboundCallRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <OutboundCallRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OutboundCallRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, OutboundCallRequest> mapFromJson(dynamic json) {
    final map = <String, OutboundCallRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = OutboundCallRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of OutboundCallRequest-objects as value to a dart map
  static Map<String, List<OutboundCallRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<OutboundCallRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = OutboundCallRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'to',
    'agentId',
  };
}

