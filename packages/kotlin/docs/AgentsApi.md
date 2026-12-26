# AgentsApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**createPublicWebRtcSession**](AgentsApi.md#createPublicWebRtcSession) | **POST** /v1/agents/{id}/webrtc/public-session | Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key) |
| [**createWebRtcSession**](AgentsApi.md#createWebRtcSession) | **POST** /v1/agents/{id}/webrtc/session | Create authenticated WebRTC voice session (Mode B — no phone number needed) |
| [**listAgents**](AgentsApi.md#listAgents) | **GET** /v1/agents | List active AI voice agents in the authenticated workspace |
| [**listWebRtcSessions**](AgentsApi.md#listWebRtcSessions) | **GET** /v1/agents/{id}/webrtc/sessions | List WebRTC SDK session history for an agent |


<a id="createPublicWebRtcSession"></a>
# **createPublicWebRtcSession**
> WebRtcSessionResponse createPublicWebRtcSession(id, publicWebRtcSessionRequest)

Create domain-locked browser WebRTC session (Mode A — 7s_pub_ Embed Key)

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = AgentsApi()
val id : kotlin.String = id_example // kotlin.String | AI Agent ID
val publicWebRtcSessionRequest : PublicWebRtcSessionRequest =  // PublicWebRtcSessionRequest | 
try {
    val result : WebRtcSessionResponse = apiInstance.createPublicWebRtcSession(id, publicWebRtcSessionRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling AgentsApi#createPublicWebRtcSession")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling AgentsApi#createPublicWebRtcSession")
    e.printStackTrace()
}
```

### Parameters
| **id** | **kotlin.String**| AI Agent ID | |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **publicWebRtcSessionRequest** | [**PublicWebRtcSessionRequest**](PublicWebRtcSessionRequest.md)|  | [optional] |

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization


Configure EmbedKeyAuth:
    ApiClient.apiKey["x-embed-key"] = ""
    ApiClient.apiKeyPrefix["x-embed-key"] = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="createWebRtcSession"></a>
# **createWebRtcSession**
> WebRtcSessionResponse createWebRtcSession(id, webRtcSessionRequest)

Create authenticated WebRTC voice session (Mode B — no phone number needed)

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = AgentsApi()
val id : kotlin.String = id_example // kotlin.String | AI Agent ID
val webRtcSessionRequest : WebRtcSessionRequest =  // WebRtcSessionRequest | 
try {
    val result : WebRtcSessionResponse = apiInstance.createWebRtcSession(id, webRtcSessionRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling AgentsApi#createWebRtcSession")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling AgentsApi#createWebRtcSession")
    e.printStackTrace()
}
```

### Parameters
| **id** | **kotlin.String**| AI Agent ID | |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **webRtcSessionRequest** | [**WebRtcSessionRequest**](WebRtcSessionRequest.md)|  | [optional] |

### Return type

[**WebRtcSessionResponse**](WebRtcSessionResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="listAgents"></a>
# **listAgents**
> AgentsListResponse listAgents()

List active AI voice agents in the authenticated workspace

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = AgentsApi()
try {
    val result : AgentsListResponse = apiInstance.listAgents()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling AgentsApi#listAgents")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling AgentsApi#listAgents")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**AgentsListResponse**](AgentsListResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="listWebRtcSessions"></a>
# **listWebRtcSessions**
> WebRtcSessionsListResponse listWebRtcSessions(id, limit)

List WebRTC SDK session history for an agent

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = AgentsApi()
val id : kotlin.String = id_example // kotlin.String | 
val limit : kotlin.Int = 56 // kotlin.Int | 
try {
    val result : WebRtcSessionsListResponse = apiInstance.listWebRtcSessions(id, limit)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling AgentsApi#listWebRtcSessions")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling AgentsApi#listWebRtcSessions")
    e.printStackTrace()
}
```

### Parameters
| **id** | **kotlin.String**|  | |
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **limit** | **kotlin.Int**|  | [optional] [default to 25] |

### Return type

[**WebRtcSessionsListResponse**](WebRtcSessionsListResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

