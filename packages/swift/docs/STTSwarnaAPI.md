# STTSwarnaAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getSttStreamUrl**](STTSwarnaAPI.md#getsttstreamurl) | **GET** /v1/stt/stream | Get authenticated Swarna STT WebSocket streaming URL
[**transcribeAudio**](STTSwarnaAPI.md#transcribeaudio) | **POST** /v1/stt/transcribe | Transcribe audio file (Swarna STT) via multipart upload or raw bytes


# **getSttStreamUrl**
```swift
    open class func getSttStreamUrl(lang: String? = nil, sampleRate: SampleRate_getSttStreamUrl? = nil, speakerLock: SpeakerLock_getSttStreamUrl? = nil, completion: @escaping (_ data: SttStreamResponse?, _ error: Error?) -> Void)
```

Get authenticated Swarna STT WebSocket streaming URL

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let lang = "lang_example" // String |  (optional) (default to "auto")
let sampleRate = "sampleRate_example" // String |  (optional) (default to ._8000)
let speakerLock = "speakerLock_example" // String |  (optional) (default to ._true)

// Get authenticated Swarna STT WebSocket streaming URL
STTSwarnaAPI.getSttStreamUrl(lang: lang, sampleRate: sampleRate, speakerLock: speakerLock) { (response, error) in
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
 **lang** | **String** |  | [optional] [default to &quot;auto&quot;]
 **sampleRate** | **String** |  | [optional] [default to ._8000]
 **speakerLock** | **String** |  | [optional] [default to ._true]

### Return type

[**SttStreamResponse**](SttStreamResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **transcribeAudio**
```swift
    open class func transcribeAudio(audio: URL, language: String? = nil, speakerLock: Bool? = nil, completion: @escaping (_ data: SttTranscribeResponse?, _ error: Error?) -> Void)
```

Transcribe audio file (Swarna STT) via multipart upload or raw bytes

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let audio = URL(string: "https://example.com")! // URL | WAV / PCM / OGG / WebM audio (max 10 MB)
let language = "language_example" // String |  (optional) (default to "auto")
let speakerLock = true // Bool |  (optional) (default to false)

// Transcribe audio file (Swarna STT) via multipart upload or raw bytes
STTSwarnaAPI.transcribeAudio(audio: audio, language: language, speakerLock: speakerLock) { (response, error) in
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
 **audio** | **URL** | WAV / PCM / OGG / WebM audio (max 10 MB) | 
 **language** | **String** |  | [optional] [default to &quot;auto&quot;]
 **speakerLock** | **Bool** |  | [optional] [default to false]

### Return type

[**SttTranscribeResponse**](SttTranscribeResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

