# TTSKuhuApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**listTtsVoices**](TTSKuhuApi.md#listTtsVoices) | **GET** /v1/tts/voices | List ready built-in &amp; workspace-cloned Kuhu TTS voices |
| [**streamTts**](TTSKuhuApi.md#streamTts) | **POST** /v1/tts/stream | Synthesize streaming speech (Kuhu TTS) across 14 Indian languages |


<a id="listTtsVoices"></a>
# **listTtsVoices**
> TtsVoicesResponse listTtsVoices()

List ready built-in &amp; workspace-cloned Kuhu TTS voices

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = TTSKuhuApi()
try {
    val result : TtsVoicesResponse = apiInstance.listTtsVoices()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TTSKuhuApi#listTtsVoices")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TTSKuhuApi#listTtsVoices")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**TtsVoicesResponse**](TtsVoicesResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="streamTts"></a>
# **streamTts**
> java.io.File streamTts(ttsStreamRequest)

Synthesize streaming speech (Kuhu TTS) across 14 Indian languages

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = TTSKuhuApi()
val ttsStreamRequest : TtsStreamRequest =  // TtsStreamRequest | 
try {
    val result : java.io.File = apiInstance.streamTts(ttsStreamRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling TTSKuhuApi#streamTts")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling TTSKuhuApi#streamTts")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **ttsStreamRequest** | [**TtsStreamRequest**](TtsStreamRequest.md)|  | |

### Return type

[**java.io.File**](java.io.File.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

