# SIPGatewayApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**getSipGatewayConfig**](SIPGatewayApi.md#getSipGatewayConfig) | **GET** /v1/sip-gateway/config | Fetch 7 Silikon managed SIP gateway configuration (masked key) |
| [**listSipGatewayNumbers**](SIPGatewayApi.md#listSipGatewayNumbers) | **GET** /v1/sip-gateway/numbers | List DID phone numbers on authenticated SIP gateway |


<a id="getSipGatewayConfig"></a>
# **getSipGatewayConfig**
> SipGatewayConfigResponse getSipGatewayConfig()

Fetch 7 Silikon managed SIP gateway configuration (masked key)

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = SIPGatewayApi()
try {
    val result : SipGatewayConfigResponse = apiInstance.getSipGatewayConfig()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling SIPGatewayApi#getSipGatewayConfig")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling SIPGatewayApi#getSipGatewayConfig")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**SipGatewayConfigResponse**](SipGatewayConfigResponse.md)

### Authorization


Configure SipApiKey:
    ApiClient.apiKey["x-api-key"] = ""
    ApiClient.apiKeyPrefix["x-api-key"] = ""
Configure SipAccountId:
    ApiClient.apiKey["x-account-id"] = ""
    ApiClient.apiKeyPrefix["x-account-id"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="listSipGatewayNumbers"></a>
# **listSipGatewayNumbers**
> SipGatewayNumbersResponse listSipGatewayNumbers()

List DID phone numbers on authenticated SIP gateway

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = SIPGatewayApi()
try {
    val result : SipGatewayNumbersResponse = apiInstance.listSipGatewayNumbers()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling SIPGatewayApi#listSipGatewayNumbers")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling SIPGatewayApi#listSipGatewayNumbers")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**SipGatewayNumbersResponse**](SipGatewayNumbersResponse.md)

### Authorization


Configure SipApiKey:
    ApiClient.apiKey["x-api-key"] = ""
    ApiClient.apiKeyPrefix["x-api-key"] = ""
Configure SipAccountId:
    ApiClient.apiKey["x-account-id"] = ""
    ApiClient.apiKeyPrefix["x-account-id"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

