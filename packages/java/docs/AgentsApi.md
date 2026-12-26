# AgentsApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createPublicWebRtcSession**](AgentsApi.md#createPublicWebRtcSession) | **POST** /v1/agents/{id}/webrtc/public-session | Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key) |
| [**createWebRtcSession**](AgentsApi.md#createWebRtcSession) | **POST** /v1/agents/{id}/webrtc/session | Create authenticated WebRTC voice session (Mode B — no phone number needed) |
| [**listAgents**](AgentsApi.md#listAgents) | **GET** /v1/agents | List active AI voice agents in the authenticated workspace |
| [**listWebRtcSessions**](AgentsApi.md#listWebRtcSessions) | **GET** /v1/agents/{id}/webrtc/sessions | List WebRTC SDK session history for an agent |


<a id="createPublicWebRtcSession"></a>
# **createPublicWebRtcSession**
> WebRtcSessionResponse createPublicWebRtcSession(id, publicWebRtcSessionRequest)

Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.AgentsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure API key authorization: EmbedKeyAuth
    ApiKeyAuth EmbedKeyAuth = (ApiKeyAuth) defaultClient.getAuthentication("EmbedKeyAuth");
    EmbedKeyAuth.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //EmbedKeyAuth.setApiKeyPrefix("Token");

    AgentsApi apiInstance = new AgentsApi(defaultClient);
    String id = "id_example"; // String | AI Agent ID
    PublicWebRtcSessionRequest publicWebRtcSessionRequest = new PublicWebRtcSessionRequest(); // PublicWebRtcSessionRequest | 
    try {
      WebRtcSessionResponse result = apiInstance.createPublicWebRtcSession(id, publicWebRtcSessionRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AgentsApi#createPublicWebRtcSession");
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
| **id** | **String**| AI Agent ID | |
| **publicWebRtcSessionRequest** | [**PublicWebRtcSessionRequest**](PublicWebRtcSessionRequest.md)|  | [optional] |

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization

[EmbedKeyAuth](../README.md#EmbedKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Returns LiveKit token, serverUrl, roomName &amp; widget appearance config |  -  |
| **401** | Missing or invalid 7s_pub_ embed key |  -  |
| **403** | Origin not allowed or embed paused |  -  |
| **429** | Rate limited |  -  |

<a id="createWebRtcSession"></a>
# **createWebRtcSession**
> WebRtcSessionResponse createWebRtcSession(id, webRtcSessionRequest)

Create authenticated WebRTC voice session (Mode B — no phone number needed)

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.AgentsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    AgentsApi apiInstance = new AgentsApi(defaultClient);
    String id = "id_example"; // String | AI Agent ID
    WebRtcSessionRequest webRtcSessionRequest = new WebRtcSessionRequest(); // WebRtcSessionRequest | 
    try {
      WebRtcSessionResponse result = apiInstance.createWebRtcSession(id, webRtcSessionRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AgentsApi#createWebRtcSession");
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
| **id** | **String**| AI Agent ID | |
| **webRtcSessionRequest** | [**WebRtcSessionRequest**](WebRtcSessionRequest.md)|  | [optional] |

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Returns short-lived LiveKit token, serverUrl, roomName &amp; iceServers |  -  |
| **401** | Unauthorized |  -  |
| **402** | Insufficient wallet balance |  -  |
| **403** | Developer module required |  -  |
| **404** | Agent not found |  -  |

<a id="listAgents"></a>
# **listAgents**
> AgentsListResponse listAgents()

List active AI voice agents in the authenticated workspace

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.AgentsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    AgentsApi apiInstance = new AgentsApi(defaultClient);
    try {
      AgentsListResponse result = apiInstance.listAgents();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AgentsApi#listAgents");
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

[**AgentsListResponse**](AgentsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of agents with IDs for outbound calling and WebRTC SDK |  -  |
| **401** | Unauthorized |  -  |

<a id="listWebRtcSessions"></a>
# **listWebRtcSessions**
> WebRtcSessionsListResponse listWebRtcSessions(id, limit)

List WebRTC SDK session history for an agent

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.AgentsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    AgentsApi apiInstance = new AgentsApi(defaultClient);
    String id = "id_example"; // String | 
    Integer limit = 25; // Integer | 
    try {
      WebRtcSessionsListResponse result = apiInstance.listWebRtcSessions(id, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AgentsApi#listWebRtcSessions");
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
| **limit** | **Integer**|  | [optional] [default to 25] |

### Return type

[**WebRtcSessionsListResponse**](WebRtcSessionsListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of WebRTC sessions with external userId &amp; summaries |  -  |
| **401** | Unauthorized |  -  |

