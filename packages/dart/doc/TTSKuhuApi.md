# sevensilikon_sdk.api.TTSKuhuApi

## Load the API package
```dart
import 'package:sevensilikon_sdk/api.dart';
```

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**listTtsVoices**](TTSKuhuApi.md#listttsvoices) | **GET** /v1/tts/voices | List ready built-in & workspace-cloned Kuhu TTS voices
[**streamTts**](TTSKuhuApi.md#streamtts) | **POST** /v1/tts/stream | Synthesize streaming speech (Kuhu TTS) across 14 Indian languages


# **listTtsVoices**
> TtsVoicesResponse listTtsVoices()

List ready built-in & workspace-cloned Kuhu TTS voices

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = TTSKuhuApi();

try {
    final result = api_instance.listTtsVoices();
    print(result);
} catch (e) {
    print('Exception when calling TTSKuhuApi->listTtsVoices: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**TtsVoicesResponse**](TtsVoicesResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **streamTts**
> MultipartFile streamTts(ttsStreamRequest)

Synthesize streaming speech (Kuhu TTS) across 14 Indian languages

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = TTSKuhuApi();
final ttsStreamRequest = TtsStreamRequest(); // TtsStreamRequest | 

try {
    final result = api_instance.streamTts(ttsStreamRequest);
    print(result);
} catch (e) {
    print('Exception when calling TTSKuhuApi->streamTts: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ttsStreamRequest** | [**TtsStreamRequest**](TtsStreamRequest.md)|  | 

### Return type

[**MultipartFile**](MultipartFile.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: audio/wav, audio/pcm, audio/ogg, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

