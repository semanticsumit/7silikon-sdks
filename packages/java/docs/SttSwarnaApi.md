# SttSwarnaApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getSttStreamUrl**](SttSwarnaApi.md#getSttStreamUrl) | **GET** /v1/stt/stream | Get authenticated Swarna STT WebSocket streaming URL |
| [**transcribeAudio**](SttSwarnaApi.md#transcribeAudio) | **POST** /v1/stt/transcribe | Transcribe audio file (Swarna STT) via multipart upload or raw bytes |


<a id="getSttStreamUrl"></a>
# **getSttStreamUrl**
> SttStreamResponse getSttStreamUrl(lang, sampleRate, speakerLock)

Get authenticated Swarna STT WebSocket streaming URL

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.SttSwarnaApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SttSwarnaApi apiInstance = new SttSwarnaApi(defaultClient);
    String lang = "auto"; // String | 
    String sampleRate = "8000"; // String | 
    String speakerLock = "true"; // String | 
    try {
      SttStreamResponse result = apiInstance.getSttStreamUrl(lang, sampleRate, speakerLock);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SttSwarnaApi#getSttStreamUrl");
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
| **lang** | **String**|  | [optional] [default to auto] |
| **sampleRate** | **String**|  | [optional] [default to 8000] [enum: 8000, 16000] |
| **speakerLock** | **String**|  | [optional] [default to true] [enum: true, false] |

### Return type

[**SttStreamResponse**](SttStreamResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Returns wss:// streaming URL and audio encoding settings |  -  |
| **401** | Unauthorized |  -  |
| **503** | STT WebSocket upstream not configured |  -  |

<a id="transcribeAudio"></a>
# **transcribeAudio**
> SttTranscribeResponse transcribeAudio(audio, language, speakerLock)

Transcribe audio file (Swarna STT) via multipart upload or raw bytes

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.SttSwarnaApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SttSwarnaApi apiInstance = new SttSwarnaApi(defaultClient);
    File audio = new File("/path/to/file"); // File | WAV / PCM / OGG / WebM audio (max 10 MB)
    String language = "auto"; // String | 
    Boolean speakerLock = false; // Boolean | 
    try {
      SttTranscribeResponse result = apiInstance.transcribeAudio(audio, language, speakerLock);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SttSwarnaApi#transcribeAudio");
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
| **audio** | **File**| WAV / PCM / OGG / WebM audio (max 10 MB) | |
| **language** | **String**|  | [optional] [default to auto] |
| **speakerLock** | **Boolean**|  | [optional] [default to false] |

### Return type

[**SttTranscribeResponse**](SttTranscribeResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Transcription JSON payload |  -  |
| **400** | Missing or invalid audio |  -  |
| **401** | Unauthorized |  -  |
| **403** | Missing \&quot;stt\&quot; scope |  -  |
| **503** | STT upstream not configured |  -  |

