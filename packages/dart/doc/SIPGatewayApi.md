# sevensilikon_sdk.api.SIPGatewayApi

## Load the API package
```dart
import 'package:sevensilikon_sdk/api.dart';
```

All URIs are relative to *https://api.7silikon.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getSipGatewayConfig**](SIPGatewayApi.md#getsipgatewayconfig) | **GET** /v1/sip-gateway/config | Fetch 7 Silikon managed SIP gateway configuration (masked key)
[**listSipGatewayNumbers**](SIPGatewayApi.md#listsipgatewaynumbers) | **GET** /v1/sip-gateway/numbers | List DID phone numbers on authenticated SIP gateway


# **getSipGatewayConfig**
> SipGatewayConfigResponse getSipGatewayConfig()

Fetch 7 Silikon managed SIP gateway configuration (masked key)

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure API key authorization: SipApiKey
//defaultApiClient.getAuthentication<ApiKeyAuth>('SipApiKey').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('SipApiKey').apiKeyPrefix = 'Bearer';
// TODO Configure API key authorization: SipAccountId
//defaultApiClient.getAuthentication<ApiKeyAuth>('SipAccountId').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('SipAccountId').apiKeyPrefix = 'Bearer';

final api_instance = SIPGatewayApi();

try {
    final result = api_instance.getSipGatewayConfig();
    print(result);
} catch (e) {
    print('Exception when calling SIPGatewayApi->getSipGatewayConfig: $e\n');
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listSipGatewayNumbers**
> SipGatewayNumbersResponse listSipGatewayNumbers()

List DID phone numbers on authenticated SIP gateway

### Example
```dart
import 'package:sevensilikon_sdk/api.dart';
// TODO Configure API key authorization: SipApiKey
//defaultApiClient.getAuthentication<ApiKeyAuth>('SipApiKey').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('SipApiKey').apiKeyPrefix = 'Bearer';
// TODO Configure API key authorization: SipAccountId
//defaultApiClient.getAuthentication<ApiKeyAuth>('SipAccountId').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('SipAccountId').apiKeyPrefix = 'Bearer';

final api_instance = SIPGatewayApi();

try {
    final result = api_instance.listSipGatewayNumbers();
    print(result);
} catch (e) {
    print('Exception when calling SIPGatewayApi->listSipGatewayNumbers: $e\n');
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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

