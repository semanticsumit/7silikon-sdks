//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class APIKeysApi {
  APIKeysApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Create a persistent revocable 7s_live_... API key (shown once)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CreateApiKeyRequest] createApiKeyRequest (required):
  Future<Response> createApiKeyWithHttpInfo(CreateApiKeyRequest createApiKeyRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/auth/api-keys';

    // ignore: prefer_final_locals
    Object? postBody = createApiKeyRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create a persistent revocable 7s_live_... API key (shown once)
  ///
  /// Parameters:
  ///
  /// * [CreateApiKeyRequest] createApiKeyRequest (required):
  Future<CreateApiKeyResponse?> createApiKey(CreateApiKeyRequest createApiKeyRequest,) async {
    final response = await createApiKeyWithHttpInfo(createApiKeyRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'CreateApiKeyResponse',) as CreateApiKeyResponse;
    
    }
    return null;
  }

  /// List workspace Developer API keys (hashes & secrets hidden)
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> listApiKeysWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/auth/api-keys';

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

  /// List workspace Developer API keys (hashes & secrets hidden)
  Future<ApiKeysListResponse?> listApiKeys() async {
    final response = await listApiKeysWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApiKeysListResponse',) as ApiKeysListResponse;
    
    }
    return null;
  }

  /// Revoke a Developer API key immediately
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   API key ID (`dkey_...`)
  Future<Response> revokeApiKeyWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/auth/api-keys';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'id', id));

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Revoke a Developer API key immediately
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   API key ID (`dkey_...`)
  Future<RevokeApiKeyResponse?> revokeApiKey(String id,) async {
    final response = await revokeApiKeyWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RevokeApiKeyResponse',) as RevokeApiKeyResponse;
    
    }
    return null;
  }
}
