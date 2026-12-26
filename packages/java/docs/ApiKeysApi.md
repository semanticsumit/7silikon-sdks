# ApiKeysApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createApiKey**](ApiKeysApi.md#createApiKey) | **POST** /v1/auth/api-keys | Create a persistent revocable 7s_live_... API key (shown once) |
| [**listApiKeys**](ApiKeysApi.md#listApiKeys) | **GET** /v1/auth/api-keys | List workspace Developer API keys (hashes &amp; secrets hidden) |
| [**revokeApiKey**](ApiKeysApi.md#revokeApiKey) | **DELETE** /v1/auth/api-keys | Revoke a Developer API key immediately |


<a id="createApiKey"></a>
# **createApiKey**
> CreateApiKeyResponse createApiKey(createApiKeyRequest)

Create a persistent revocable 7s_live_... API key (shown once)

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.ApiKeysApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    ApiKeysApi apiInstance = new ApiKeysApi(defaultClient);
    CreateApiKeyRequest createApiKeyRequest = new CreateApiKeyRequest(); // CreateApiKeyRequest | 
    try {
      CreateApiKeyResponse result = apiInstance.createApiKey(createApiKeyRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ApiKeysApi#createApiKey");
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
| **createApiKeyRequest** | [**CreateApiKeyRequest**](CreateApiKeyRequest.md)|  | |

### Return type

[**CreateApiKeyResponse**](CreateApiKeyResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | API key created — raw key returned ONCE |  -  |
| **401** | Unauthorized |  -  |
| **403** | Owner/Admin role required |  -  |

<a id="listApiKeys"></a>
# **listApiKeys**
> ApiKeysListResponse listApiKeys()

List workspace Developer API keys (hashes &amp; secrets hidden)

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.ApiKeysApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    ApiKeysApi apiInstance = new ApiKeysApi(defaultClient);
    try {
      ApiKeysListResponse result = apiInstance.listApiKeys();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ApiKeysApi#listApiKeys");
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

[**ApiKeysListResponse**](ApiKeysListResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Array of key summaries |  -  |
| **401** | Unauthorized |  -  |

<a id="revokeApiKey"></a>
# **revokeApiKey**
> RevokeApiKeyResponse revokeApiKey(id)

Revoke a Developer API key immediately

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.ApiKeysApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    ApiKeysApi apiInstance = new ApiKeysApi(defaultClient);
    String id = "id_example"; // String | API key ID (`dkey_...`)
    try {
      RevokeApiKeyResponse result = apiInstance.revokeApiKey(id);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ApiKeysApi#revokeApiKey");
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
| **id** | **String**| API key ID (&#x60;dkey_...&#x60;) | |

### Return type

[**RevokeApiKeyResponse**](RevokeApiKeyResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Key revoked |  -  |
| **401** | Unauthorized |  -  |
| **404** | Key not found |  -  |

