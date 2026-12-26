# VoiceCallsApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createOutboundCall**](VoiceCallsApi.md#createOutboundCall) | **POST** /v1/calls/outbound | Trigger an autonomous +91 outbound AI voice call |
| [**getCall**](VoiceCallsApi.md#getCall) | **GET** /v1/calls/{id} | Fetch call details, transcript, sentiment &amp; recording URL |
| [**listCalls**](VoiceCallsApi.md#listCalls) | **GET** /v1/calls | List recent workspace calls |


<a id="createOutboundCall"></a>
# **createOutboundCall**
> OutboundCallResponse createOutboundCall(outboundCallRequest)

Trigger an autonomous +91 outbound AI voice call

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.VoiceCallsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    VoiceCallsApi apiInstance = new VoiceCallsApi(defaultClient);
    OutboundCallRequest outboundCallRequest = new OutboundCallRequest(); // OutboundCallRequest | 
    try {
      OutboundCallResponse result = apiInstance.createOutboundCall(outboundCallRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling VoiceCallsApi#createOutboundCall");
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
| **outboundCallRequest** | [**OutboundCallRequest**](OutboundCallRequest.md)|  | |

### Return type

[**OutboundCallResponse**](OutboundCallResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Call initiated (ringing) |  -  |
| **400** | Invalid phone or missing active caller DID |  -  |
| **401** | Unauthorized |  -  |
| **403** | Missing \&quot;calls\&quot; scope |  -  |
| **404** | Agent not found |  -  |
| **409** | Number is on workspace DND / suppression list |  -  |

<a id="getCall"></a>
# **getCall**
> CallDetailResponse getCall(id)

Fetch call details, transcript, sentiment &amp; recording URL

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.VoiceCallsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    VoiceCallsApi apiInstance = new VoiceCallsApi(defaultClient);
    String id = "id_example"; // String | 
    try {
      CallDetailResponse result = apiInstance.getCall(id);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling VoiceCallsApi#getCall");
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
| **id** | **String**|  | |

### Return type

[**CallDetailResponse**](CallDetailResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Full call record |  -  |
| **401** | Unauthorized |  -  |
| **404** | Call not found |  -  |

<a id="listCalls"></a>
# **listCalls**
> CallsListResponse listCalls(limit)

List recent workspace calls

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.VoiceCallsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    VoiceCallsApi apiInstance = new VoiceCallsApi(defaultClient);
    Integer limit = 25; // Integer | 
    try {
      CallsListResponse result = apiInstance.listCalls(limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling VoiceCallsApi#listCalls");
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
| **limit** | **Integer**|  | [optional] [default to 25] |

### Return type

[**CallsListResponse**](CallsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Recent calls list |  -  |
| **401** | Unauthorized |  -  |

