//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class TtsStreamRequest {
  /// Returns a new [TtsStreamRequest] instance.
  TtsStreamRequest({
    required this.text,
    this.language,
    this.voice,
    this.format = const TtsStreamRequestFormatEnum._('wav'),
  });

  String text;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? language;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? voice;

  TtsStreamRequestFormatEnum format;

  @override
  bool operator ==(Object other) => identical(this, other) || other is TtsStreamRequest &&
    other.text == text &&
    other.language == language &&
    other.voice == voice &&
    other.format == format;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (text.hashCode) +
    (language == null ? 0 : language!.hashCode) +
    (voice == null ? 0 : voice!.hashCode) +
    (format.hashCode);

  @override
  String toString() => 'TtsStreamRequest[text=$text, language=$language, voice=$voice, format=$format]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'text'] = this.text;
    if (this.language != null) {
      json[r'language'] = this.language;
    } else {
      json[r'language'] = null;
    }
    if (this.voice != null) {
      json[r'voice'] = this.voice;
    } else {
      json[r'voice'] = null;
    }
      json[r'format'] = this.format;
    return json;
  }

  /// Returns a new [TtsStreamRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static TtsStreamRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "TtsStreamRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "TtsStreamRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return TtsStreamRequest(
        text: mapValueOfType<String>(json, r'text')!,
        language: mapValueOfType<String>(json, r'language'),
        voice: mapValueOfType<String>(json, r'voice'),
        format: TtsStreamRequestFormatEnum.fromJson(json[r'format']) ?? TtsStreamRequestFormatEnum.wav,
      );
    }
    return null;
  }

  static List<TtsStreamRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TtsStreamRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TtsStreamRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, TtsStreamRequest> mapFromJson(dynamic json) {
    final map = <String, TtsStreamRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = TtsStreamRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of TtsStreamRequest-objects as value to a dart map
  static Map<String, List<TtsStreamRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<TtsStreamRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = TtsStreamRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'text',
  };
}


class TtsStreamRequestFormatEnum {
  /// Instantiate a new enum with the provided [value].
  const TtsStreamRequestFormatEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const pcm24000 = TtsStreamRequestFormatEnum._(r'pcm_24000');
  static const pcm16000 = TtsStreamRequestFormatEnum._(r'pcm_16000');
  static const pcm8000 = TtsStreamRequestFormatEnum._(r'pcm_8000');
  static const wav = TtsStreamRequestFormatEnum._(r'wav');
  static const opus = TtsStreamRequestFormatEnum._(r'opus');

  /// List of all possible values in this [enum][TtsStreamRequestFormatEnum].
  static const values = <TtsStreamRequestFormatEnum>[
    pcm24000,
    pcm16000,
    pcm8000,
    wav,
    opus,
  ];

  static TtsStreamRequestFormatEnum? fromJson(dynamic value) => TtsStreamRequestFormatEnumTypeTransformer().decode(value);

  static List<TtsStreamRequestFormatEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <TtsStreamRequestFormatEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = TtsStreamRequestFormatEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [TtsStreamRequestFormatEnum] to String,
/// and [decode] dynamic data back to [TtsStreamRequestFormatEnum].
class TtsStreamRequestFormatEnumTypeTransformer {
  factory TtsStreamRequestFormatEnumTypeTransformer() => _instance ??= const TtsStreamRequestFormatEnumTypeTransformer._();

  const TtsStreamRequestFormatEnumTypeTransformer._();

  String encode(TtsStreamRequestFormatEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a TtsStreamRequestFormatEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  TtsStreamRequestFormatEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'pcm_24000': return TtsStreamRequestFormatEnum.pcm24000;
        case r'pcm_16000': return TtsStreamRequestFormatEnum.pcm16000;
        case r'pcm_8000': return TtsStreamRequestFormatEnum.pcm8000;
        case r'wav': return TtsStreamRequestFormatEnum.wav;
        case r'opus': return TtsStreamRequestFormatEnum.opus;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [TtsStreamRequestFormatEnumTypeTransformer] instance.
  static TtsStreamRequestFormatEnumTypeTransformer? _instance;
}


