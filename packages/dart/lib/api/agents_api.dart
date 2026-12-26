//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class AgentsApi {
  AgentsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   AI Agent ID
  ///
  /// * [PublicWebRtcSessionRequest] publicWebRtcSessionRequest:
  Future<Response> createPublicWebRtcSessionWithHttpInfo(String id, { PublicWebRtcSessionRequest? publicWebRtcSessionRequest, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/agents/{id}/webrtc/public-session'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = publicWebRtcSessionRequest;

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

  /// Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   AI Agent ID
  ///
  /// * [PublicWebRtcSessionRequest] publicWebRtcSessionRequest:
  Future<WebRtcSessionResponse?> createPublicWebRtcSession(String id, { PublicWebRtcSessionRequest? publicWebRtcSessionRequest, }) async {
    final response = await createPublicWebRtcSessionWithHttpInfo(id,  publicWebRtcSessionRequest: publicWebRtcSessionRequest, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'WebRtcSessionResponse',) as WebRtcSessionResponse;
    
    }
    return null;
  }

  /// Create authenticated WebRTC voice session (Mode B — no phone number needed)
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   AI Agent ID
  ///
  /// * [WebRtcSessionRequest] webRtcSessionRequest:
  Future<Response> createWebRtcSessionWithHttpInfo(String id, { WebRtcSessionRequest? webRtcSessionRequest, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/agents/{id}/webrtc/session'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = webRtcSessionRequest;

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

  /// Create authenticated WebRTC voice session (Mode B — no phone number needed)
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   AI Agent ID
  ///
  /// * [WebRtcSessionRequest] webRtcSessionRequest:
  Future<WebRtcSessionResponse?> createWebRtcSession(String id, { WebRtcSessionRequest? webRtcSessionRequest, }) async {
    final response = await createWebRtcSessionWithHttpInfo(id,  webRtcSessionRequest: webRtcSessionRequest, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'WebRtcSessionResponse',) as WebRtcSessionResponse;
    
    }
    return null;
  }

  /// List active AI voice agents in the authenticated workspace
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> listAgentsWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/agents';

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

  /// List active AI voice agents in the authenticated workspace
  Future<AgentsListResponse?> listAgents() async {
    final response = await listAgentsWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'AgentsListResponse',) as AgentsListResponse;
    
    }
    return null;
  }

  /// List WebRTC SDK session history for an agent
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [int] limit:
  Future<Response> listWebRtcSessionsWithHttpInfo(String id, { int? limit, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/agents/{id}/webrtc/sessions'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }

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

  /// List WebRTC SDK session history for an agent
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [int] limit:
  Future<WebRtcSessionsListResponse?> listWebRtcSessions(String id, { int? limit, }) async {
    final response = await listWebRtcSessionsWithHttpInfo(id,  limit: limit, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'WebRtcSessionsListResponse',) as WebRtcSessionsListResponse;
    
    }
    return null;
  }
}
