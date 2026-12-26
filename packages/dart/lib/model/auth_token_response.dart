//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AuthTokenResponse {
  /// Returns a new [AuthTokenResponse] instance.
  AuthTokenResponse({
    required this.ok,
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
    this.scopes = const [],
    this.user,
  });

  bool ok;

  String accessToken;

  String refreshToken;

  String tokenType;

  int expiresIn;

  List<String> scopes;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  AuthUserSummary? user;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AuthTokenResponse &&
    other.ok == ok &&
    other.accessToken == accessToken &&
    other.refreshToken == refreshToken &&
    other.tokenType == tokenType &&
    other.expiresIn == expiresIn &&
    _deepEquality.equals(other.scopes, scopes) &&
    other.user == user;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ok.hashCode) +
    (accessToken.hashCode) +
    (refreshToken.hashCode) +
    (tokenType.hashCode) +
    (expiresIn.hashCode) +
    (scopes.hashCode) +
    (user == null ? 0 : user!.hashCode);

  @override
  String toString() => 'AuthTokenResponse[ok=$ok, accessToken=$accessToken, refreshToken=$refreshToken, tokenType=$tokenType, expiresIn=$expiresIn, scopes=$scopes, user=$user]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'ok'] = this.ok;
      json[r'accessToken'] = this.accessToken;
      json[r'refreshToken'] = this.refreshToken;
      json[r'tokenType'] = this.tokenType;
      json[r'expiresIn'] = this.expiresIn;
      json[r'scopes'] = this.scopes;
    if (this.user != null) {
      json[r'user'] = this.user;
    } else {
      json[r'user'] = null;
    }
    return json;
  }

  /// Returns a new [AuthTokenResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AuthTokenResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "AuthTokenResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "AuthTokenResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AuthTokenResponse(
        ok: mapValueOfType<bool>(json, r'ok')!,
        accessToken: mapValueOfType<String>(json, r'accessToken')!,
        refreshToken: mapValueOfType<String>(json, r'refreshToken')!,
        tokenType: mapValueOfType<String>(json, r'tokenType')!,
        expiresIn: mapValueOfType<int>(json, r'expiresIn')!,
        scopes: json[r'scopes'] is Iterable
            ? (json[r'scopes'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        user: AuthUserSummary.fromJson(json[r'user']),
      );
    }
    return null;
  }

  static List<AuthTokenResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AuthTokenResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AuthTokenResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AuthTokenResponse> mapFromJson(dynamic json) {
    final map = <String, AuthTokenResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AuthTokenResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AuthTokenResponse-objects as value to a dart map
  static Map<String, List<AuthTokenResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AuthTokenResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AuthTokenResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'ok',
    'accessToken',
    'refreshToken',
    'tokenType',
    'expiresIn',
    'scopes',
  };
}

