# sevensilikon_sdk.api.APIKeysApi

## Load the API package
```dart
import 'package:sevensilikon_sdk/api.dart';
```

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createApiKey**](APIKeysApi.md#createapikey) | **POST** /v1/auth/api-keys | Create a persistent revocable 7s_live_... API key (shown once)
[**listApiKeys**](APIKeysApi.md#listapikeys) | **GET** /v1/auth/api-keys | List workspace Developer API keys (hashes & secrets hidden)
[**revokeApiKey**](APIKeysApi.md#revokeapikey) | **DELETE** /v1/auth/api-keys | Revoke a Developer API key immediately


# **createApiKey**
> CreateApiKeyResponse createApiKey(createApiKeyRequest)

Create a persistent revocable 7s_live_... API key (shown once)

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = APIKeysApi();
final createApiKeyRequest = CreateApiKeyRequest(); // CreateApiKeyRequest | 

try {
    final result = api_instance.createApiKey(createApiKeyRequest);
    print(result);
} catch (e) {
    print('Exception when calling APIKeysApi->createApiKey: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createApiKeyRequest** | [**CreateApiKeyRequest**](CreateApiKeyRequest.md)|  | 

### Return type

[**CreateApiKeyResponse**](CreateApiKeyResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listApiKeys**
> ApiKeysListResponse listApiKeys()

List workspace Developer API keys (hashes & secrets hidden)

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = APIKeysApi();

try {
    final result = api_instance.listApiKeys();
    print(result);
} catch (e) {
    print('Exception when calling APIKeysApi->listApiKeys: $e\n');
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
> RevokeApiKeyResponse revokeApiKey(id)

Revoke a Developer API key immediately

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure HTTP Bearer authorization: BearerAuth
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('BearerAuth').setAccessToken(yourTokenGeneratorFunction);

final api_instance = APIKeysApi();
final id = id_example; // String | API key ID (`dkey_...`)

try {
    final result = api_instance.revokeApiKey(id);
    print(result);
} catch (e) {
    print('Exception when calling APIKeysApi->revokeApiKey: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| API key ID (`dkey_...`) | 

### Return type

[**RevokeApiKeyResponse**](RevokeApiKeyResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

