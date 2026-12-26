//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CallDetail {
  /// Returns a new [CallDetail] instance.
  CallDetail({
    required this.callId,
    required this.roomName,
    required this.direction,
    this.fromDid,
    this.to,
    this.customerName,
    this.agentId,
    this.agentName,
    required this.status,
    required this.durationSeconds,
    this.sentiment,
    this.startedAt,
    this.endedAt,
    this.transcript = const {},
    this.recordingUrl,
    this.extractedVariables = const {},
  });

  String callId;

  String roomName;

  CallDetailDirectionEnum direction;

  String? fromDid;

  String? to;

  String? customerName;

  String? agentId;

  String? agentName;

  String status;

  int durationSeconds;

  String? sentiment;

  DateTime? startedAt;

  DateTime? endedAt;

  Map<String, Object>? transcript;

  String? recordingUrl;

  Map<String, Object>? extractedVariables;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CallDetail &&
    other.callId == callId &&
    other.roomName == roomName &&
    other.direction == direction &&
    other.fromDid == fromDid &&
    other.to == to &&
    other.customerName == customerName &&
    other.agentId == agentId &&
    other.agentName == agentName &&
    other.status == status &&
    other.durationSeconds == durationSeconds &&
    other.sentiment == sentiment &&
    other.startedAt == startedAt &&
    other.endedAt == endedAt &&
    _deepEquality.equals(other.transcript, transcript) &&
    other.recordingUrl == recordingUrl &&
    _deepEquality.equals(other.extractedVariables, extractedVariables);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (callId.hashCode) +
    (roomName.hashCode) +
    (direction.hashCode) +
    (fromDid == null ? 0 : fromDid!.hashCode) +
    (to == null ? 0 : to!.hashCode) +
    (customerName == null ? 0 : customerName!.hashCode) +
    (agentId == null ? 0 : agentId!.hashCode) +
    (agentName == null ? 0 : agentName!.hashCode) +
    (status.hashCode) +
    (durationSeconds.hashCode) +
    (sentiment == null ? 0 : sentiment!.hashCode) +
    (startedAt == null ? 0 : startedAt!.hashCode) +
    (endedAt == null ? 0 : endedAt!.hashCode) +
    (transcript == null ? 0 : transcript!.hashCode) +
    (recordingUrl == null ? 0 : recordingUrl!.hashCode) +
    (extractedVariables == null ? 0 : extractedVariables!.hashCode);

  @override
  String toString() => 'CallDetail[callId=$callId, roomName=$roomName, direction=$direction, fromDid=$fromDid, to=$to, customerName=$customerName, agentId=$agentId, agentName=$agentName, status=$status, durationSeconds=$durationSeconds, sentiment=$sentiment, startedAt=$startedAt, endedAt=$endedAt, transcript=$transcript, recordingUrl=$recordingUrl, extractedVariables=$extractedVariables]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'callId'] = this.callId;
      json[r'roomName'] = this.roomName;
      json[r'direction'] = this.direction;
    if (this.fromDid != null) {
      json[r'fromDid'] = this.fromDid;
    } else {
      json[r'fromDid'] = null;
    }
    if (this.to != null) {
      json[r'to'] = this.to;
    } else {
      json[r'to'] = null;
    }
    if (this.customerName != null) {
      json[r'customerName'] = this.customerName;
    } else {
      json[r'customerName'] = null;
    }
    if (this.agentId != null) {
      json[r'agentId'] = this.agentId;
    } else {
      json[r'agentId'] = null;
    }
    if (this.agentName != null) {
      json[r'agentName'] = this.agentName;
    } else {
      json[r'agentName'] = null;
    }
      json[r'status'] = this.status;
      json[r'durationSeconds'] = this.durationSeconds;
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
    if (this.transcript != null) {
      json[r'transcript'] = this.transcript;
    } else {
      json[r'transcript'] = null;
    }
    if (this.recordingUrl != null) {
      json[r'recordingUrl'] = this.recordingUrl;
    } else {
      json[r'recordingUrl'] = null;
    }
    if (this.extractedVariables != null) {
      json[r'extractedVariables'] = this.extractedVariables;
    } else {
      json[r'extractedVariables'] = null;
    }
    return json;
  }

  /// Returns a new [CallDetail] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CallDetail? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "CallDetail[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "CallDetail[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CallDetail(
        callId: mapValueOfType<String>(json, r'callId')!,
        roomName: mapValueOfType<String>(json, r'roomName')!,
        direction: CallDetailDirectionEnum.fromJson(json[r'direction'])!,
        fromDid: mapValueOfType<String>(json, r'fromDid'),
        to: mapValueOfType<String>(json, r'to'),
        customerName: mapValueOfType<String>(json, r'customerName'),
        agentId: mapValueOfType<String>(json, r'agentId'),
        agentName: mapValueOfType<String>(json, r'agentName'),
        status: mapValueOfType<String>(json, r'status')!,
        durationSeconds: mapValueOfType<int>(json, r'durationSeconds')!,
        sentiment: mapValueOfType<String>(json, r'sentiment'),
        startedAt: mapDateTime(json, r'startedAt', r''),
        endedAt: mapDateTime(json, r'endedAt', r''),
        transcript: mapCastOfType<String, Object>(json, r'transcript') ?? const {},
        recordingUrl: mapValueOfType<String>(json, r'recordingUrl'),
        extractedVariables: mapCastOfType<String, Object>(json, r'extractedVariables') ?? const {},
      );
    }
    return null;
  }

  static List<CallDetail> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CallDetail>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CallDetail.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CallDetail> mapFromJson(dynamic json) {
    final map = <String, CallDetail>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CallDetail.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CallDetail-objects as value to a dart map
  static Map<String, List<CallDetail>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CallDetail>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CallDetail.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'callId',
    'roomName',
    'direction',
    'status',
    'durationSeconds',
  };
}


class CallDetailDirectionEnum {
  /// Instantiate a new enum with the provided [value].
  const CallDetailDirectionEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const inbound = CallDetailDirectionEnum._(r'inbound');
  static const outbound = CallDetailDirectionEnum._(r'outbound');

  /// List of all possible values in this [enum][CallDetailDirectionEnum].
  static const values = <CallDetailDirectionEnum>[
    inbound,
    outbound,
  ];

  static CallDetailDirectionEnum? fromJson(dynamic value) => CallDetailDirectionEnumTypeTransformer().decode(value);

  static List<CallDetailDirectionEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CallDetailDirectionEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CallDetailDirectionEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [CallDetailDirectionEnum] to String,
/// and [decode] dynamic data back to [CallDetailDirectionEnum].
class CallDetailDirectionEnumTypeTransformer {
  factory CallDetailDirectionEnumTypeTransformer() => _instance ??= const CallDetailDirectionEnumTypeTransformer._();

  const CallDetailDirectionEnumTypeTransformer._();

  String encode(CallDetailDirectionEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a CallDetailDirectionEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  CallDetailDirectionEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'inbound': return CallDetailDirectionEnum.inbound;
        case r'outbound': return CallDetailDirectionEnum.outbound;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [CallDetailDirectionEnumTypeTransformer] instance.
  static CallDetailDirectionEnumTypeTransformer? _instance;
}


