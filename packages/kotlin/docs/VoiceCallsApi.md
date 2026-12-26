# VoiceCallsApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**createOutboundCall**](VoiceCallsApi.md#createOutboundCall) | **POST** /v1/calls/outbound | Trigger an autonomous +91 outbound AI voice call |
| [**getCall**](VoiceCallsApi.md#getCall) | **GET** /v1/calls/{id} | Fetch call details, transcript, sentiment &amp; recording URL |
| [**listCalls**](VoiceCallsApi.md#listCalls) | **GET** /v1/calls | List recent workspace calls |


<a id="createOutboundCall"></a>
# **createOutboundCall**
> OutboundCallResponse createOutboundCall(outboundCallRequest)

Trigger an autonomous +91 outbound AI voice call

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = VoiceCallsApi()
val outboundCallRequest : OutboundCallRequest =  // OutboundCallRequest | 
try {
    val result : OutboundCallResponse = apiInstance.createOutboundCall(outboundCallRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling VoiceCallsApi#createOutboundCall")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling VoiceCallsApi#createOutboundCall")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **outboundCallRequest** | [**OutboundCallRequest**](OutboundCallRequest.md)|  | |

### Return type

[**OutboundCallResponse**](OutboundCallResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="getCall"></a>
# **getCall**
> CallDetailResponse getCall(id)

Fetch call details, transcript, sentiment &amp; recording URL

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = VoiceCallsApi()
val id : kotlin.String = id_example // kotlin.String | 
try {
    val result : CallDetailResponse = apiInstance.getCall(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling VoiceCallsApi#getCall")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling VoiceCallsApi#getCall")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**|  | |

### Return type

[**CallDetailResponse**](CallDetailResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="listCalls"></a>
# **listCalls**
> CallsListResponse listCalls(limit)

List recent workspace calls

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = VoiceCallsApi()
val limit : kotlin.Int = 56 // kotlin.Int | 
try {
    val result : CallsListResponse = apiInstance.listCalls(limit)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling VoiceCallsApi#listCalls")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling VoiceCallsApi#listCalls")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **limit** | **kotlin.Int**|  | [optional] [default to 25] |

### Return type

[**CallsListResponse**](CallsListResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

