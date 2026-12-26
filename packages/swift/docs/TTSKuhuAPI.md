# TTSKuhuAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**listTtsVoices**](TTSKuhuAPI.md#listttsvoices) | **GET** /v1/tts/voices | List ready built-in &amp; workspace-cloned Kuhu TTS voices
[**streamTts**](TTSKuhuAPI.md#streamtts) | **POST** /v1/tts/stream | Synthesize streaming speech (Kuhu TTS) across 14 Indian languages


# **listTtsVoices**
```swift
    open class func listTtsVoices(completion: @escaping (_ data: TtsVoicesResponse?, _ error: Error?) -> Void)
```

List ready built-in & workspace-cloned Kuhu TTS voices

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK


// List ready built-in & workspace-cloned Kuhu TTS voices
TTSKuhuAPI.listTtsVoices() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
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
```swift
    open class func streamTts(ttsStreamRequest: TtsStreamRequest, completion: @escaping (_ data: URL?, _ error: Error?) -> Void)
```

Synthesize streaming speech (Kuhu TTS) across 14 Indian languages

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let ttsStreamRequest = TtsStreamRequest(text: "text_example", language: "language_example", voice: "voice_example", format: "format_example") // TtsStreamRequest | 

// Synthesize streaming speech (Kuhu TTS) across 14 Indian languages
TTSKuhuAPI.streamTts(ttsStreamRequest: ttsStreamRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ttsStreamRequest** | [**TtsStreamRequest**](TtsStreamRequest.md) |  | 

### Return type

**URL**

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: audio/wav, audio/pcm, audio/ogg, application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

