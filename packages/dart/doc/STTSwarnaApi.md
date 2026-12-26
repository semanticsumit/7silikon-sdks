# sevensilikon_sdk.api.STTSwarnaApi

## Load the API package
```dart
import 'package:sevensilikon_sdk/api.dart';
```

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getSttStreamUrl**](STTSwarnaApi.md#getsttstreamurl) | **GET** /v1/stt/stream | Get authenticated Swarna STT WebSocket streaming URL
[**transcribeAudio**](STTSwarnaApi.md#transcribeaudio) | **POST** /v1/stt/transcribe | Transcribe audio file (Swarna STT) via multipart upload or raw bytes


# **getSttStreamUrl**
> SttStreamResponse getSttStreamUrl(lang, sampleRate, speakerLock)

Get authenticated Swarna STT WebSocket streaming URL

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = STTSwarnaApi();
final lang = lang_example; // String | 
final sampleRate = sampleRate_example; // String | 
final speakerLock = speakerLock_example; // String | 

try {
    final result = api_instance.getSttStreamUrl(lang, sampleRate, speakerLock);
    print(result);
} catch (e) {
    print('Exception when calling STTSwarnaApi->getSttStreamUrl: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **lang** | **String**|  | [optional] [default to 'auto']
 **sampleRate** | **String**|  | [optional] [default to '8000']
 **speakerLock** | **String**|  | [optional] [default to 'true']

### Return type

[**SttStreamResponse**](SttStreamResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **transcribeAudio**
> SttTranscribeResponse transcribeAudio(audio, language, speakerLock)

Transcribe audio file (Swarna STT) via multipart upload or raw bytes

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = STTSwarnaApi();
final audio = BINARY_DATA_HERE; // MultipartFile | WAV / PCM / OGG / WebM audio (max 10 MB)
final language = language_example; // String | 
final speakerLock = true; // bool | 

try {
    final result = api_instance.transcribeAudio(audio, language, speakerLock);
    print(result);
} catch (e) {
    print('Exception when calling STTSwarnaApi->transcribeAudio: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **audio** | **MultipartFile**| WAV / PCM / OGG / WebM audio (max 10 MB) | 
 **language** | **String**|  | [optional] [default to 'auto']
 **speakerLock** | **bool**|  | [optional] [default to false]

### Return type

[**SttTranscribeResponse**](SttTranscribeResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

