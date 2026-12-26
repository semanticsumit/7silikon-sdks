//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class TTSKuhuApi {
  TTSKuhuApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// List ready built-in & workspace-cloned Kuhu TTS voices
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> listTtsVoicesWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/tts/voices';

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

  /// List ready built-in & workspace-cloned Kuhu TTS voices
  Future<TtsVoicesResponse?> listTtsVoices() async {
    final response = await listTtsVoicesWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'TtsVoicesResponse',) as TtsVoicesResponse;
    
    }
    return null;
  }

  /// Synthesize streaming speech (Kuhu TTS) across 14 Indian languages
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [TtsStreamRequest] ttsStreamRequest (required):
  Future<Response> streamTtsWithHttpInfo(TtsStreamRequest ttsStreamRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/tts/stream';

    // ignore: prefer_final_locals
    Object? postBody = ttsStreamRequest;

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

  /// Synthesize streaming speech (Kuhu TTS) across 14 Indian languages
  ///
  /// Parameters:
  ///
  /// * [TtsStreamRequest] ttsStreamRequest (required):
  Future<MultipartFile?> streamTts(TtsStreamRequest ttsStreamRequest,) async {
    final response = await streamTtsWithHttpInfo(ttsStreamRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'MultipartFile',) as MultipartFile;
    
    }
    return null;
  }
}
