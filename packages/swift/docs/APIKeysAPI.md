# APIKeysAPI

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createApiKey**](APIKeysAPI.md#createapikey) | **POST** /v1/auth/api-keys | Create a persistent revocable 7s_live_... API key (shown once)
[**listApiKeys**](APIKeysAPI.md#listapikeys) | **GET** /v1/auth/api-keys | List workspace Developer API keys (hashes &amp; secrets hidden)
[**revokeApiKey**](APIKeysAPI.md#revokeapikey) | **DELETE** /v1/auth/api-keys | Revoke a Developer API key immediately


# **createApiKey**
```swift
    open class func createApiKey(createApiKeyRequest: CreateApiKeyRequest, completion: @escaping (_ data: CreateApiKeyResponse?, _ error: Error?) -> Void)
```

Create a persistent revocable 7s_live_... API key (shown once)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let createApiKeyRequest = CreateApiKeyRequest(name: "name_example", scopes: ["scopes_example"], expiresInDays: 123) // CreateApiKeyRequest | 

// Create a persistent revocable 7s_live_... API key (shown once)
APIKeysAPI.createApiKey(createApiKeyRequest: createApiKeyRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createApiKeyRequest** | [**CreateApiKeyRequest**](CreateApiKeyRequest.md) |  | 

### Return type

[**CreateApiKeyResponse**](CreateApiKeyResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listApiKeys**
```swift
    open class func listApiKeys(completion: @escaping (_ data: ApiKeysListResponse?, _ error: Error?) -> Void)
```

List workspace Developer API keys (hashes & secrets hidden)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK


// List workspace Developer API keys (hashes & secrets hidden)
APIKeysAPI.listApiKeys() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **revokeApiKey**
```swift
    open class func revokeApiKey(id: String, completion: @escaping (_ data: RevokeApiKeyResponse?, _ error: Error?) -> Void)
```

Revoke a Developer API key immediately

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import SevenSilikonSDK

let id = "id_example" // String | API key ID (`dkey_...`)

// Revoke a Developer API key immediately
APIKeysAPI.revokeApiKey(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | API key ID (&#x60;dkey_...&#x60;) | 

### Return type

[**RevokeApiKeyResponse**](RevokeApiKeyResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

