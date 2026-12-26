# TtsKuhuApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**listTtsVoices**](TtsKuhuApi.md#listTtsVoices) | **GET** /v1/tts/voices | List ready built-in &amp; workspace-cloned Kuhu TTS voices |
| [**streamTts**](TtsKuhuApi.md#streamTts) | **POST** /v1/tts/stream | Synthesize streaming speech (Kuhu TTS) across 14 Indian languages |


<a id="listTtsVoices"></a>
# **listTtsVoices**
> TtsVoicesResponse listTtsVoices()

List ready built-in &amp; workspace-cloned Kuhu TTS voices

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.TtsKuhuApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    TtsKuhuApi apiInstance = new TtsKuhuApi(defaultClient);
    try {
      TtsVoicesResponse result = apiInstance.listTtsVoices();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling TtsKuhuApi#listTtsVoices");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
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

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Available voice catalog |  -  |
| **401** | Unauthorized |  -  |
| **403** | Missing \&quot;tts\&quot; scope |  -  |

<a id="streamTts"></a>
# **streamTts**
> File streamTts(ttsStreamRequest)

Synthesize streaming speech (Kuhu TTS) across 14 Indian languages

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.TtsKuhuApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    TtsKuhuApi apiInstance = new TtsKuhuApi(defaultClient);
    TtsStreamRequest ttsStreamRequest = new TtsStreamRequest(); // TtsStreamRequest | 
    try {
      File result = apiInstance.streamTts(ttsStreamRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling TtsKuhuApi#streamTts");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **ttsStreamRequest** | [**TtsStreamRequest**](TtsStreamRequest.md)|  | |

### Return type

[**File**](File.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: audio/wav, audio/pcm, audio/ogg, application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Audio stream bytes (WAV / PCM / Opus) |  -  |
| **400** | Invalid text or format |  -  |
| **401** | Unauthorized |  -  |
| **403** | Missing \&quot;tts\&quot; scope |  -  |
| **503** | TTS upstream not configured |  -  |

