# APIKeysApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**createApiKey**](APIKeysApi.md#createApiKey) | **POST** /v1/auth/api-keys | Create a persistent revocable 7s_live_... API key (shown once) |
| [**listApiKeys**](APIKeysApi.md#listApiKeys) | **GET** /v1/auth/api-keys | List workspace Developer API keys (hashes &amp; secrets hidden) |
| [**revokeApiKey**](APIKeysApi.md#revokeApiKey) | **DELETE** /v1/auth/api-keys | Revoke a Developer API key immediately |


<a id="createApiKey"></a>
# **createApiKey**
> CreateApiKeyResponse createApiKey(createApiKeyRequest)

Create a persistent revocable 7s_live_... API key (shown once)

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = APIKeysApi()
val createApiKeyRequest : CreateApiKeyRequest =  // CreateApiKeyRequest | 
try {
    val result : CreateApiKeyResponse = apiInstance.createApiKey(createApiKeyRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling APIKeysApi#createApiKey")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling APIKeysApi#createApiKey")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **createApiKeyRequest** | [**CreateApiKeyRequest**](CreateApiKeyRequest.md)|  | |

### Return type

[**CreateApiKeyResponse**](CreateApiKeyResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="listApiKeys"></a>
# **listApiKeys**
> ApiKeysListResponse listApiKeys()

List workspace Developer API keys (hashes &amp; secrets hidden)

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = APIKeysApi()
try {
    val result : ApiKeysListResponse = apiInstance.listApiKeys()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling APIKeysApi#listApiKeys")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling APIKeysApi#listApiKeys")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ApiKeysListResponse**](ApiKeysListResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="revokeApiKey"></a>
# **revokeApiKey**
> RevokeApiKeyResponse revokeApiKey(id)

Revoke a Developer API key immediately

### Example
```kotlin
// Import classes:
//import com.sevensilikon.infrastructure.*
//import com.sevensilikon.models.*

val apiInstance = APIKeysApi()
val id : kotlin.String = id_example // kotlin.String | API key ID (`dkey_...`)
try {
    val result : RevokeApiKeyResponse = apiInstance.revokeApiKey(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling APIKeysApi#revokeApiKey")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling APIKeysApi#revokeApiKey")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| API key ID (&#x60;dkey_...&#x60;) | |

### Return type

[**RevokeApiKeyResponse**](RevokeApiKeyResponse.md)

### Authorization


Configure BearerAuth:
    ApiClient.accessToken = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

