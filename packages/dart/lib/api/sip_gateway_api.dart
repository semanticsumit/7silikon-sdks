//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class SIPGatewayApi {
  SIPGatewayApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Fetch 7 Silikon managed SIP gateway configuration (masked key)
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> getSipGatewayConfigWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/sip-gateway/config';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Fetch 7 Silikon managed SIP gateway configuration (masked key)
  Future<SipGatewayConfigResponse?> getSipGatewayConfig() async {
    final response = await getSipGatewayConfigWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'SipGatewayConfigResponse',) as SipGatewayConfigResponse;
    
    }
    return null;
  }

  /// List DID phone numbers on authenticated SIP gateway
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> listSipGatewayNumbersWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/sip-gateway/numbers';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// List DID phone numbers on authenticated SIP gateway
  Future<SipGatewayNumbersResponse?> listSipGatewayNumbers() async {
    final response = await listSipGatewayNumbersWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'SipGatewayNumbersResponse',) as SipGatewayNumbersResponse;
    
    }
    return null;
  }
}
