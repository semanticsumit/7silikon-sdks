# STTSwarnaApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**getSttStreamUrl**](STTSwarnaApi.md#getSttStreamUrl) | **GET** /v1/stt/stream | Get authenticated Swarna STT WebSocket streaming URL |
| [**transcribeAudio**](STTSwarnaApi.md#transcribeAudio) | **POST** /v1/stt/transcribe | Transcribe audio file (Swarna STT) via multipart upload or raw bytes |


<a id="getSttStreamUrl"></a>
# **getSttStreamUrl**
> SttStreamResponse getSttStreamUrl(lang, sampleRate, speakerLock)

Get authenticated Swarna STT WebSocket streaming URL

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = STTSwarnaApi()
val lang : kotlin.String = lang_example // kotlin.String | 
val sampleRate : kotlin.String = sampleRate_example // kotlin.String | 
val speakerLock : kotlin.String = speakerLock_example // kotlin.String | 
try {
    val result : SttStreamResponse = apiInstance.getSttStreamUrl(lang, sampleRate, speakerLock)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling STTSwarnaApi#getSttStreamUrl")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling STTSwarnaApi#getSttStreamUrl")
    e.printStackTrace()
}
```

### Parameters
| **lang** | **kotlin.String**|  | [optional] [default to &quot;auto&quot;] |
| **sampleRate** | **kotlin.String**|  | [optional] [default to 8000] [enum: 8000, 16000] |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **speakerLock** | **kotlin.String**|  | [optional] [default to true] [enum: true, false] |

### Return type

[**SttStreamResponse**](SttStreamResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="transcribeAudio"></a>
# **transcribeAudio**
> SttTranscribeResponse transcribeAudio(audio, language, speakerLock)

Transcribe audio file (Swarna STT) via multipart upload or raw bytes

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = STTSwarnaApi()
val audio : java.io.File = BINARY_DATA_HERE // java.io.File | WAV / PCM / OGG / WebM audio (max 10 MB)
val language : kotlin.String = language_example // kotlin.String | 
val speakerLock : kotlin.Boolean = true // kotlin.Boolean | 
try {
    val result : SttTranscribeResponse = apiInstance.transcribeAudio(audio, language, speakerLock)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling STTSwarnaApi#transcribeAudio")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling STTSwarnaApi#transcribeAudio")
    e.printStackTrace()
}
```

### Parameters
| **audio** | **java.io.File**| WAV / PCM / OGG / WebM audio (max 10 MB) | |
| **language** | **kotlin.String**|  | [optional] [default to &quot;auto&quot;] |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **speakerLock** | **kotlin.Boolean**|  | [optional] [default to false] |

### Return type

[**SttTranscribeResponse**](SttTranscribeResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

