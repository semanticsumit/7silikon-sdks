# SipGatewayApi

All URIs are relative to *https://api.7silikon.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getSipGatewayConfig**](SipGatewayApi.md#getSipGatewayConfig) | **GET** /v1/sip-gateway/config | Fetch 7 Silikon managed SIP gateway configuration (masked key) |
| [**listSipGatewayNumbers**](SipGatewayApi.md#listSipGatewayNumbers) | **GET** /v1/sip-gateway/numbers | List DID phone numbers on authenticated SIP gateway |


<a id="getSipGatewayConfig"></a>
# **getSipGatewayConfig**
> SipGatewayConfigResponse getSipGatewayConfig()

Fetch 7 Silikon managed SIP gateway configuration (masked key)

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.SipGatewayApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure API key authorization: SipApiKey
    ApiKeyAuth SipApiKey = (ApiKeyAuth) defaultClient.getAuthentication("SipApiKey");
    SipApiKey.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //SipApiKey.setApiKeyPrefix("Token");

    // Configure API key authorization: SipAccountId
    ApiKeyAuth SipAccountId = (ApiKeyAuth) defaultClient.getAuthentication("SipAccountId");
    SipAccountId.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //SipAccountId.setApiKeyPrefix("Token");

    SipGatewayApi apiInstance = new SipGatewayApi(defaultClient);
    try {
      SipGatewayConfigResponse result = apiInstance.getSipGatewayConfig();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SipGatewayApi#getSipGatewayConfig");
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

[**SipGatewayConfigResponse**](SipGatewayConfigResponse.md)

### Authorization

[SipApiKey](../README.md#SipApiKey), [SipAccountId](../README.md#SipAccountId)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Gateway config |  -  |
| **401** | Invalid SIP credentials |  -  |

<a id="listSipGatewayNumbers"></a>
# **listSipGatewayNumbers**
> SipGatewayNumbersResponse listSipGatewayNumbers()

List DID phone numbers on authenticated SIP gateway

### Example
```java
// Import classes:
import com.sevensilikon.ApiClient;
import com.sevensilikon.ApiException;
import com.sevensilikon.Configuration;
import com.sevensilikon.auth.*;
import com.sevensilikon.models.*;
import com.sevensilikon.api.SipGatewayApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.7silikon.com");
    
    // Configure API key authorization: SipApiKey
    ApiKeyAuth SipApiKey = (ApiKeyAuth) defaultClient.getAuthentication("SipApiKey");
    SipApiKey.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //SipApiKey.setApiKeyPrefix("Token");

    // Configure API key authorization: SipAccountId
    ApiKeyAuth SipAccountId = (ApiKeyAuth) defaultClient.getAuthentication("SipAccountId");
    SipAccountId.setApiKey("YOUR API KEY");
    // Uncomment the following line to set a prefix for the API key, e.g. "Token" (defaults to null)
    //SipAccountId.setApiKeyPrefix("Token");

    SipGatewayApi apiInstance = new SipGatewayApi(defaultClient);
    try {
      SipGatewayNumbersResponse result = apiInstance.listSipGatewayNumbers();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SipGatewayApi#listSipGatewayNumbers");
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

[**SipGatewayNumbersResponse**](SipGatewayNumbersResponse.md)

### Authorization

[SipApiKey](../README.md#SipApiKey), [SipAccountId](../README.md#SipAccountId)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | DID inventory |  -  |
| **401** | Invalid SIP credentials |  -  |

