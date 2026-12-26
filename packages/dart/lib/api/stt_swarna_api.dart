//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class STTSwarnaApi {
  STTSwarnaApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Get authenticated Swarna STT WebSocket streaming URL
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] lang:
  ///
  /// * [String] sampleRate:
  ///
  /// * [String] speakerLock:
  Future<Response> getSttStreamUrlWithHttpInfo({ String? lang, String? sampleRate, String? speakerLock, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/stt/stream';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (lang != null) {
      queryParams.addAll(_queryParams('', 'lang', lang));
    }
    if (sampleRate != null) {
      queryParams.addAll(_queryParams('', 'sample_rate', sampleRate));
    }
    if (speakerLock != null) {
      queryParams.addAll(_queryParams('', 'speaker_lock', speakerLock));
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

  /// Get authenticated Swarna STT WebSocket streaming URL
  ///
  /// Parameters:
  ///
  /// * [String] lang:
  ///
  /// * [String] sampleRate:
  ///
  /// * [String] speakerLock:
  Future<SttStreamResponse?> getSttStreamUrl({ String? lang, String? sampleRate, String? speakerLock, }) async {
    final response = await getSttStreamUrlWithHttpInfo( lang: lang, sampleRate: sampleRate, speakerLock: speakerLock, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'SttStreamResponse',) as SttStreamResponse;
    
    }
    return null;
  }

  /// Transcribe audio file (Swarna STT) via multipart upload or raw bytes
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] audio (required):
  ///   WAV / PCM / OGG / WebM audio (max 10 MB)
  ///
  /// * [String] language:
  ///
  /// * [bool] speakerLock:
  Future<Response> transcribeAudioWithHttpInfo(MultipartFile audio, { String? language, bool? speakerLock, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/stt/transcribe';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['multipart/form-data'];

    bool hasFields = false;
    final mp = MultipartRequest('POST', Uri.parse(path));
    if (audio != null) {
      hasFields = true;
      mp.fields[r'audio'] = audio.field;
      mp.files.add(audio);
    }
    if (language != null) {
      hasFields = true;
      mp.fields[r'language'] = parameterToString(language);
    }
    if (speakerLock != null) {
      hasFields = true;
      mp.fields[r'speaker_lock'] = parameterToString(speakerLock);
    }
    if (hasFields) {
      postBody = mp;
    }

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

  /// Transcribe audio file (Swarna STT) via multipart upload or raw bytes
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] audio (required):
  ///   WAV / PCM / OGG / WebM audio (max 10 MB)
  ///
  /// * [String] language:
  ///
  /// * [bool] speakerLock:
  Future<SttTranscribeResponse?> transcribeAudio(MultipartFile audio, { String? language, bool? speakerLock, }) async {
    final response = await transcribeAudioWithHttpInfo(audio,  language: language, speakerLock: speakerLock, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'SttTranscribeResponse',) as SttTranscribeResponse;
    
    }
    return null;
  }
}
